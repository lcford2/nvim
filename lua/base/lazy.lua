-----------------------------------------------------------
-- Plugin manager configuration file
-----------------------------------------------------------

-- Plugin manager: lazy.nvim
-- URL: https://github.com/folke/lazy.nvim

-- For information about installed plugins see the README:
-- neovim-lua/README.md
-- https://github.com/brainfucksec/neovim-lua#readme

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Use a protected call so we don't error out on first use
local status_ok, lazy = pcall(require, 'lazy')
if not status_ok then
  return
end

-- Start setup
lazy.setup({
  spec = {
    -- Pretty stuff:
    -- panda color scheme
    {
      'markvincze/panda-vim',
    },
    {
      'rafi/awesome-vim-colorschemes',
    },
    -- everforest (current)
    {
      'sainnhe/everforest',
      lazy = false,    -- make sure we load this during startup if it is your main colorscheme
      priority = 1000, -- make sure to load this before all the other start plugins
    },
    {
      'navarasu/onedark.nvim',
    },
    -- transparent theme
    -- {
    --   'xiyaowong/transparent.nvim',
    --   lazy = false,
    --   priority = 1000,
    -- },
    -- Rose-pine - Soho vibes for Neovim
    {
      "rose-pine/neovim",
      name = "rose-pine",
      opts = {
        dark_variant = "moon",
      }
    },
    {
      "catppuccin/nvim",
      name = "catppuccin",
      priorty = 1000,
    },
    {
      "folke/tokyonight.nvim",
      lazy = false,
      priority = 1000,
      opts = {},
    },
    {
      "rebelot/kanagawa.nvim",
      priority = 1000,
      lazy = false,
    },
    -- Icons
    { 'kyazdani42/nvim-web-devicons',           lazy = true },
    -- Dashboard (start screen)
    {
      'goolord/alpha-nvim',
      dependencies = { 'kyazdani42/nvim-web-devicons' },
    },

    -- File navigation
    {
      'theprimeagen/harpoon',
      branch = "harpoon2",
      dependencies = { "nvim-lua/plenary.nvim" },
    },
    {
      'nvim-telescope/telescope.nvim',
      tag = '0.1.3',
      dependencies = {
        'nvim-lua/plenary.nvim',
        'Snikimonkd/telescope-git-conflicts.nvim',
      }
    },
    {
      'nvim-telescope/telescope-fzf-native.nvim',
      build =
      'cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release && cmake --install build --prefix build',
    },
    {
      'TC72/telescope-tele-tabby.nvim',
    },
    {
      'hrsh7th/cmp-path'
    },
    -- File explorer (tree). Replaces nvim-tree: code-preview.nvim decorates
    -- neo-tree (and only neo-tree) with pending-edit indicators during agent
    -- sessions, which is the whole reason for the swap.
    {
      'nvim-neo-tree/neo-tree.nvim',
      branch = 'v3.x',
      dependencies = {
        'nvim-lua/plenary.nvim',
        'nvim-tree/nvim-web-devicons',
        'MunifTanjim/nui.nvim',
      },
      lazy = false,
      opts = {
        close_if_last_window = true,
        enable_git_status = true,
        enable_diagnostics = true,
        sort_case_insensitive = false, -- was nvim-tree's "case_sensitive" sorter
        window = {
          position = 'left',
          width = 30,
        },
        filesystem = {
          -- oil.nvim owns netrw; neo-tree must not fight it for directory buffers.
          hijack_netrw_behavior = 'disabled',
          -- Keep the tree pinned to whatever buffer you're in, so it stays a
          -- useful ambient view while an agent works.
          follow_current_file = {
            enabled = true,
            leave_dirs_open = true,
          },
          filtered_items = {
            hide_dotfiles = false, -- matches the old `filters.dotfiles = false`
            hide_gitignored = false,
          },
          use_libuv_file_watcher = true, -- pick up agent writes without a manual refresh
        },
      },
    },
    {
      'jvgrootveld/telescope-zoxide'
    },
    {
      'stevearc/oil.nvim',
      opts = {},
      -- Optional dependencies
      dependencies = { "nvim-tree/nvim-web-devicons" },
    },

    -- Editor tools
    { 'mbbill/undotree' },
    { 'terrortylor/nvim-comment' },
    { 'nvim-treesitter/nvim-treesitter',        build = ':TSUpdate' },
    { 'nvim-treesitter/nvim-treesitter-context' },
    { 'hedyhli/outline.nvim' },
    -- Git labels
    {
      'lewis6991/gitsigns.nvim',
      lazy = true,
      dependencies = {
        'nvim-lua/plenary.nvim',
        'kyazdani42/nvim-web-devicons',
      },
      config = function()
        require('gitsigns').setup {}
      end
    },
    -- Statusline
    {
      'lcford2/feline.nvim',
      dependencies = {
        'kyazdani42/nvim-web-devicons',
        'lewis6991/gitsigns.nvim',
      },
    },
    -- terminal manager
    { 'Bhanukamax/tman.nvim' },
    -- doge documentation generator
    { 'kkoomen/vim-doge',                    build = ':call doge#install()' },
    -- indent blankline
    { 'lukas-reineke/indent-blankline.nvim', main = 'ibl',                  opts = {} },
    -- highlight todo notes etc
    { 'folke/todo-comments.nvim',            event = "VimEnter",            dependencies = { 'nvim-lua/plenary.nvim' }, opts = { signs = false } },
    -- keybinding help
    {
      'folke/which-key.nvim',
      event = "VeryLazy",
      init = function()
        vim.o.timeout = true
        vim.o.timeoutlen = 300
      end,
      opts = {
        win = {
          border = "single",
        },
        layout = {
          align = "center"
        },
      }
    },
    {
      'folke/snacks.nvim',
      opts = {
        input = {},
      },
    },

    -- Git Tools
    { 'tpope/vim-fugitive' },
    { 'sindrets/diffview.nvim' },
    -- git gutter
    { 'airblade/vim-gitgutter' },
    { 'f-person/git-blame.nvim' },
    -- neovim tmux integration
    { 'christoomey/vim-tmux-navigator' },

    -- LSP Zero Setup
    { 'VonHeikemen/lsp-zero.nvim',                branch = 'v3.x' },
    { 'williamboman/mason.nvim' },
    { 'williamboman/mason-lspconfig.nvim' },
    { 'WhoIsSethDaniel/mason-tool-installer.nvim' },
    { 'neovim/nvim-lspconfig' },
    { 'hrsh7th/cmp-nvim-lsp' },
    { 'hrsh7th/nvim-cmp' },
    { 'L3MON4D3/LuaSnip' },

    -- note taking
    {
      'renerocksai/telekasten.nvim',
      dependencies = { 'nvim-telescope/telescope.nvim' },
      event = "VeryLazy",
    },
    {
      'renerocksai/calendar-vim',
      event = "VeryLazy",
    },
    {
      "tadmccorkle/markdown.nvim",
      event = "VeryLazy",
      opts = {
        -- configuration here or empty for defaults
      },
    },

    -- MAKE NVIM CURSOR
    -- {
    --   "yetone/avante.nvim",
    --   event = "VeryLazy",
    --   version = false, -- Never set this value to "*"! Never!
    --   -- if you want to build from source then do `make BUILD_FROM_SOURCE=true`
    --   build = "make",
    --   -- build = "powershell -ExecutionPolicy Bypass -File Build.ps1 -BuildFromSource false" -- for windows
    --   dependencies = {
    --     "nvim-treesitter/nvim-treesitter",
    --     "stevearc/dressing.nvim",
    --     "nvim-lua/plenary.nvim",
    --     "MunifTanjim/nui.nvim",
    --     --- The below dependencies are optional,
    --     "echasnovski/mini.pick",         -- for file_selector provider mini.pick
    --     "nvim-telescope/telescope.nvim", -- for file_selector provider telescope
    --     "hrsh7th/nvim-cmp",              -- autocompletion for avante commands and mentions
    --     "ibhagwan/fzf-lua",              -- for file_selector provider fzf
    --     "nvim-tree/nvim-web-devicons",   -- or echasnovski/mini.icons
    --     -- "zbirenbaum/copilot.lua", -- for providers='copilot'
    --     {
    --       -- support for image pasting
    --       "HakonHarnes/img-clip.nvim",
    --       event = "VeryLazy",
    --       opts = {
    --         -- recommended settings
    --         default = {
    --           embed_image_as_base64 = false,
    --           prompt_for_file_name = false,
    --           drag_and_drop = {
    --             insert_mode = true,
    --           },
    --           -- required for Windows users
    --           use_absolute_path = true,
    --         },
    --       },
    --     },
    --     {
    --       -- Make sure to set this up properly if you have lazy=true
    --       'MeanderingProgrammer/render-markdown.nvim',
    --       opts = {
    --         file_types = { "markdown", "Avante" },
    --       },
    --       ft = { "markdown", "Avante" },
    --     },
    --   },
    -- },

    -- Claude Code integration
    -- Disabled in favour of Cannon07/code-preview.nvim (below), which reviews
    -- agent edits as native diffs. Flip `enabled` back to true to restore the
    -- tmux-split launcher and the ClaudeCode* commands.
    -- {
    --   'coder/claudecode.nvim',
    --   enabled = false,
    --   dependencies = { "folke/snacks.nvim" },
    --   config = true,
    --   opts = {
    --     auto_start = true,
    --     terminal = {
    --       provider = "external",
    --       provider_opts = {
    --         -- Launch Claude Code in a new tmux pane split to the right of nvim.
    --         -- The new pane inherits the IDE-integration env vars (CLAUDE_CODE_SSE_PORT,
    --         -- ENABLE_IDE_INTEGRATION, ...) via `tmux -e`, so Claude connects back to
    --         -- this Neovim instance (send selection, open files, diff review).
    --         external_terminal_cmd = function(cmd, env)
    --           if not vim.env.TMUX then
    --             vim.notify("ClaudeCode: not inside tmux; cannot open tmux split.", vim.log.levels.ERROR)
    --             return nil
    --           end
    --           -- `-h` = split left|right (vertical divider); new pane goes on the right
    --           -- and is focused by default. `-l 40%` sizes it; `-c` sets its working dir.
    --           local argv = { "tmux", "split-window", "-h", "-l", "40%", "-c", vim.fn.getcwd() }
    --           for k, v in pairs(env or {}) do
    --             vim.list_extend(argv, { "-e", string.format("%s=%s", k, v) })
    --           end
    --           argv[#argv + 1] = cmd -- single element -> tmux runs it as one shell-command
    --           return argv
    --         end,
    --       },
    --     },
    --   },
    -- },

    -- Review AI-agent edits as native Neovim diffs before they hit disk.
    -- Hooks are per-project: run :CodePreviewInstallClaudeCodeHooks once in a
    -- repo root (writes .claude/settings.local.json), then restart the CLI.
    -- {
    --   "Cannon07/code-preview.nvim",
    --   event = "VeryLazy",
    --   opts = {
    --     -- Debug logging -> stdpath("log")/code-preview.log
    --     debug = true,
    --     diff = {
    --       -- vsplit, not tab: the preview opens in the tab you're already on.
    --       -- With "tab" the diff lands in a background tab you never see while
    --       -- you're watching the agent in another tmux pane.
    --       layout = "vsplit", -- "tab" | "vsplit" | "inline"
    --     },
    --     neo_tree = {
    --       -- MUST match the neo-tree window.position below. code-preview
    --       -- defaults to "right"; mismatched, every reveal spawns a SECOND
    --       -- tree instead of reusing the sidebar, and the duplicate states
    --       -- collide on neo-tree's buffer names (E95).
    --       position = "left",
    --       -- Safe to leave on now that Bash is out of the hook matcher. The
    --       -- E95 crashes came from revealing garbage paths: code-preview's
    --       -- shell parser scanned python heredoc bodies for `>` and read `=>`
    --       -- arrow functions as redirects, injecting fake files into the tree.
    --       reveal = true,
    --       -- Left at the "cwd" default deliberately. reveal_root = "git" passes
    --       -- `dir` to neo-tree, forcing a filesystem_navigate on every reveal
    --       -- (the E95 crash path). Only worth revisiting if nvim's cwd is ever
    --       -- below the repo root.
    --       reveal_root = "cwd",
    --     },
    --   },
    --   config = function(_, opts)
    --     require("code-preview").setup(opts)
    --   end,
    -- },

    -- math in buffer
    {
      "lcford2/calc.nvim",
      build = ":lua require('build')",
    },

    -- math in buffer (pretty)
    {
      "jbyuki/nabla.nvim"
    },

    -- vim help
    {
      "antonk52/bad-practices.nvim",
    },
    -- {
    --   "m4xshen/hardtime.nvim",
    --   dependencies = { "MunifTanjim/nui.nvim", "nvim-lua/plenary.nvim" },
    --   opts = {}
    -- },
  },
})
