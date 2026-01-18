return {
  {
    "nvim-telescope/telescope.nvim",
    cmd = "Telescope", -- lazy-load on :Telescope
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    opts = {}, -- use LazyVim defaults for now
  },
}
