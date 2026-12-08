vim.opt.number = true           -- Hiển thị số dòng
vim.opt.relativenumber = true   -- Số dòng tương đối
vim.opt.virtualedit = "onemore"
vim.opt.ignorecase = true       -- Không phân biệt hoa thường khi tìm
vim.opt.smartcase = true        -- Tự nhận diện hoa thường nếu ta gõ chữ Hoa
vim.opt.mouse = ""
vim.opt.clipboard = "unnamedplus" -- Clipboard hệ thống
vim.opt.title = true
vim.opt.titlestring = "nvim - %t" -- Hiển thị chữ "nvim - [tên_file]"
vim.opt.tabstop = 4        -- Quy định 1 ký tự Tab hiển thị bằng 4 khoảng trắng
vim.opt.shiftwidth = 4     -- Số khoảng trắng được thụt vào khi dùng lệnh > hoặc <
vim.opt.softtabstop = 4    -- Số khoảng trắng được thêm/xóa khi nhấn Tab/Backspace
vim.opt.guicursor:append("i:block")
vim.keymap.set("n", "$", "$l", { desc = "Go past the end of line" })
vim.keymap.set("n", "<End>", "<End>l", { desc = "Go past the end of line" })
-- 2. Gán highlight group tương ứng cho từng mode qua guicursor
vim.opt.guicursor = "n-v-c:block-NormalCursor,i-ci-ve:block-InsertCursor"

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
vim.opt.rtp:prepend(lazypath)

-- Bật bộ nhớ đệm bytecode để nạp Lua nhanh hơn
if vim.loader then
  vim.loader.enable()
end

-- Cố định provider để Neovim không phải quét hệ thống
vim.g.clipboard = {
  name = "xclip",
  copy = {
    ["+"] = "xclip -selection clipboard",
    ["*"] = "xclip -selection primary",
  },
  paste = {
    ["+"] = "xclip -selection clipboard -o",
    ["*"] = "xclip -selection primary -o",
  },
  cache_enabled = 1,
}
	
local function split_and_indent_normal()
  local row, col = unpack(vim.api.nvim_win_get_cursor(0))
  local indent = string.rep(' ', col)

  -- Chèn một dòng mới vào ngay dưới dòng hiện tại
  vim.api.nvim_buf_set_lines(0, row, row, false, { indent })

  -- Đưa con trỏ xuống dòng mới tại đúng vị trí indent
  vim.api.nvim_win_set_cursor(0, { row + 1, col })
end

vim.keymap.set('n', '<S-CR>', split_and_indent_normal, { 
  desc = 'Tạo dòng mới bên dưới với indent theo vị trí con trỏ' 
})

-- Đây là danh sách các plugin nạp vào Lazy
require("config.autocmds")
require("lazy").setup("plugins")
require("keymaps")
require("keyfunctions")
require("keyfunctions_dir")
require('config.dynamic_keywords').setup()
