// nodeterm managed plugin — do not edit (reinstalled at app launch)
// OpenCode 2.x plugin (a directory, so that no OpenCode 1.x ever loads it).
import fs from 'node:fs'
import http from 'node:http'

// The SAME quote-aware parser every TS consumer of the endpoint file uses, embedded verbatim
// (this plugin runs standalone under Bun/node — it cannot import from the app). Values are
// posixQuote'd since #351; a quote-blind read would present a token wrapped in literal quotes,
// which the hook server's constant-time bearer check rejects on every POST.
const parseEndpointEnv = function parseEndpointEnv(text2) {
  const env = {};
  for (const line of text2.split("\n")) {
    const i = line.indexOf("=");
    if (i <= 0) continue;
    let v = line.slice(i + 1);
    if (v.length >= 2 && v.charAt(0) === "'" && v.charAt(v.length - 1) === "'") {
      v = v.slice(1, -1).split("'\\''").join("'");
    }
    env[line.slice(0, i)] = v;
  }
  return env;
}

const LATCH = Symbol.for('nodeterm.opencode.status.api')
// true when this API may arm: nothing armed yet, or this same API armed first.
const claim = (api) => {
  const owner = globalThis[LATCH]
  if (owner && owner !== api) return false
  globalThis[LATCH] = api
  return true
}

const makePoster = () => {
  const nodeId = process.env.NODETERM_NODE_ID
  if (!nodeId) return null
  const live = () => {
    const conf = {
      port: process.env.NODETERM_HOOK_PORT,
      sock: process.env.NODETERM_HOOK_SOCK,
      token: process.env.NODETERM_HOOK_TOKEN,
      version: process.env.NODETERM_HOOK_VERSION,
      tokenDir: process.env.NODETERM_NODE_TOKEN_DIR
    }
    try {
      const file = process.env.NODETERM_HOOK_ENDPOINT
      if (file) {
        const env = parseEndpointEnv(fs.readFileSync(file, 'utf8'))
        if ('NODETERM_HOOK_PORT' in env) conf.port = env.NODETERM_HOOK_PORT
        if ('NODETERM_HOOK_SOCK' in env) conf.sock = env.NODETERM_HOOK_SOCK
        if ('NODETERM_HOOK_TOKEN' in env) conf.token = env.NODETERM_HOOK_TOKEN
        if ('NODETERM_HOOK_VERSION' in env) conf.version = env.NODETERM_HOOK_VERSION
        // The v2 endpoint line: where this instance keeps per-node tokens.
        if ('NODETERM_NODE_TOKEN_DIR' in env) conf.tokenDir = env.NODETERM_NODE_TOKEN_DIR
      }
    } catch {}
    return conf
  }
  // The PER-NODE capability, read fresh per POST from <dir>/<nodeId> — a lookup by name, never a
  // scan, so this session can only ever present its own. Missing (pre-v2 endpoint, a node whose
  // token was never materialised) is an ordinary state: the header goes out EMPTY and the server
  // reads that as legacy, exactly like every client that predates this.
  const nodeToken = (dir) => {
    try {
      if (!dir) return ''
      return fs.readFileSync(dir + '/' + nodeId, 'utf8').split('\n')[0].trim()
    } catch {
      return ''
    }
  }
  return (event, extra) => {
    try {
      const { port, sock, token, version, tokenDir } = live()
      if (!token || (!sock && !port)) return
      const payload = JSON.stringify({ event, ...extra })
      const headers = {
        'content-type': 'application/x-www-form-urlencoded',
        'x-nodeterm-hook-token': token,
        'x-nodeterm-node-token': nodeToken(tokenDir)
      }
      const body =
        'nodeId=' + encodeURIComponent(nodeId) +
        '&version=' + encodeURIComponent(version || '') +
        '&payload=' + encodeURIComponent(payload)
      if (sock && typeof Bun !== 'undefined') {
        fetch('http://localhost/hook/opencode', { method: 'POST', unix: sock, headers, body }).catch(() => {})
      } else if (sock) {
        const req = http.request(
          { socketPath: sock, path: '/hook/opencode', method: 'POST', headers },
          (res) => res.resume()
        )
        req.on('error', () => {})
        req.end(body)
      } else {
        fetch('http://127.0.0.1:' + port + '/hook/opencode', { method: 'POST', headers, body }).catch(() => {})
      }
    } catch {}
  }
}

// A subagent runs in a CHILD session (session.created carries parentID). Its turn boundaries are
// not the node's — a child's execution.started would re-key the node to the child's session and
// its succeeded would read as the node going idle mid-turn — but a child's permission or form
// DOES block the node's work, so those are forwarded under the root session id.
const translate = (post, children) => {
  const root = (id) => {
    let cur = id
    for (let i = 0; i < 16 && cur && children.has(cur); i++) cur = children.get(cur)
    return cur
  }
  return (ev) => {
    if (!ev || typeof ev.type !== 'string') return
    const d = ev.data || {}
    const sid = typeof d.sessionID === 'string' ? d.sessionID : undefined
    switch (ev.type) {
      case 'session.created':
        if (sid && typeof d.parentID === 'string' && d.parentID) {
          children.set(sid, d.parentID)
          if (children.size > 500) {
            for (const first of children.keys()) { children.delete(first); break }
          }
          return
        }
        return post('session.created', { sessionID: sid })
      case 'session.execution.started':
        if (sid && children.has(sid)) return
        return post('message.updated', { sessionID: sid, role: 'user' })
      case 'session.execution.succeeded':
      case 'session.execution.interrupted':
        if (sid && children.has(sid)) return
        return post('session.idle', { sessionID: sid })
      case 'session.execution.failed':
        if (sid && children.has(sid)) return
        return post('session.error', { sessionID: sid })
      case 'permission.asked':
      case 'permission.replied':
        return post(ev.type, { sessionID: root(sid) })
      case 'form.created': {
        const f = d.form || {}
        return post('question.asked', { sessionID: root(typeof f.sessionID === 'string' ? f.sessionID : sid) })
      }
      case 'form.replied':
        return post('question.replied', { sessionID: root(sid) })
      case 'form.cancelled':
        return post('question.rejected', { sessionID: root(sid) })
    }
  }
}

export default {
  id: 'nodeterm-status',
  async setup(ctx) {
    if (!ctx || !ctx.event || typeof ctx.event.subscribe !== 'function') return
    // The shared background server's env belongs to whichever pane started it (see above).
    const argv = (typeof process !== 'undefined' && process.argv) || []
    if (argv.includes('--service')) return
    const post = makePoster()
    if (!post) return
    if (!claim('v2')) return
    const children = new Map()
    const onEvent = translate(post, children)
    const controller = new AbortController()
    ;(async () => {
      for await (const ev of ctx.event.subscribe({ signal: controller.signal })) {
        try { onEvent(ev) } catch {}
      }
    })().catch(() => {})
    try {
      if (ctx.tool && typeof ctx.tool.hook === 'function') {
        // A throw here would FAIL the tool call (execute.before may reject one) — never throw.
        await ctx.tool.hook('execute.before', (input) => {
          try {
            const sid = input && input.sessionID
            if (sid && children.has(sid)) return
            post('tool.execute.before', { sessionID: sid })
          } catch {}
        })
      }
    } catch {}
    return () => controller.abort()
  }
}
