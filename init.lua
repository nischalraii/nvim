
vim.opt.number=true
vim.opt.relativenumber=true
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.wrap = false

vim.opt.expandtab=true
vim.opt.tabstop=4
vim.opt.shiftwidth=4


vim.opt.clipboard = "unnamedplus"

vim.opt.scrolloff = 999

vim.opt.inccommand = "split"

vim.opt.ignorecase = true

vim.opt.termguicolors = true

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"


-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end

vim.opt.rtp:prepend(lazypath)


-- Setup lazy.nvim
require("lazy").setup({
  spec = 'plugins',
  checker = { enabled = true },
})

-- Load your dashboard on VimEnter and open it in a new tab for cleaner startup
-- vim.api.nvim_create_autocmd("VimEnter", {
-- callback = function()
-- require("custom_dashboard")
-- end
-- })

-- Disable arrow keys in Insert mode
vim.keymap.set("i", "<Up>", "<Nop>")
vim.keymap.set("i", "<Down>", "<Nop>")
vim.keymap.set("i", "<Left>", "<Nop>")
vim.keymap.set("i", "<Right>", "<Nop>")

-- Disable arrow keys in Normal mode
vim.keymap.set("n", "<Up>", "<Nop>")
vim.keymap.set("n", "<Down>", "<Nop>")
vim.keymap.set("n", "<Left>", "<Nop>")
vim.keymap.set("n", "<Right>", "<Nop>")
