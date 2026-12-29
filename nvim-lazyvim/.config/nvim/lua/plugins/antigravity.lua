return {
  "Showwaiyan/antigravity.nvim",
  keys = {
    { "<leader>aa", "<cmd>AntigravityAsk<cr>", desc = "Ask Antigravity" },
    { "<leader>aa", ":AntigravityAsk ", mode = "v", desc = "Ask Antigravity (Selection)" },
    { "<leader>as", "<cmd>AntigravitySelect<cr>", desc = "Antigravity Presets" },
    { "<leader>as", ":AntigravitySelect<cr>", mode = "v", desc = "Antigravity Presets (Selection)" },
    { "<leader>ag", "<cmd>AntigravityToggle<cr>", desc = "Toggle Antigravity Terminal" },
  },
  opts = {
    cmd = "agy",
    ask = {
      split = "right", -- "right", "left", "above", "below"
      width = 0.4,
    },
    mappings = {
      scroll_up = "<C-u>",
      scroll_down = "<C-d>",
    },
  },
}
