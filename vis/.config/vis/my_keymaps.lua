local M = {}

function M.setup()
    local N = vis.modes.NORMAL
    local V = vis.modes.VISUAL

    -- 0. Chỉnh sửa nhanh
    vis:map(N, '<Backspace>', 'X')
    vis:map(N, '<C-h>',       'db')
    vis:map(N, '<Delete>',    'x')
    vis:map(N, '<M-d>',       'dw')
    vis:map(N, '<Enter>',     '<vis-insert-newline>')
    vis:map(N, ' ', function() vis:insert(' ') end)

    vis:map(V, '<Backspace>', 'd')
    vis:map(V, '<Delete>',    'x')

    -- 1. Clipboard hệ thống
    vis:map(N, '<C-c>', '"+yy')
    vis:map(N, '<C-x>', '<C-n>')
    vis:map(N, '<C-v>', '"+P')

    vis:map(V, '<C-c>', '"+y')
    vis:map(V, '<C-x>', '"+d')
    vis:map(V, '<C-v>', '"+p')

    -- 2. Undo / Redo
    vis:map(N, '<C-z>', 'u')
    vis:map(N, '<C-y>', '<C-r>')

    -- 3. Chọn tất cả
    vis:map(N, '<C-a>', 'ggVG')
    vis:map(V, '<C-a>', '<Escape>ggVG')

    -- 4. Điều hướng
    vis:map(N, '<C-Home>',  'gg')
    vis:map(N, '<C-End>',   'G$')
    vis:map(N, '<C-Left>',  'b')
    vis:map(N, '<C-Right>', 'w')

    vis:map(V, '<C-Home>',  'gg')
    vis:map(V, '<C-End>',   'G$')
    vis:map(V, '<C-Left>',  'b')
    vis:map(V, '<C-Right>', 'w')

    -- 5. Bắt đầu bôi đen
    vis:map(N, '<S-Left>',    'vh')
    vis:map(N, '<S-Right>',   'vl')
    vis:map(N, '<S-Up>',      'vk')
    vis:map(N, '<S-Down>',    'vj')
    vis:map(N, '<S-Home>',    'v^')
    vis:map(N, '<S-End>',     'vg_')
    vis:map(N, '<C-S-Left>',  'vb')
    vis:map(N, '<C-S-Right>', 'vw')
    vis:map(N, '<C-S-Home>',  'vgg')
    vis:map(N, '<C-S-End>',   'vG$')

    -- 6. Mở rộng vùng chọn
    vis:map(V, '<S-Left>',    'h')
    vis:map(V, '<S-Right>',   'l')
    vis:map(V, '<S-Up>',      'k')
    vis:map(V, '<S-Down>',    'j')
    vis:map(V, '<S-Home>',    '^')
    vis:map(V, '<S-End>',     'g_')
    vis:map(V, '<C-S-Left>',  'b')
    vis:map(V, '<C-S-Right>', 'w')
    vis:map(V, '<C-S-Home>',  'gg')
    vis:map(V, '<C-S-End>',   'G$')

    -- 7. Nhân đôi dòng / Comment
    vis:map(N, 'U', 'yyp')
    vis:map(N, 's', 'gcc')
    vis:map(V, 's', 'gc')
end

return M
