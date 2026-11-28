local wk = require("which-key")

wk.setup({
  preset = "classic",
  delay = 300,
  win = {
    border = "single", -- clean sharp border that pairs well with a monochrome/coal setup
  },
})

wk.add({
  { "<leader>s", group = "Search", mode = "n" },
  {
    "<leader>sk",
    function()
      require("telescope.builtin").keymaps()
    end,
    desc = "Search keymaps",
    mode = "n",
  },
  {
    "<leader>?",
    function()
      wk.show({ global = false })
    end,
    desc = "Buffer local keymaps",
    mode = "n",
  },
})
