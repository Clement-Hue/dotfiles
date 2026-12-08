local function share_terminal()
  local terminal
  for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_loaded(bufnr) and vim.bo[bufnr].buftype == "terminal" then
      if not terminal or vim.fn.getbufinfo(bufnr)[1].lastused > vim.fn.getbufinfo(terminal)[1].lastused then
        terminal = bufnr
      end
    end
  end
  if not terminal then
    vim.notify("No terminal buffer to share", vim.log.levels.INFO, { title = "Avante" })
    return
  end
  local count = vim.api.nvim_buf_line_count(terminal)
  local output = table.concat(vim.api.nvim_buf_get_lines(terminal, math.max(0, count - 200), -1, false), "\n")
  require("avante.api").ask({ question = "Can you fix the issue in this terminal output?\n\n```text\n" .. output .. "\n```" })
end

return {
  {
    "avante-corp/avante.nvim",
    version = false,
    -- Keep Lua code aligned with the published native libraries.
    tag = "v0.5.0",
    build = vim.fn.has("win32") ~= 0
      and "powershell -ExecutionPolicy Bypass -File Build.ps1 -BuildFromSource false"
      or "make",
    cmd = {
      "Avante", "AvanteAsk", "AvanteChat", "AvanteChatNew", "AvanteEdit",
      "AvanteFocus", "AvanteStop", "AvanteBuild", "AvanteSwitchProvider", "AvanteModels",
    },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "zbirenbaum/copilot.lua",
      "MunifTanjim/nui.nvim",
      { "ColinKennedy/mega.cmdparse", dependencies = { "ColinKennedy/mega.logging" } },
      "nvim-tree/nvim-web-devicons",
      "nvim-telescope/telescope.nvim",
      "MeanderingProgrammer/render-markdown.nvim",
    },
    keys = {
      { "<leader>cc", function() require("avante.api").toggle() end, mode = { "n", "v" }, desc = "Toggle Avante Chat" },
      { "<leader>cn", function() require("avante.api").ask({ new_chat = true }) end, mode = { "n", "v" }, desc = "New Avante Chat" },
      { "<leader>ca", function() require("avante.api").ask() end, mode = "v", desc = "Add selection to Avante" },
      { "<leader>ci", function() require("avante.api").edit() end, mode = { "n", "v" }, desc = "Avante Inline Edit" },
      { "<leader>ct", "<cmd>AvanteModels<cr>", desc = "Avante Models" },
      { "<leader>co", function() require("avante.api").focus() end, desc = "Focus Avante" },
      { "<leader>cp", function() require("avante.api").ask({ floating = true }) end, mode = { "n", "v" }, desc = "Prompt Avante" },
      { "<leader>cx", function() require("avante.api").add_selected_file(vim.api.nvim_buf_get_name(0)) end, desc = "Add file to Avante" },
      { "<leader>cd", function() require("avante.api").ask({ question = "@diagnostics Can you fix these?" }) end, desc = "Send diagnostics to Avante" },
      { "<leader>cT", share_terminal, desc = "Send terminal to Avante" },
    },
    opts = {
      provider = "copilot",
      mode = "agentic",
      providers = {
        copilot = {
          model = "gpt-5.6-luna",
        },
      },
      behaviour = {
        auto_suggestions = false,
        auto_apply_diff_after_generation = false,
        auto_approve_tool_permissions = false,
      },
      selection = {
        hint_display = "none",
      },
      windows = {
        position = "right",
        width = 40,
      },
      selector = { provider = "telescope" },
      file_selector = { provider = "telescope" },
      mappings = {
        diff = {
          ours = "gn",
          theirs = "gY",
          all_theirs = "gA",
        },
      },
    },
  },
}
