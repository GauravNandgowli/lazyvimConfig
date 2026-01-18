return {
  {
    "CRAG666/code_runner.nvim",
    config = function()
      require("code_runner").setup({
        mode = "vimux",
        focus = true,
        startinsert = true,

        -- 💾 Hooks: save before run, hot reloads allowed
        hooks = {
          before_run_file = function()
            vim.cmd("w") -- auto-save current file
          end,
          before_run_project = function()
            vim.cmd("wa") -- auto-save all files
          end,
        },

        -- 🧠 Filetype-based run commands (for DSA mode)
        filetype = {
          java = {
            "cd $dir && javac $fileName && java $fileNameWithoutExt",
          },
          cpp = {
            "cd $dir && g++ $fileName -o $fileNameWithoutExt && $dir/$fileNameWithoutExt",
          },
          c = {
            "cd $dir && gcc $fileName -o $fileNameWithoutExt && $dir/$fileNameWithoutExt",
          },
          python = "python3 $file",
          javascript = "node $file",
          typescript = "ts-node $file",
          go = "go run $file",
          rust = "cd $dir && cargo run",
        },

        -- ⚙️ Project-specific commands
        project = {
          ["~/Projects/nodeapp"] = {
            name = "Node App",
            command = "npm run dev",
          },
          ["~/Projects/javaapp"] = {
            name = "Java Backend",
            command = "mvn spring-boot:run",
          },
        },

        -- 🪟 Floating terminal style
        float = {
          border = "rounded",
          height = 0.4,
          width = 0.9,
          title = "🚀 Run Output",
          title_pos = "center",
        },
      })

      -- 🔑 Keymaps
      vim.keymap.set("n", "<leader>r", ":RunCode<CR>", { desc = "Run current file" })
      vim.keymap.set("n", "<leader>R", ":RunProject<CR>", { desc = "Run project command" })
      vim.keymap.set("n", "<leader>t", ":RunClose<CR>", { desc = "Close runner" })
    end,
  },
}
