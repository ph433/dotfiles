local M = {}

-- Hàm kiểm tra xem thanh ghi tìm kiếm '/' có dữ liệu hợp lệ không
local function has_search_pattern()
    local reg = vis.registers['/']
    return reg ~= nil and reg[1] ~= nil and reg[1] ~= ''
end

-- Hành động mặc định ở chế độ NORMAL cho các phím xóa phổ biến
local default_actions = {
    ['<Backspace>'] = '<vis-motion-char-prev>',
    ['<Escape>']    = '<vis-selections-remove-all>',
}

-- Hàm khởi tạo và gán phím tắt
function M.setup(opts)
    opts = opts or {}
    local clear_key = opts.clear_key or '<Backspace>'
    local clear_fallback = opts.clear_fallback or default_actions[clear_key]

    -- Gán phím Space ở chế độ NORMAL
    vis:map(vis.modes.NORMAL, ' ', function()
        if has_search_pattern() then
            vis:feedkeys('n')
        else
            vis:insert(' ')
        end
    end, 'Tìm tiếp theo (n) hoặc chèn khoảng trắng')

    -- Gán phím Tab ở chế độ NORMAL
    vis:map(vis.modes.NORMAL, '<Tab>', function()
        if has_search_pattern() then
            vis:feedkeys('N')
        else
            vis:feedkeys('<vis-selections-align>')
        end
    end, 'Tìm ngược lại (N) hoặc căn thẳng cột các vùng chọn')

    -- Gán phím xóa nhanh thanh ghi tìm kiếm (mặc định là Backspace)
    if clear_key then
        vis:map(vis.modes.NORMAL, clear_key, function()
            if has_search_pattern() then
                vis.registers['/'] = { '' }
                vis:info('Đã xóa thanh ghi tìm kiếm /')
            elseif clear_fallback then
                vis:feedkeys(clear_fallback)
            end
        end, 'Xóa thanh ghi tìm kiếm / hoặc chạy hành động mặc định')
    end
end

return M
