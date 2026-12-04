// ponytail — OpenCode V2 plugin.
//
// Injects the ponytail ruleset into every model request at the active
// intensity, registers /ponytail commands, and registers ponytail skills.
// Reuses the upstream instruction builder so the rule text stays in sync
// with the Claude Code / Codex / Gemini adapters.

import { createRequire } from "module";
import fs from "fs";
import os from "os";
import path from "path";
import { fileURLToPath } from "url";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const require = createRequire(import.meta.url);

const REPO = path.join(os.homedir(), ".config", "opencode", "repo", "ponytail");
const { getPonytailInstructions } = require(path.join(REPO, "hooks", "ponytail-instructions"));
const { getDefaultMode, normalizePersistedMode } = require(path.join(REPO, "hooks", "ponytail-config"));
const { parseCommandFile } = require(path.join(REPO, ".opencode", "plugins", "ponytail-frontmatter.cjs"));

const statePath = path.join(
  process.env.XDG_CONFIG_HOME || path.join(os.homedir(), ".config"),
  "opencode",
  ".ponytail-active",
);

function readMode() {
  try {
    return normalizePersistedMode(fs.readFileSync(statePath, "utf8").trim()) || getDefaultMode();
  } catch {
    return getDefaultMode();
  }
}

function writeMode(mode) {
  fs.mkdirSync(path.dirname(statePath), { recursive: true });
  fs.writeFileSync(statePath, mode);
}

const VALID = ["lite", "full", "ultra", "off"];

export default {
  id: "ponytail",
  async setup(ctx) {
    // 1) Ruleset into every agent-loop request.
    await ctx.session.hook("context", (event) => {
      const mode = readMode();
      if (mode === "off") return;
      const text = getPonytailInstructions(mode);
      if (!text) return;
      event.system.push({ type: "text", text });
    });

    // 2) Slash commands from .opencode/command/*.md
    const commandDir = path.join(REPO, ".opencode", "command");
    try {
      for (const file of fs.readdirSync(commandDir).filter((f) => f.endsWith(".md"))) {
        const name = path.basename(file, ".md");
        const parsed = parseCommandFile(path.join(commandDir, file));
        if (!parsed) continue;
        await ctx.command.transform((editor) => {
          editor.add({
            name,
            description: parsed.description,
            execute: async ({ sessionID, prompt, delivery }) => {
              if (name === "ponytail") {
                const arg = String(prompt?.text || "").trim().split(/\s+/)[0] || "";
                const mode = normalizePersistedMode(arg) || (arg === "" ? getDefaultMode() : null);
                if (mode) {
                  writeMode(mode);
                  await ctx.session.prompt({
                    sessionID,
                    text: `ponytail mode: ${mode}`,
                    delivery,
                  });
                  return;
                }
              }
              await ctx.session.prompt({
                sessionID,
                text: `${parsed.template.replace(/\$ARGUMENTS/g, String(prompt?.text || ""))}`,
                delivery,
              });
            },
          });
        });
      }
    } catch (e) {
      // commands are optional; skills + ruleset still work without them
    }

    // 3) Skills from <repo>/skills/<name>/SKILL.md
    const skillsDir = path.join(REPO, "skills");
    try {
      for (const dir of fs.readdirSync(skillsDir)) {
        const file = path.join(skillsDir, dir, "SKILL.md");
        if (!existsSync(file)) continue;
        const raw = fs.readFileSync(file, "utf8");
        const m = raw.match(/^---\r?\n([\s\S]*?)\r?\n---\r?\n([\s\S]*)$/);
        if (!m) continue;
        const fm = m[1];
        const body = m[2];
        const name = fm.match(/^name:\s*(.+)$/m)?.[1]?.trim() || dir;
        const description = fm
          .match(/^description:\s*>?\s*\n?([\s\S]*?)(?=\n\w[\w-]*:|\n---|$)/m)?.[1]
          ?.replace(/\n\s*/g, " ")
          .trim();
        const entry = {
          id: dir,
          name,
          description: description || `ponytail skill: ${dir}`,
          path: file,
          content: body,
        };
        await ctx.skill.transform((editor) => {
          if (editor.get(entry.id)) editor.remove(entry.id);
          editor.add(entry);
        });
      }
    } catch (e) {
      // skills optional
    }
  },
};

function existsSync(p) {
  try {
    fs.accessSync(p);
    return true;
  } catch {
    return false;
  }
}
