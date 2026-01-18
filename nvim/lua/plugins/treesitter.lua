

return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      -- keep Tree-sitter for files
      -- but DO NOT use it for Vim/cmdline
      opts.highlight = opts.highlight or {}
      opts.highlight.disable = opts.highlight.disable or {}
      vim.list_extend(opts.highlight.disable, { "vim", "vimdoc" })
    end,
  },
  {
  "folke/noice.nvim",
  opts = {
    cmdline = { enabled = true },
    messages = { enabled = false },
    popupmenu = { enabled = false },
  }

}
  
}

