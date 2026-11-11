require('vis')

local open = {
	['('] = ')', ['['] = ']', ['{'] = '}',
	['"'] = '"', ["'"] = "'", ['`'] = '`',
	-- ['<'] = '>',  -- để tắt cho C/C++ (#include <...>, a < b)
}

local close = {}
for _, c in pairs(open) do close[c] = true end

-- chỉ tự đóng cặp khi phía sau là khoảng trắng / cuối dòng / ký tự đóng
local function can_pair(c)
	return c == nil or c == '' or c:match('[%s%)%]%}>]') ~= nil
end

vis.events.subscribe(vis.events.INPUT, function(key)
	local win = vis.win
	if not win then return end
	local file, sel = win.file, win.selection
	local pos = sel.pos
	if not pos then return end
	local after = file:content(pos, 1)

	-- gõ đúng ký tự đóng đã có sẵn -> nhảy qua
	if close[key] and after == key then
		sel.pos = pos + 1
		return true
	end

	local closing = open[key]
	if closing and can_pair(after) then
		file:insert(pos, key .. closing)
		sel.pos = pos + 1
		return true
	end
	-- return nil -> vis chèn phím như bình thường
end)

vis:map(vis.modes.INSERT, '<Backspace>', function()
	local win = vis.win
	local file, sel = win.file, win.selection
	local pos = sel.pos
	if not pos or pos == 0 then return 0 end

	local before = file:content(pos - 1, 1)
	local after  = file:content(pos, 1)
	local n = (open[before] and open[before] == after) and 2 or 1

	file:delete(pos - 1, n)
	sel.pos = pos - 1
	return 0                       -- KHÔNG return 1 (sẽ nuốt phím sau)
end, 'Xoá ký tự trước con trỏ (xoá cả cặp rỗng)')

vis:map(vis.modes.INSERT, '<Enter>', function()
	local win = vis.win
	local file, sel = win.file, win.selection
	local pos = sel.pos
	if not pos then return 0 end

	local before = pos > 0 and file:content(pos - 1, 1) or nil
	local after  = file:content(pos, 1)

	local indent = ''
	if vis.options.autoindent then
		indent = (file.lines[sel.line] or ''):match('^[ \t]*') or ''
	end
	local unit = win.options.expandtab
		and string.rep(' ', win.options.tabwidth or 8) or '\t'

	local text, cur
	if (before == '(' or before == '[' or before == '{') and open[before] == after then
		text = '\n' .. indent .. unit .. '\n' .. indent
		cur  = pos + 1 + #indent + #unit
	else
		text = '\n' .. indent          -- luôn copy indent, kể cả dòng trống
		cur  = pos + #text
	end

	-- đừng để con trỏ rơi vào "dòng ma" sau \n cuối file (như vis_insert_nl làm)
	local eof     = pos == file.size
	local prev_nl = pos > 0 and file:content(pos - 1, 1) == '\n'
	file:insert(pos, text)
	if eof then
		if prev_nl then cur = pos else file:insert(file.size, '\n') end
	end
	sel.pos = cur

	-- vis chỉ gọt indent lúc Esc khi phím ngay trước là <Enter>.
	-- <vis-nop> = "Ignore key, do nothing" -> cắt chuỗi đó, giữ nguyên indent.
	vis:feedkeys('<vis-nop>')
	return 0
end, 'Enter thông minh + giữ indent')