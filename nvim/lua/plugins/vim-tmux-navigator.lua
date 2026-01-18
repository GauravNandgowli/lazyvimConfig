return {
  "christoomey/vim-tmux-navigator",
  lazy = false,       -- load immediately
  priority = 1000,    -- load before other UI/keymap plugins
  init = function()   -- proper Lazy.nvim hook
    vim.keymap.set("n", "<C-h>", "<Cmd>TmuxNavigateLeft<CR>", { silent = true })
    vim.keymap.set("n", "<C-j>", "<Cmd>TmuxNavigateDown<CR>", { silent = true })
    vim.keymap.set("n", "<C-k>", "<Cmd>TmuxNavigateUp<CR>", { silent = true })
    vim.keymap.set("n", "<C-l>", "<Cmd>TmuxNavigateRight<CR>", { silent = true })
  end,
}
