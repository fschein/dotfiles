-- Instala lazy.nvim se não estiver presente
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    lazypath
  })
end
vim.opt.rtp:prepend(lazypath)

-- Plugins
require("lazy").setup("plugins")

-- Configurações gerais
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.termguicolors = true
vim.opt.clipboard = "unnamedplus"

-- Trata arquivos .razor como html
vim.filetype.add({
  extension = {
    razor = "razor",
  },
})

-- Usa o parser de html para razor (treesitter)
vim.treesitter.language.register("html", "razor")

-- Define o filetype como razor, mas com highlight de html
vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  pattern = "*.razor",
  callback = function()
    vim.bo.filetype = "razor"
  end,
})

-- Ativa número relativo só no modo normal
vim.api.nvim_create_autocmd("InsertEnter", {
  pattern = "*",
  callback = function()
    vim.opt.relativenumber = false
  end,
})

vim.api.nvim_create_autocmd("InsertLeave", {
  pattern = "*",
  callback = function()
    vim.opt.relativenumber = true
  end,
})

-- Atalho para abrir nvim-tree
vim.keymap.set("n", "<C-n>", ":NvimTreeToggle<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<A-k>", ":move -2<CR>==")
vim.keymap.set("n", "<A-j>", ":move +1<CR>==")

-- Salvar automaticamente ao sair do modo de inserção
vim.api.nvim_create_autocmd("InsertLeave", {
  callback = function()
    vim.cmd("silent! write")
  end,
})


