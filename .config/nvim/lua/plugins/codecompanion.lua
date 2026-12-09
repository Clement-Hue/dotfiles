return {
  {
    "olimorris/codecompanion.nvim",
    tag = "v20.5.0",
    cmd = { "CodeCompanion", "CodeCompanionChat", "CodeCompanionActions" },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
      "zbirenbaum/copilot.lua",
    },
    keys = {
      { "<leader>ct", "<cmd>CodeCompanionActions<cr>",     mode = { "n", "x" }, desc = "CodeCompanion actions" },
      { "<leader>cc", "<cmd>CodeCompanionChat Toggle<cr>", mode = { "n", "x" }, desc = "Toggle CodeCompanion chat" },
      { "<leader>cn", "<cmd>CodeCompanionChat<cr>",        mode = { "n", "x" }, desc = "New CodeCompanion chat" },
      { "<leader>ca", "<cmd>CodeCompanionChat Add<cr>",    mode = "x",          desc = "Add selection to chat" },
      { "<leader>ci", "<cmd>CodeCompanion<cr>",            mode = { "n", "x" }, desc = "CodeCompanion inline edit" },
    },
    opts = {
      adapters = {
        acp = { opts = { show_presets = false, subagents = false } },
      },
      display = {
        chat = {
          window = { layout = "vertical", position = "right", width = 0.4 },
        },
      },
      prompt_library = {
        ["MR Summary"] = {
          interaction = "chat",
          description = "Generate a merge request summary in markdown",
          opts = { alias = "mr" },
          prompts = {
            {
              role = "user",
              content = function()
                return string.format(
                  [[Analyze the following git diff and generate a merge request description in markdown with:
|- **Summary**: what changed and why
|- **Problem**: what issue does this MR address
|- **Changes**: a bullet list of key changes

```diff
%s
```]],
                  vim.fn.system({ "git", "diff", "dev...HEAD" })
                )
              end,
            },
          },
        },
      },
      interactions = {
        chat = {
          adapter = "copilot",
          tools = {
            opts = { default_tools = { "agent" } },
          },
        },
        inline = { adapter = { name = "copilot" } },
        shared = {
          keymaps = {
            always_accept = { modes = { n = "gA" } },
            accept_change = { modes = { n = "gY" } },
            reject_change = { modes = { n = "gn" } },
            cancel = { modes = { n = "gq" } },
          },
        },
      },
    },
  }
}
