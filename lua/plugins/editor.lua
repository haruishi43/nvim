-- Show invisible characters
vim.opt.list = true -- enable :list
vim.opt.listchars:append({
  space = "·", -- middle-dot for spaces
  tab = "»·", -- "»" at tab start, then a dot
  trail = "•", -- optional: bullet for trailing whitespace
  extends = "›", -- optional: show line overflow
  precedes = "‹",
})

return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    opts = {
      filesystem = {
        filtered_items = {
          -- hide filtered items; press H in the tree to show them
          visible = false,
          hide_dotfiles = false,
          -- .venv, work_dirs, data symlinks, *.egg-info, caches
          hide_gitignored = true,
          -- hidden even after H
          never_show = { ".git", "__pycache__" },
        },
      },
    },
  },
}

