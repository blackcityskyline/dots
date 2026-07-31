local utils = require("mp.utils")
local msg = require("mp.msg")

require("mp.options")

options = {}
options.MoveToFolder = false

if package.config:sub(1, 1) == "/" then
	options.DeletedFilesPath = utils.join_path(os.getenv("HOME"), "delete_file")
	ops = "unix"
else
	options.DeletedFilesPath = utils.join_path(os.getenv("USERPROFILE"), "delete_file")
	ops = "win"
end

-- Читаем конфиг из ~/.config/mpv/script-opts/delete-file.conf
read_options(options, "delete-file")

del_list = {}

function createDirectory()
	if not utils.file_info(options.DeletedFilesPath) then
		-- ИСПРАВЛЕНО: Добавлен -p, чтобы mkdir в Arch не падал
		os.execute(string.format('mkdir -p "%s"', options.DeletedFilesPath))
	end
end

function contains_item(l, i)
	local _, file_name = utils.split_path(i)
	for k, v in pairs(l) do
		if v == i then
			mp.osd_message("undeleting current file")
			msg.info("undeleting file: ", file_name)
			l[k] = nil
			return true
		end
	end
	mp.osd_message("deleting current file")
	msg.info("deleting file: ", file_name)
	return false
end

function mark_delete()
	-- ИСПРАВЛЕНО: Берем чистый путь, который mpv гарантированно понимает
	local file_path = mp.get_property("path")
	if not file_path or file_path:find("^http") then
		return
	end

	local final_path = file_path
	if not file_path:find("^/") then
		local work_dir = mp.get_property("working-directory")
		final_path = utils.join_path(work_dir, file_path)
	end

	if not contains_item(del_list, final_path) then
		table.insert(del_list, final_path)
	end
end

function delete()
	if #del_list == 0 then
		return
	end

	if options.MoveToFolder then
		createDirectory()
	end

	for i, v in pairs(del_list) do
		if options.MoveToFolder then
			msg.info("moving: ", v)
			local _, file_name = utils.split_path(v)

			for i = 1, 100 do
				if i > 1 then
					if file_name:find("[.].+$") then
						file_name = file_name:gsub("([.].+)$", string.format("_%d%%1", i))
					else
						file_name = string.format("%s_%d", file_name, i)
					end
				end

				local movedPath = utils.join_path(options.DeletedFilesPath, file_name)
				local fileInfo = utils.file_info(movedPath)
				if not fileInfo then
					-- ИСПРАВЛЕНО: Если os.rename споткнется о разные файловые системы, подстрахует системный mv
					local ok, err = os.rename(v, movedPath)
					if not ok then
						os.execute(string.format('mv "%s" "%s"', v, movedPath))
					end
					break
				else
					msg.warn("File (" .. file_name .. ") already exists")
				end
			end
		else
			msg.info("deleting: ", v)
			local ok, err, code = os.remove(v)
			if not ok then
				msg.error("failed deleting file: ", err, code)
			end
		end
	end
end

function showList()
	local delString = "Delete Marks:\n"
	for _, v in pairs(del_list) do
		local dFile = v:gsub("/", "\\")
		delString = delString .. dFile:match("\\*([^\\]*)$") .. "; "
	end
	if delString:find(";") then
		mp.osd_message(delString)
		return delString
	elseif showListTimer then
		showListTimer:kill()
	end
end
showListTimer = mp.add_periodic_timer(1, showList)
showListTimer:kill()

function list_marks()
	if showListTimer:is_enabled() then
		showListTimer:kill()
		mp.osd_message("", 0)
	else
		local delString = showList()
		if delString and delString:find(";") then
			showListTimer:resume()
			msg.info(delString)
		else
			showListTimer:kill()
		end
	end
end

mp.add_key_binding("ctrl+DEL", "delete_file", mark_delete)
mp.add_key_binding("alt+DEL", "list_marks", list_marks)
mp.add_key_binding("ctrl+shift+DEL", "clear_list", function()
	mp.osd_message("un-delete all")
	del_list = {}
end)
mp.register_event("shutdown", delete)
