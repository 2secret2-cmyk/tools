script_name("atools_checker")
local dlstatus = require("moonloader").download_status

scripts = {}

function downloadLogo()
	local dirPath = getWorkingDirectory() .. "\\resource"
	local filePath = dirPath .. "\\logo1.png"
	local url = "https://raw.githubusercontent.com/2secret2-cmyk/tools/main/logo1.png"

	if not doesDirectoryExist(dirPath) then
		createDirectory(dirPath)
	end

	-- Remove an empty or obviously incomplete old file so it can be downloaded again.
	if doesFileExist(filePath) then
		local size = getSizeFile(filePath)
		if size and size > 100 then
			sampAddChatMessage("[atools_checker] logo1.png already exists (" .. size .. " bytes).", 0x00FF00)
			return
		end
		os.remove(filePath)
	end

	sampAddChatMessage("[atools_checker] Downloading logo1.png from GitHub...", 0xFFFF00)

	downloadUrlToFile(url, filePath, function(id, status, p1, p2)
		if status == dlstatus.STATUS_ENDDOWNLOADDATA then
			if doesFileExist(filePath) then
				local size = getSizeFile(filePath)
				if size and size > 100 then
					sampAddChatMessage("[atools_checker] logo1.png downloaded (" .. size .. " bytes).", 0x00FF00)
				else
					os.remove(filePath)
					sampAddChatMessage("[atools_checker] Download failed: file is empty or incomplete.", 0xFF4444)
				end
			else
				sampAddChatMessage("[atools_checker] Download failed: file was not created.", 0xFF4444)
			end
		else
			sampAddChatMessage("[atools_checker] logo1.png download error. Status: " .. tostring(status), 0xFF4444)
			if doesFileExist(filePath) then
				os.remove(filePath)
			end
		end
	end)
end

function main()
	if not isSampLoaded() or not isSampfuncsLoaded() then
		return
	end

	onSystemInitialized()

	while not isSampAvailable() do
		wait(100)
	end

	-- ��������� �������� � �������� ��������
	downloadLogo()

	local slot0_000C = {}

	for arg4, arg5 in ipairs(scripts) do
		if arg5.name == "atoolsW" then
			arg5.version = tonumber(arg5.version)
			arg5.size = getSizeFile(arg5.path)

			table.insert(slot0_000C, arg5)
		end
	end

	if #slot0_000C > 1 then
		local slot1_001F = 1

		for arg5, slot6_002C in ipairs(slot0_000C) do
			print(arg6.filename, arg6.size)

			if arg0[slot1_001F].version < arg6.version then
				deleteScript(arg0[slot1_001F])
				table.remove(arg0, slot1_001F)

				local slot1_0031 = arg5
			end
		end
	end

	if #slot0_000C > 1 then
		local slot1_0034 = 1

		for arg5, slot6_002C in ipairs(slot0_000C) do
			if arg0[slot1_0034].size < arg6.size then
				deleteScript(arg0[slot1_0034])
				table.remove(arg0, slot1_0034)
