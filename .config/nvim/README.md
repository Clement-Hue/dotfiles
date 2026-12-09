# Installation
- Install zig compiler
- Make sure to update all plugin (l + shift S to sync)
- Install the following package on your OS: fzf, lazygit, ripgrep, rustup and fd
# Documentation 
https://lazyvim-ambitious-devs.phillips.codes/course/chapter-2/

# AI assistance

CodeCompanion uses the GitHub Copilot HTTP adapter for chat and inline edits
(`:Copilot auth` if needed). Chat opens on the right at 40% of the editor width.
Submit with `Enter` in Normal mode or `Ctrl+s` in Insert mode.

- Toggle chat with `<leader>cc`, start a new chat with `<leader>cn`, or add a visual selection with `<leader>ca`.
- Edit inline with `<leader>ci`, open the action palette with `<leader>ct`, or pick a model in chat with `ga`.
- In chat, use `gY` to approve an edit, `gn` to reject it, or `gv` to view its diff.
- In an inline diff, use `ga` to accept a hunk or `gr` to reject it.
