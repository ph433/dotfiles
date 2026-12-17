local M = {}

-- Hàm thiết lập toàn bộ phím tắt
function M.setup()
	-- 0. Chỉnh sửa nhanh trong Normal & Visual mode (Xóa, xuống dòng, chèn dấu cách)
	vis:map(vis.modes.NORMAL, '<Backspace>', 'X', 'Delete character before cursor')
	vis:map(vis.modes.NORMAL, '<C-h>', 'db', 'Delete word backwards')
	vis:map(vis.modes.NORMAL, '<Delete>', 'x', 'Delete character under cursor')
	vis:map(vis.modes.NORMAL, '<M-d>', 'dw', 'Delete word forward')
	vis:map(vis.modes.NORMAL, '<Enter>', '<vis-insert-newline>', 'Insert newline')
	vis:map(vis.modes.NORMAL, ' ', function() vis:insert(' ') end, 'Insert space')

	vis:map(vis.modes.VISUAL, '<Backspace>', 'd', 'Delete selection')
	vis:map(vis.modes.VISUAL, '<Delete>', 'x', 'Delete selection')

	-- 1. Copy / Paste hệ thống (Ctrl+C, Ctrl+V)
	vis:map(vis.modes.VISUAL, '<C-c>', function() vis:feedkeys('"+y') end, 'Copy to system clipboard')
	vis:map(vis.modes.NORMAL, '<C-c>', function() vis:feedkeys('"+yy') end, 'Select line content')
	vis:map(vis.modes.VISUAL, '<C-x>', function() vis:feedkeys('"+d') end, 'Cut to system clipboard')
	vis:map(vis.modes.NORMAL, '<C-x>', function() vis:feedkeys('<C-n>') end, 'Select next match / Add cursor')
	vis:map(vis.modes.NORMAL, '<C-v>', function() vis:feedkeys('"+P') end, 'Paste from system clipboard')
	vis:map(vis.modes.VISUAL, '<C-v>', function() vis:feedkeys('"+p') end, 'Paste over selection from system clipboard')
	
	-- 2. Undo / Redo (Ctrl+Z, Ctrl+Y)
	vis:map(vis.modes.NORMAL, '<C-z>', function() vis:feedkeys('u') end, 'Undo')
	vis:map(vis.modes.NORMAL, '<C-y>', function() vis:feedkeys('<C-r>') end, 'Redo')

	-- 3. Chọn tất cả (Ctrl+A)
	vis:map(vis.modes.NORMAL, '<C-a>', function() vis:feedkeys('ggVG') end, 'Select all')
	vis:map(vis.modes.VISUAL, '<C-a>', function() vis:feedkeys('<Escape>ggVG') end, 'Select all')

	-- 4. Điều hướng nhanh (Ctrl+Home/End, Ctrl+Left/Right)
	vis:map(vis.modes.NORMAL, '<C-Home>', function() vis:feedkeys('gg') end, 'Beginning of file')
	vis:map(vis.modes.NORMAL, '<C-End>', function() vis:feedkeys('G$') end, 'End of file')

	vis:map(vis.modes.NORMAL, '<C-Left>', function() vis:feedkeys('b') end, 'Word backward')
	vis:map(vis.modes.NORMAL, '<C-Right>', function() vis:feedkeys('w') end, 'Word forward')
	
	-- Visual: phím điều hướng không giữ Shift -> về Normal rồi di chuyển
	local exit_and_move = {
		['<Left>']    = '<Left>',
		['<Right>']   = '<Right>',
		['<Up>']      = '<Up>',
		['<Down>']    = '<Down>',
		['<C-Left>']  = 'b',
		['<C-Right>'] = 'w',
		['<C-Home>']  = 'gg',
		['<C-End>']   = 'G$',
	}
	for key, motion in pairs(exit_and_move) do
		vis:map(vis.modes.VISUAL, key, function()
			vis:feedkeys('<Escape>' .. motion)
		end, 'Exit visual and move')
	end

	-- 5. Bôi đen chuẩn Windows/VS Code (Shift + Mũi tên / Home / End)
	vis:map(vis.modes.NORMAL, '<S-Left>', function() vis:feedkeys('vh') end, 'Select char left')
	vis:map(vis.modes.NORMAL, '<S-Right>', function() vis:feedkeys('vl') end, 'Select char right')
	vis:map(vis.modes.VISUAL, '<S-Left>', function() vis:feedkeys('h') end, 'Extend char left')
	vis:map(vis.modes.VISUAL, '<S-Right>', function() vis:feedkeys('l') end, 'Extend char right')

	vis:map(vis.modes.NORMAL, '<C-S-Left>', function() vis:feedkeys('vb') end, 'Select word left')
	vis:map(vis.modes.NORMAL, '<C-S-Right>', function() vis:feedkeys('vw') end, 'Select word right')
	vis:map(vis.modes.VISUAL, '<C-S-Left>', function() vis:feedkeys('b') end, 'Extend word left')
	vis:map(vis.modes.VISUAL, '<C-S-Right>', function() vis:feedkeys('w') end, 'Extend word right')
	-- Bôi đen từ vị trí hiện tại về đầu / cuối toàn bộ file (Ctrl+Shift+Home / End)
	vis:map(vis.modes.NORMAL, '<C-S-Home>', function() vis:feedkeys('vgg') end, 'Select to beginning of file')
	vis:map(vis.modes.NORMAL, '<C-S-End>', function() vis:feedkeys('vG$') end, 'Select to end of file')
	vis:map(vis.modes.VISUAL, '<C-S-Home>', function() vis:feedkeys('gg') end, 'Extend to beginning of file')
	vis:map(vis.modes.VISUAL, '<C-S-End>', function() vis:feedkeys('G$') end, 'Extend to end of file')

	vis:map(vis.modes.NORMAL, '<S-Home>', function() vis:feedkeys('v^') end, 'Select to line start')
	vis:map(vis.modes.NORMAL, '<S-End>', function() vis:feedkeys('vg_') end, 'Select to line end')
	vis:map(vis.modes.VISUAL, '<S-Home>', function() vis:feedkeys('^') end, 'Extend to line start')
	vis:map(vis.modes.VISUAL, '<S-End>', function() vis:feedkeys('g_') end, 'Extend to line end')

	vis:map(vis.modes.NORMAL, '<S-Up>', function() vis:feedkeys('vk') end, 'Select line up')
	vis:map(vis.modes.NORMAL, '<S-Down>', function() vis:feedkeys('vj') end, 'Select line down')
	vis:map(vis.modes.VISUAL, '<S-Up>', function() vis:feedkeys('k') end, 'Extend line up')
	vis:map(vis.modes.VISUAL, '<S-Down>', function() vis:feedkeys('j') end, 'Extend line down')
	vis:map(vis.modes.NORMAL, 'U', 'yyp')
	vis:map(vis.modes.NORMAL, 's', 'gcc')  -- Dòng hiện tại
	vis:map(vis.modes.VISUAL, 's', 'gc')   -- Các dòng trong vùng chọn
end

return M
