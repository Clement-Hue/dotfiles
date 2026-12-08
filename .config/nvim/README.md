# Installation
- Install zig compiler
- Make sure to update all plugin (l + shift S to sync)
- Install the following package on your OS: fzf, lazygit, ripgrep, rustup and fd
# Documentation 
https://lazyvim-ambitious-devs.phillips.codes/course/chapter-2/

# AI assistance

Avante uses the native GitHub Copilot provider with manual edit review and reuses
your existing Copilot login (`:Copilot auth` if needed). Use `:AvanteModels` to
select a model available on your account. Copilot completions remain configured
separately. Avante is pinned to v0.5.0 to match its published native libraries.

- `<leader>cc`: toggle chat; `<leader>cn`: new chat
- `<leader>ca` (visual): share selection; `<leader>cx`: add current file
- `<leader>ci`: edit inline; `<leader>cp`: floating prompt
- `<leader>co`: focus chat; `<leader>ct`: select model
- `<leader>cd`: send diagnostics; `<leader>cT`: send the last 200 lines of the most recently used terminal
- In edit diffs: `gY` accepts the current change, `gn` rejects it, and `gA` accepts
  all incoming changes where supported. Save the buffer to finish tool edit review.

The former CodeCompanion CLI shortcuts now target Avante; there is no separate
Copilot CLI session. Avante's automatic suggestions are disabled to keep using
the existing Copilot completion setup.
