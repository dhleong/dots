return {
  {
    dev = true,
    keys = {
      {
        "g/",
        function()
          require("jean").prompt_inline()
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
        "<leader>ch",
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
    opts = {
      provider = "pi",
    },
  },
}
