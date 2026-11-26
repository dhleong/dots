---@diagnostic disable-next-line: duplicate-set-field
vim.ui.input = function(...)
  return require("dhleong.ui").input(...)
end

---@diagnostic disable-next-line: duplicate-set-field
vim.ui.select = function(...)
  return require("dhleong.ui").select(...)
end

return {
  { "rhysd/vim-color-spring-night" },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = function()
        -- NOTE: For some reason if we apply termguicolors in options, that
        -- breaks the colorscheme (at least, in tmux)
        vim.cmd.colorscheme("spring-night")
        vim.o.termguicolors = true
      end,
    },
  },

  {
    "nvim-lualine/lualine.nvim",
    opts = {
      options = {
        icons_enabled = false,
        component_separators = { left = "", right = "" },
        section_separators = { left = "", right = "" },
        disabled_filetypes = {},
        always_divide_middle = true,
      },
      sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch" },
        lualine_c = { "filename" },
        lualine_x = { "filetype" },
        lualine_y = {
          "diagnostics",
          -- { lsp_status, cond = lsp_status_exists }
        },
        lualine_z = { "location" },
      },
    },
  },

  {
    "snacks.nvim",
    keys = {
      -- Yes it's a duplicate because I keep forgetting
      {
        "<leader>cn",
        function()
          Snacks.notifier.hide()
        end,
        desc = "Clear all notifications",
      },
      {
        "<leader>dn",
        function()
          Snacks.notifier.hide()
        end,
        desc = "Dismiss all notifications",
      },
    },
  },

  {
    "catgoose/nvim-colorizer.lua",
    event = "BufReadPre",
    opts = {
      filetypes = {
        "*",
        clojure = {
          parsers = {
            hex = {
              aarrggbb = true,
            },
            names = {
              enable = false,
              custom = function()
                return {
                  [":brown"] = "#875f00",
                }
              end,
            },
          },
        },
      },
    },
  },

  {
    "MeanderingProgrammer/render-markdown.nvim",
    -- dependencies = { "nvim-treesitter/nvim-treesitter" },
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.icons" },
    ft = { "markdown" },
    ---@module 'render-markdown'
    ---@type render.md.UserConfig
    opts = {
      heading = {
        icons = { " " },
        sign = false,
      },
      link = {
        image = "📷 ",
        email = "📧 ",
        hyperlink = "🔗 ",
        footnote = { icon = "📎 " },
        wiki = { icon = "📖 " },
        -- Per-site icons; each merges into the default entry, keeping its pattern
        custom = {
          web = { icon = "🌐 " },
          apple = { icon = "🍎 " },
          discord = { icon = "💬 " },
          github = { icon = "🐙 " },
          gitlab = { icon = "🦊 " },
          google = { icon = "🔍 " },
          hackernews = { icon = "📰 " },
          linkedin = { icon = "👔 " },
          microsoft = { icon = "🪟 " },
          neovim = { icon = "💚 " },
          reddit = { icon = "👽 " },
          slack = { icon = "💼 " },
          stackoverflow = { icon = "🥞 " },
          steam = { icon = "🎮 " },
          twitter = { icon = "🐦 " },
          wikipedia = { icon = "📚 " },
          x = { icon = "🐦 " },
          youtube = { icon = "📺 " },
          youtube_short = { icon = "📺 " },
        },
      },
      checkbox = {
        unchecked = { icon = "⬜ " },
        checked = { icon = "✅ " },
        custom = {
          todo = { rendered = "⏳ " },
        },
      },
      -- GitHub (first five) and Obsidian callouts: > [!NOTE] and friends
      callout = {
        note = { rendered = "📝 Note" },
        tip = { rendered = "💡 Tip" },
        important = { rendered = "❗ Important" },
        warning = { rendered = "🚧 Warning" },
        caution = { rendered = "🛑 Caution" },
        abstract = { rendered = "📋 Abstract" },
        summary = { rendered = "📋 Summary" },
        tldr = { rendered = "📋 Tldr" },
        info = { rendered = "📘 Info" },
        todo = { rendered = "📌 Todo" },
        hint = { rendered = "💡 Hint" },
        success = { rendered = "✅ Success" },
        check = { rendered = "✅ Check" },
        done = { rendered = "✅ Done" },
        question = { rendered = "❓ Question" },
        help = { rendered = "❓ Help" },
        faq = { rendered = "❓ Faq" },
        attention = { rendered = "👀 Attention" },
        failure = { rendered = "❌ Failure" },
        fail = { rendered = "❌ Fail" },
        missing = { rendered = "❌ Missing" },
        danger = { rendered = "⚡ Danger" },
        error = { rendered = "💥 Error" },
        bug = { rendered = "🐛 Bug" },
        example = { rendered = "🧪 Example" },
        quote = { rendered = "💬 Quote" },
        cite = { rendered = "💬 Cite" },
      },
    },
  },
}
