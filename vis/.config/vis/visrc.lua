require('vis')
require('plugins/autopair')
require('plugins/vis-commentary')
local smart_space = require('spacetabmovnN')
local my_keymaps = require('my_keymaps')
-- 1. Cấu hình toàn cục và phím tắt (Chạy 1 lần khi khởi động)
vis.events.subscribe(vis.events.INIT, function()
	my_keymaps.setup()
	smart_space.setup({
        clear_key = '<Escape>'
    })
	-- Xử lý phím Mũi tên Lên
	vis:map(vis.modes.NORMAL, "<Up>", function()
	    local count = vis.count
	    vis.count = nil
	    if not count or count <= 1 then
	        vis:feedkeys("k")        -- nhanh, không đếm dòng
	        return
	    end
	    local sel = vis.win.selection
	    local line, col = sel.line, sel.col
	    sel:to(math.max(1, line - count), col)
	end)

	vis:map(vis.modes.NORMAL, "<Down>", function()
	    local count = vis.count
	    vis.count = nil
	    if not count or count <= 1 then
	        vis:feedkeys("j")
	        return
	    end
	    local sel = vis.win.selection
	    local line, col = sel.line, sel.col
	    sel:to(line + count, col)
	end)
end)

-- 2. Cấu hình giao diện cửa sổ (Chạy mỗi khi mở file)
vis.events.subscribe(vis.events.WIN_OPEN, function(win)
	win.options.numbers = true
	win.options.relativenumbers = true
	win.options.showtabs = true
	vis:command('set autoindent')
	vis:command('set expandtab on')
	vis:command('set tabwidth 4')
end)


-- Tạo một lệnh mới tên là ":run"
vis:command_register("run", function(argv, force, win, selection, range)
    local filepath = vis.win.file.path
    if filepath then
        local success, err = pcall(dofile, filepath)
        if not success then
            vis:info("Lỗi: " .. tostring(err))
        end
    else
        vis:info("File chưa được lưu!")
    end
    return true
end, "Chạy file Lua hiện tại")

-- Test sự kiện WIN_CLOSE
vis.events.subscribe(vis.events.WIN_CLOSE, function(win)
    local f = io.open("/tmp/log.txt", "a") -- Mở file ở chế độ ghi nối (append)
    if f then
        f:write("hello\n")
        f:close()
    end
end)

require('vis')

vis:command_register("lua", function(argv, force, win, selection, range)
    local code = table.concat(argv, " ")
    local func, err = load(code)
    if not func then
        vis:info(err)
        return false
    end
    local ok, res = pcall(func)
    if not ok then
        vis:info(res)
        return false
    end
    return true
end, "Thực thi mã Lua trực tiếp")

local function set_title(text)
    local tty = io.open("/dev/tty", "w")
    if not tty then return end
    tty:write("\027]0;" .. text:gsub("%c", "") .. "\007")
    tty:close()
end

vis.events.subscribe(vis.events.WIN_OPEN, function(win)
    local name = win.file.name or "[No Name]"
    set_title("vis " .. name)
end)
