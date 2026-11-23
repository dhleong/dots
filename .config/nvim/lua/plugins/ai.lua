local AI_PLUGIN = "opencode"

return {
  {
    dev = true,
    keys = {
      {
        "g/",
        function()
          require("jean").prompt()
        end,
      },
      {
        "]t",
        function()
          require("jean").next_thread()
        end,
        desc = "Jean: next thread",
      },
      {
        "[t",
        function()
          require("jean").prev_thread()
        end,
        desc = "Jean: previous thread",
      },
      {
        "<leader>jt",
        function()
          require("jean").threads()
        end,
        desc = "Jean: list threads",
      },
      {
        "<leader>ctd",
        function()
          require("jean").submit("Implement the TODO or FIXME closest to the current line")
        end,
      },
    },
    "dhleong/jean.nvim",
    opts = {},
  },

  {
    import = "plugins.ai.avante",
    enabled = AI_PLUGIN == "avante",
  },

  {
    import = "plugins.ai.claude",
    enabled = AI_PLUGIN == "claude",
  },

  {
    import = "plugins.ai.codecompanion",
    enabled = AI_PLUGIN == "codecompanion",
  },

  {
    import = "plugins.ai.opencode",
    enabled = AI_PLUGIN == "opencode",
  },
}
