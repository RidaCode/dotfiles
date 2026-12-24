--[[

=====================================================================
==================== READ THIS BEFORE CONTINUING ====================
=====================================================================
========                                    .-----.          ========
========         .----------------------.   | === |          ========
========         |.-""""""""""""""""""-.|   |-----|          ========
========         ||                    ||   | === |          ========
========         ||   KICKSTART.NVIM   ||   |-----|          ========
========         ||                    ||   | === |          ========
========         ||                    ||   |-----|          ========
========         ||:Tutor              ||   |:::::|          ========
========         |'-..................-'|   |____o|          ========
========         `"")----------------(""`   ___________      ========
========        /::::::::::|  |::::::::::\  \ no mouse \     ========
========       /:::========|  |==hjkl==:::\  \ required \    ========
========      '""""""""""""'  '""""""""""""'  '""""""""""'   ========
========                                                     ========
=====================================================================
=====================================================================

What is Kickstart?

  Kickstart.nvim is *not* a distribution.

  Kickstart.nvim is a starting point for your own configuration.
    The goal is that you can read every line of code, top-to-bottom, understand
    what your configuration is doing, and modify it to suit your needs.

    Once you've done that, you can start exploring, configuring and tinkering to
    make Neovim your own! That might mean leaving Kickstart just the way it is for a while
    or immediately breaking it into modular pieces. It's up to you!

    If you don't know anything about Lua, I recommend taking some time to read through
    a guide. One possible example which will only take 10-15 minutes:
      - https://learnxinyminutes.com/docs/lua/

    After understanding a bit more about Lua, you can use `:help lua-guide` as a
    reference for how Neovim integrates Lua.
    - :help lua-guide
    - (or HTML version): https://neovim.io/doc/user/lua-guide.html

Kickstart Guide:

  TODO: The very first thing you should do is to run the command `:Tutor` in Neovim.

    If you don't know what this means, type the following:
      - <escape key>
      - :
      - Tutor
      - <enter key>

    (If you already know the Neovim basics, you can skip this step.)

  Once you've completed that, you can continue working through **AND READING** the rest
  of the kickstart init.lua.

  Next, run AND READ `:help`.
    This will open up a help window with some basic information
    about reading, navigating and searching the builtin help documentation.

    This should be the first place you go to look when you're stuck or confused
    with something. It's one of my favorite Neovim features.

    MOST IMPORTANTLY, we provide a keymap "<space>sh" to [s]earch the [h]elp documentation,
    which is very useful when you're not exactly sure of what you're looking for.

  I have left several `:help X` comments throughout the init.lua
    These are hints about where to find more information about the relevant settings,
    plugins or Neovim features used in Kickstart.

   NOTE: Look for lines like this

    Throughout the file. These are for you, the reader, to help you understand what is happening.
    Feel free to delete them once you know what you're doing, but they should serve as a guide
    for when you are first encountering a few different constructs in your Neovim config.

If you experience any errors while trying to install kickstart, run `:checkhealth` for more info.

I hope you enjoy your Neovim journey,
- TJ

P.S. You can delete this when you're done too. It's your config now! :)
--]]

-- ============================================================
-- SECTION 1: OPTIONS
-- Core Neovim settings, leaders, options
-- ============================================================
do
  -- Enable faster startup by caching compiled Lua modules
  vim.loader.enable()

  -- Set <space> as the leader key
  -- See `:help mapleader`
  --  NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
  vim.g.mapleader = ' '
  vim.g.maplocalleader = ' '

  -- Set to true if you have a Nerd Font installed and selected in the terminal
  vim.g.have_nerd_font = true

  -- [[ Setting options ]]
  --  See `:help vim.o`
  -- NOTE: You can change these options as you wish!
  --  For more options, you can see `:help option-list`

  -- Make line numbers default
  vim.o.number = true
  -- You can also add relative line numbers, to help with jumping.
  --  Experiment for yourself to see if you like it!
  vim.o.relativenumber = true

  -- Show absolute:relative line numbers side by side
  vim.o.statuscolumn = '%s%=%{v:virtnum == 0 ? printf("%4d:%-2d ", v:lnum, v:relnum) : ""}'

  -- cursor freely moving around the screen
  vim.opt.virtualedit = 'all'

  -- Enable mouse mode, can be useful for resizing splits for example!
  vim.o.mouse = 'a'

  -- Don't show the mode, since it's already in the status line
  vim.o.showmode = false

  -- Sync clipboard between OS and Neovim.
  --  Schedule the setting after `UiEnter` because it can increase startup-time.
  --  Remove this option if you want your OS clipboard to remain independent.
  --  See `:help 'clipboard'`
  vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)

  -- Enable break indent
  vim.o.breakindent = true

  -- Enable undo/redo changes even after closing and reopening a file
  vim.o.undofile = true

  -- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
  vim.o.ignorecase = true
  vim.o.smartcase = true

  -- Keep signcolumn on by default
  vim.o.signcolumn = 'yes'

  -- Decrease update time
  vim.o.updatetime = 250

  -- Decrease mapped sequence wait time
  vim.o.timeoutlen = 300

  -- Configure how new splits should be opened
  vim.o.splitright = true
  vim.o.splitbelow = true

  -- Project settings, filetype settings, and guess-indent can override these.
  vim.o.tabstop = 8
  vim.o.shiftwidth = 2
  vim.o.softtabstop = -1
  vim.o.expandtab = true

  -- Sets how neovim will display certain whitespace characters in the editor.
  --  See `:help 'list'`
  --  and `:help 'listchars'`
  --
  --  Notice listchars is set using `vim.opt` instead of `vim.o`.
  --  It is very similar to `vim.o` but offers an interface for conveniently interacting with tables.
  --   See `:help lua-options`
  --   and `:help lua-guide-options`
  vim.o.list = true
  vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

  -- Preview substitutions live, as you type!
  vim.o.inccommand = 'split'

  -- Show which line your cursor is on
  vim.o.cursorline = true

  -- Minimal number of screen lines to keep above and below the cursor.
  vim.o.scrolloff = 10

  -- if performing an operation that would fail due to unsaved changes in the buffer (like `:q`),
  -- instead raise a dialog asking if you wish to save the current file(s)
  -- See `:help 'confirm'`
  vim.o.confirm = true
end

-- ============================================================
-- SECTION 2: KEYMAPS & AUTOCMDS
-- basic keymaps, basic autocmds
-- ============================================================
do
  -- [[ Basic Keymaps ]]
  --  See `:help vim.keymap.set()`

  -- Respect automatic indentation when inserting on blank lines.
  for _, key in ipairs { 'I', 'A' } do
    vim.keymap.set('n', key, function()
      if vim.api.nvim_get_current_line():match '^%s*$' then return '0i<C-f>' end

      return key
    end, { expr = true, desc = 'Insert with blank-line indentation' })
  end

  -- Escape clears multicursors, search highlights, and floating windows.
  -- Terminal windows must be closed by their running applications.
  vim.keymap.set('n', '<Esc>', function()
    vim.cmd 'nohlsearch'

    vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace 'nvim.multicursor', 0, -1)

    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
      local config = vim.api.nvim_win_get_config(win)
      local buf = vim.api.nvim_win_get_buf(win)

      if config.relative ~= '' and vim.bo[buf].buftype ~= 'terminal' then vim.api.nvim_win_close(win, true) end
    end
  end, { desc = 'Clear multicursors, highlights and floating windows' })

  -- On-demand LSP philosophy
  -- Inspired by advice from ZedAShaw: https://www.twitch.tv/zedashaw
  --
  -- Keep the editor distraction-free while learning and writing code.
  -- Diagnostics and LSP assistance remain available, but only appear
  -- when explicitly requested, encouraging independent problem-solving.
  vim.diagnostic.config {
    update_in_insert = false,
    severity_sort = true,
    signs = false,
    underline = false,
    virtual_text = false,
    virtual_lines = false,
    float = { border = 'rounded', source = 'if_many', max_width = 90 },
    jump = { severity = vim.diagnostic.severity.ERROR },
  }

  -- Show diagnostics for the entire cursor line only when requested.
  vim.keymap.set('n', '<leader>e', function() vim.diagnostic.open_float { scope = 'line', focus = false } end, { desc = 'Show line diagnostics' })

  -- Use conventional 4-space indentation for these languages.
  vim.api.nvim_create_autocmd('FileType', {
    pattern = { 'python', 'cs', 'c', 'cpp' },
    callback = function()
      vim.bo.tabstop = 4
      vim.bo.shiftwidth = 4
      vim.bo.softtabstop = -1
      vim.bo.expandtab = true
    end,
  })

  vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

  -- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
  -- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
  -- is not what someone will guess without a bit more experience.
  --
  -- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
  -- or just use <C-\><C-n> to exit terminal mode

  -- Exit terminal mode without interfering with LazyGit.
  vim.keymap.set('t', '<Esc><Esc>', function()
    if vim.bo.filetype == 'lazygit' then return '<Esc><Esc>' end

    return '<C-\\><C-n>'
  end, { expr = true, desc = 'Exit terminal mode' })

  -- Compile and run C++ files in an ignored .build directory
  local function compile_and_run_cpp(use_raylib)
    vim.cmd 'write'

    local dir = vim.fn.shellescape(vim.fn.expand '%:p:h')
    local output = vim.fn.shellescape('./.build/' .. vim.fn.expand '%:t:r')

    local cmd = {
      'cd ' .. dir,
      '&& mkdir -p .build',
      '&& g++',
      '-std=c++23',
      '-g3',
      '-O0',
      '-fsanitize=address,undefined',
      '-fno-sanitize-address-use-after-scope',
      '-fno-omit-frame-pointer',
      '-fno-sanitize-recover=all',
      '-fdiagnostics-color=always',
      '-Wall',
      '-Werror',
      '-Wextra',
      '-Wpedantic',
      '-Wconversion',
      '-Wdouble-promotion',
      '-Wsign-conversion',
      '-Wnarrowing',
      '-Wshadow',
      '-Wold-style-cast',
      '-Wnull-dereference',
      '-Woverloaded-virtual',
      '-Wno-psabi',
      '*.cpp',
      '-o',
      output,
    }

    if use_raylib then table.insert(cmd, '-lraylib') end

    table.insert(cmd, '&& ' .. output)

    vim.cmd 'belowright 12split'
    vim.cmd('terminal ' .. table.concat(cmd, ' '))

    -- Highlight linker errors and runtime diagnostics.
    vim.cmd [[
      highlight default link CppRunError DiagnosticError
      highlight default link CppRunWarning DiagnosticWarn

      syntax match CppRunError /undefined reference to.*/
      syntax match CppRunError /multiple definition of.*/
      syntax match CppRunError /collect2: error:/
      syntax match CppRunError /Assertion .*/
      syntax match CppRunError /terminate called.*/
      syntax match CppRunError /Segmentation fault/
      syntax match CppRunError /runtime error:/
      syntax match CppRunWarning /^\s*what():/
    ]]

    -- Customize the terminal exit message.
    vim.api.nvim_create_autocmd('TermClose', {
      buffer = vim.api.nvim_get_current_buf(),
      once = true,
      callback = function(ev)
        local code = vim.v.event.status
        if code < 0 then return end

        local messages = {
          [0] = 'Process completed successfully',
          [130] = 'Interrupted (SIGINT)',
          [132] = 'Illegal instruction (SIGILL)',
          [134] = 'Process aborted (SIGABRT)',
          [136] = 'Arithmetic exception (SIGFPE)',
          [137] = 'Process killed (SIGKILL)',
          [139] = 'Segmentation fault (SIGSEGV)',
          [143] = 'Process terminated (SIGTERM)',
        }

        local message = messages[code] or 'Process failed'
        local hl = code == 0 and 'DiagnosticOk' or 'DiagnosticError'

        vim.schedule(function()
          if not vim.api.nvim_buf_is_valid(ev.buf) then return end

          -- Jump to the beginning of failed terminal output.
          if code ~= 0 and vim.api.nvim_get_current_buf() == ev.buf then
            local keys = vim.keycode '<C-\\><C-n>ggzt'
            vim.api.nvim_feedkeys(keys, 'in', false)
          end

          local ns = vim.api.nvim_get_namespaces()['nvim.terminal.exitmsg']
          if not ns then return end

          local marks = vim.api.nvim_buf_get_extmarks(ev.buf, ns, 0, -1, {})

          for _, mark in ipairs(marks) do
            vim.api.nvim_buf_set_extmark(ev.buf, ns, mark[2], mark[3], {
              id = mark[1],
              virt_text = {
                { ('[%s - exit %d]'):format(message, code), hl },
              },
              virt_text_pos = 'overlay',
            })
          end
        end)
      end,
    })

    vim.wo.winbar = ''
    vim.cmd 'startinsert'
  end

  -- Regular C++
  vim.keymap.set('n', '<leader>r', function() compile_and_run_cpp(false) end, { desc = '[R]un all C++ files' })

  -- C++ with raylib
  vim.keymap.set('n', '<leader>R', function() compile_and_run_cpp(true) end, { desc = '[R]un all C++ files with raylib' })

  -- Remove all comments in C++ files
  vim.api.nvim_create_user_command('Dca', function()
    if vim.bo.filetype ~= 'cpp' then
      vim.notify('This command only supports C++ file', vim.log.level.WARN)
      return
    end

    vim.cmd [[%s@//.*$@@ge]]
    vim.cmd [[%s@/\*\_.\{-}\*/@@ge]]
  end, { desc = 'Remove all C++ comments' })

  -- TIP: Disable arrow keys in normal mode
  -- vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
  -- vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
  -- vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
  -- vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')

  -- Navigate wrapped lines visually unless a count is provided.
  vim.keymap.set({ 'n', 'x' }, 'j', "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true, desc = 'Move down' })
  vim.keymap.set({ 'n', 'x' }, 'k', "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true, desc = 'Move up' })

  -- Keybinds to make split navigation easier.
  --  Use CTRL+<hjkl> to switch between windows
  --
  --  See `:help wincmd` for a list of all window commands
  vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
  vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
  vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
  vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

  -- NOTE: Some terminals have colliding keymaps or are not able to send distinct keycodes
  -- vim.keymap.set("n", "<C-S-h>", "<C-w>H", { desc = "Move window to the left" })
  -- vim.keymap.set("n", "<C-S-l>", "<C-w>L", { desc = "Move window to the right" })
  -- vim.keymap.set("n", "<C-S-j>", "<C-w>J", { desc = "Move window to the lower" })
  -- vim.keymap.set("n", "<C-S-k>", "<C-w>K", { desc = "Move window to the upper" })

  -- Move current line up/down
  vim.keymap.set('n', '<M-k>', '<cmd>m -2<cr>==', { desc = 'Move line up' })
  vim.keymap.set('n', '<M-j>', '<cmd>m +1<cr>==', { desc = 'Move line down' })

  -- Move selected lines up/down
  vim.keymap.set('x', '<M-k>', ":m '<-2<cr>gv=gv", { desc = 'Move selected lines up' })
  vim.keymap.set('x', '<M-j>', ":m '>+1<cr>gv=gv", { desc = 'Move selected lines down' })

  -- [[ Basic Autocommands ]]
  --  See `:help lua-guide-autocommands`

  -- Highlight when yanking (copying) text
  --  Try it with `yap` in normal mode
  --  See `:help vim.hl.hl_op()`
  vim.api.nvim_create_autocmd('TextYankPost', {
    desc = 'Highlight when yanking (copying) text',
    group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
    callback = function() vim.hl.hl_op() end,
  })
end

-- Show absolute and relative line numbers in help buffers.
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'help',
  callback = function()
    vim.opt_local.number = true
    vim.opt_local.relativenumber = true
  end,
})

-- current working directory to the directory of the active file for the current window only
vim.keymap.set('n', '<leader>cd', '<cmd>cd %:p:h<cr>', { desc = 'Change directory to current file' })

-- ============================================================
-- SECTION 3: PLUGIN MANAGER INTRO
-- vim.pack intro, build hooks
-- ============================================================
do
  -- [[ Intro to `vim.pack` ]]
  -- `vim.pack` is a new plugin manager built into Neovim,
  --  which provides a Lua interface for installing and managing plugins.
  --
  --  See `:help vim.pack`, `:help vim.pack-examples` or the
  --  excellent blog post from the creator of vim.pack and mini.nvim:
  --  https://echasnovski.com/blog/2026-03-13-a-guide-to-vim-pack
  --
  --  To inspect plugin state and pending updates, run
  --    :lua vim.pack.update(nil, { offline = true })
  --
  --  To update plugins, run
  --    :lua vim.pack.update()
  --
  --
  --  Throughout the rest of the config there will be examples
  --  of how to install and configure plugins using `vim.pack`.
  --
  --  In this section we set up some autocommands to run build
  --  steps for certain plugins after they are installed or updated.

  local function run_build(name, cmd, cwd)
    local result = vim.system(cmd, { cwd = cwd }):wait()
    if result.code ~= 0 then
      local stderr = result.stderr or ''
      local stdout = result.stdout or ''
      local output = stderr ~= '' and stderr or stdout
      if output == '' then output = 'No output from build command.' end
      vim.notify(('Build failed for %s:\n%s'):format(name, output), vim.log.levels.ERROR)
    end
  end

  -- This autocommand runs after a plugin is installed or updated and
  --  runs the appropriate build command for that plugin if necessary.
  --
  -- See `:help vim.pack-events`
  vim.api.nvim_create_autocmd('PackChanged', {
    callback = function(ev)
      local name = ev.data.spec.name
      local kind = ev.data.kind
      if kind ~= 'install' and kind ~= 'update' then return end

      if name == 'telescope-fzf-native.nvim' and vim.fn.executable 'make' == 1 then
        run_build(name, { 'make' }, ev.data.path)
        return
      end

      if name == 'LuaSnip' then
        if vim.fn.has 'win32' ~= 1 and vim.fn.executable 'make' == 1 then run_build(name, { 'make', 'install_jsregexp' }, ev.data.path) end
        return
      end

      if name == 'nvim-treesitter' then
        if not ev.data.active then vim.cmd.packadd 'nvim-treesitter' end
        vim.cmd 'TSUpdate'
        return
      end
    end,
  })
end

---Because most plugins are hosted on GitHub, you can use the helper
---function to have less repetition in the following sections.
---@param repo string
---@return string
local function gh(repo) return 'https://github.com/' .. repo end

-- ============================================================
-- SECTION 4: UI / CORE UX PLUGINS
-- guess-indent, gitsigns, which-key, colorscheme, todo-comments, mini modules
-- ============================================================
do
  -- [[ Installing and Configuring Plugins ]]
  --
  -- To install a plugin simply call `vim.pack.add` with its git url.
  -- This will download the default branch of the plugin, which will usually be `main` or `master`
  -- You can also have more advanced specs, which we will talk about later.
  --
  -- For most plugins its not enough to install them, you also need to call their `.setup()` to start them.
  --
  -- For example, lets say we want to install `guess-indent.nvim` - a plugin for
  -- automatically detecting and setting the indentation.
  --
  -- We first install it from https://github.com/NMAC427/guess-indent.nvim
  -- and then call its `setup()` function to start it with default settings.
  vim.pack.add { gh 'NMAC427/guess-indent.nvim' }
  require('guess-indent').setup {
    override_editorconfig = false,
  }

  -- Floating LazyGit integration.
  vim.pack.add { gh 'kdheepak/lazygit.nvim' }

  vim.g.lazygit_floating_window_scaling_factor = 0.85
  vim.g.lazygit_floating_window_winblend = 0

  vim.keymap.set('n', '<leader>gg', '<cmd>LazyGitCurrentFile<CR>', { desc = 'Open LazyGit' })

  -- Here is a more advanced configuration example that passes options to `gitsigns.nvim`
  --
  -- See `:help gitsigns` to understand what each configuration key does.
  -- Adds git related signs to the gutter, as well as utilities for managing changes
  vim.pack.add { gh 'lewis6991/gitsigns.nvim' }
  local gitsigns = require 'gitsigns'
  gitsigns.setup {
    signs = {
      add = { text = '+' }, ---@diagnostic disable-line: missing-fields
      change = { text = '~' }, ---@diagnostic disable-line: missing-fields
      delete = { text = '_' }, ---@diagnostic disable-line: missing-fields
      topdelete = { text = '‾' }, ---@diagnostic disable-line: missing-fields
      changedelete = { text = '~' }, ---@diagnostic disable-line: missing-fields
    },
    -- gitsigns.nvim's recommended keymaps:
    on_attach = function(bufnr)
      -- Navigation
      vim.keymap.set('n', ']c', function()
        if vim.wo.diff then
          vim.cmd.normal { ']c', bang = true }
        else
          gitsigns.nav_hunk 'next'
        end
      end, { desc = 'Jump to next git [c]hange', buf = bufnr })

      vim.keymap.set('n', '[c', function()
        if vim.wo.diff then
          vim.cmd.normal { '[c', bang = true }
        else
          gitsigns.nav_hunk 'prev'
        end
      end, { desc = 'Jump to previous git [c]hange', buf = bufnr })

      -- Visual mode actions
      vim.keymap.set('v', '<leader>hs', function() gitsigns.stage_hunk { vim.fn.line '.', vim.fn.line 'v' } end, { desc = 'git [s]tage hunk', buf = bufnr })
      vim.keymap.set('v', '<leader>hr', function() gitsigns.reset_hunk { vim.fn.line '.', vim.fn.line 'v' } end, { desc = 'git [r]eset hunk', buf = bufnr })
      -- Normal mode actions
      vim.keymap.set('n', '<leader>hs', gitsigns.stage_hunk, { desc = 'git [s]tage hunk', buf = bufnr })
      vim.keymap.set('n', '<leader>hr', gitsigns.reset_hunk, { desc = 'git [r]eset hunk', buf = bufnr })
      vim.keymap.set('n', '<leader>hS', gitsigns.stage_buffer, { desc = 'git [S]tage buffer', buf = bufnr })
      vim.keymap.set('n', '<leader>hR', gitsigns.reset_buffer, { desc = 'git [R]eset buffer', buf = bufnr })
      vim.keymap.set('n', '<leader>hp', gitsigns.preview_hunk, { desc = 'git [p]review hunk', buf = bufnr })
      vim.keymap.set('n', '<leader>hi', gitsigns.preview_hunk_inline, { desc = 'git preview hunk [i]nline', buf = bufnr })
      vim.keymap.set('n', '<leader>hb', function() gitsigns.blame_line { full = true } end, { desc = 'git [b]lame line', buf = bufnr })
      vim.keymap.set('n', '<leader>hd', gitsigns.diffthis, { desc = 'git [d]iff against index', buf = bufnr })
      vim.keymap.set('n', '<leader>hD', function() gitsigns.diffthis '~' end, { desc = 'git [D]iff against last commit', buf = bufnr })
      vim.keymap.set('n', '<leader>hQ', function() gitsigns.setqflist 'all' end, { desc = 'git hunk [Q]uickfix list (all files in repo)', buf = bufnr })
      vim.keymap.set('n', '<leader>hq', gitsigns.setqflist, { desc = 'git hunk [q]uickfix list (all changes in this file)', buf = bufnr })
      -- Toggles
      vim.keymap.set('n', '<leader>tb', gitsigns.toggle_current_line_blame, { desc = '[T]oggle git show [b]lame line', buf = bufnr })
      vim.keymap.set('n', '<leader>tw', gitsigns.toggle_word_diff, { desc = '[T]oggle git intra-line [w]ord diff', buf = bufnr })
      -- Text object
      vim.keymap.set({ 'o', 'x' }, 'ih', gitsigns.select_hunk, { desc = 'text object [i]nside [h]unk', buf = bufnr })
    end,
  }

  -- Useful plugin to show you pending keybinds.
  vim.pack.add { gh 'folke/which-key.nvim' }
  require('which-key').setup {
    -- Delay between pressing a key and opening which-key (milliseconds)
    delay = 1000,

    -- Don't automatically show WhichKey when entering Visual mode.
    defer = function(ctx) return vim.tbl_contains({ 'v', 'V', '<C-V>' }, ctx.mode) end,
    icons = { mappings = vim.g.have_nerd_font },
    -- Document existing key chains
    spec = {
      { '<leader>s', group = '[S]earch', mode = { 'n', 'v' } },
      { '<leader>t', group = '[T]oggle' },
      { '<leader>h', group = 'Git [H]unk', mode = { 'n', 'v' } }, -- Enable gitsigns recommended keymaps first
      { '<leader>d', group = '[D]ebug' },
      { 'gr', group = 'LSP Actions', mode = { 'n' } },
    },
    win = {
      no_overlap = false,
    },
  }

  -- Show current file / class / function as breadcrumbs in the winbar.
  vim.pack.add { gh 'Bekaboo/dropbar.nvim' }

  require('dropbar').setup {
    bar = {
      -- Show filename only, without parent directories.
      sources = function(buf, _)
        local sources = require 'dropbar.sources'
        local utils = require 'dropbar.utils'

        local filename = {
          get_symbols = function(b, w, cursor)
            local symbols = sources.path.get_symbols(b, w, cursor)
            local last = symbols[#symbols]
            return last and { last } or {}
          end,
        }

        if vim.bo[buf].filetype == 'markdown' then return { filename, sources.markdown } end

        return {
          filename,
          utils.source.fallback {
            sources.lsp,
            sources.treesitter,
          },
        }
      end,

      enable = function(buf, win, _)
        buf = vim._resolve_bufnr(buf)

        if not vim.api.nvim_buf_is_valid(buf) or not vim.api.nvim_win_is_valid(win) then return false end

        -- Don't show Dropbar in terminal windows
        if vim.bo[buf].buftype == 'terminal' then return false end

        if vim.fn.win_gettype(win) ~= '' or vim.wo[win].winbar ~= '' or vim.bo[buf].ft == 'help' then return false end

        local stat = vim.uv.fs_stat(vim.api.nvim_buf_get_name(buf))
        if stat and stat.size > 1024 * 1024 then return false end

        return vim.bo[buf].ft == 'markdown'
          or pcall(vim.treesitter.get_parser, buf)
          or not vim.tbl_isempty(vim.lsp.get_clients {
            bufnr = buf,
            method = 'textDocument/documentSymbol',
          })
      end,
    },
  }

  -- [[ Colorscheme ]]
  -- You can easily change to a different colorscheme.
  -- Change the name of the colorscheme plugin below, and then
  -- change the command under that to load whatever the name of that colorscheme is.
  --
  -- If you want to see what colorschemes are already installed, you can use `:Telescope colorscheme`.
  vim.pack.add { gh 'folke/tokyonight.nvim' }
  ---@diagnostic disable-next-line: missing-fields
  require('tokyonight').setup {
    styles = {
      comments = { italic = false }, -- Disable italics in comments
    },
  }

  -- Load the colorscheme here.
  -- Like many other themes, this one has different styles, and you could load
  -- any other, such as 'tokyonight-storm', 'tokyonight-moon', or 'tokyonight-day'.
  vim.cmd.colorscheme 'tokyonight-night'

  -- Highlight todo, notes, etc in comments
  vim.pack.add { gh 'folke/todo-comments.nvim' }
  require('todo-comments').setup { signs = false }

  -- Line and block commenting
  vim.pack.add { gh 'numToStr/Comment.nvim' }
  require('Comment').setup()

  -- [[ mini.nvim ]]
  --  A collection of various small independent plugins/modules
  vim.pack.add { gh 'nvim-mini/mini.nvim' }

  -- If a nerd font is available, load the icons module for pretty icons in various plugins.
  if vim.g.have_nerd_font then
    require('mini.icons').setup()
    -- Used for backwards compatibility with plugins that require `nvim-web-devicons` (e.g. telescope.nvim)
    MiniIcons.mock_nvim_web_devicons()
  end

  -- Better Around/Inside textobjects
  --
  -- Examples:
  --  - va)  - [V]isually select [A]round [)]paren
  --  - yinq - [Y]ank [I]nside [N]ext [Q]uote
  --  - ci'  - [C]hange [I]nside [']quote
  require('mini.ai').setup {
    -- NOTE: Avoid conflicts with the built-in incremental selection mappings on Neovim>=0.12 (see `:help treesitter-incremental-selection`)
    mappings = {
      around_next = 'aa',
      inside_next = 'in',
    },
    n_lines = 500,
  }

  -- Add/delete/replace surroundings (brackets, quotes, etc.)
  --
  -- - saiw) - [S]urround [A]dd [I]nner [W]ord [)]Paren
  -- - sd'   - [S]urround [D]elete [']quotes
  -- - sr)'  - [S]urround [R]eplace [)] [']
  require('mini.surround').setup {
    custom_surroundings = {
      ['('] = { output = { left = '(', right = ')' } },
      ['['] = { output = { left = '[', right = ']' } },
      ['{'] = { output = { left = '{', right = '}' } },
      ['<'] = { output = { left = '<', right = '>' } },
    },
  }

  -- Add better jumping capabilities with f, it repeats
  require('mini.jump').setup()

  -- Show persistent indentation guides; current indentation region is highlighted separately.
  vim.pack.add { gh 'lukas-reineke/indent-blankline.nvim' }

  require('ibl').setup {
    indent = {
      char = '│',
    },

    scope = {
      enabled = false,
    },
  }

  -- Highlight the current indentation region.
  local indentscope = require 'mini.indentscope'

  indentscope.setup {
    symbol = '┃',

    draw = {
      animation = indentscope.gen_animation.none(),
    },
  }

  -- Minimal statusline.
  local statusline = require 'mini.statusline'

  statusline.setup {
    use_icons = vim.g.have_nerd_font,

    content = {
      active = function()
        local mode, mode_hl = statusline.section_mode {}
        local filename = statusline.section_filename {}
        local filetype = vim.bo.filetype ~= '' and vim.bo.filetype or 'text'

        return statusline.combine_groups {
          { hl = mode_hl, strings = { mode } },

          '%<',

          {
            hl = 'MiniStatuslineFilename',
            strings = { filename },
          },

          '%=',

          {
            hl = 'MiniStatuslineFileinfo',
            strings = { filetype },
          },

          {
            hl = mode_hl,
            strings = { '%2l:%-2v' },
          },
        }
      end,
    },
  }
  -- ... and there is more!
  --  Check out: https://github.com/nvim-mini/mini.nvim
end

-- ============================================================
-- SECTION 5: SEARCH & NAVIGATION
-- Telescope setup, keymaps, LSP picker mappings
-- ============================================================
do
  -- [[ Oil - filesystem navigation ]]
  vim.pack.add { gh 'stevearc/oil.nvim' }

  require('oil').setup {
    view_options = {
      -- Show files and directories that start with "."
      show_hidden = true,
      -- Optional: You can hide specific files like ".." or ".git"
      -- so they don't clutter your view while keeping other dotfiles visible.
      is_always_hidden = function(name, bufnr) return name == '..' or name == '.git' end,
    },
  }

  -- Open the parent directory of the current file.
  vim.keymap.set('n', '-', '<cmd>Oil<cr>', {
    desc = 'Open parent directory',
  })

  -- [[ Fuzzy Finder (files, lsp, etc) ]]
  --
  -- Telescope is a fuzzy finder that comes with a lot of different things that
  -- it can fuzzy find! It's more than just a "file finder", it can search
  -- many different aspects of Neovim, your workspace, LSP, and more!
  --
  -- There are lots of other alternative pickers (like snacks.picker, or fzf-lua)
  -- so feel free to experiment and see what you like!
  --
  -- The easiest way to use Telescope, is to start by doing something like:
  --  :Telescope help_tags
  --
  -- After running this command, a window will open up and you're able to
  -- type in the prompt window. You'll see a list of `help_tags` options and
  -- a corresponding preview of the help.
  --
  -- Two important keymaps to use while in Telescope are:
  --  - Insert mode: <c-/>
  --  - Normal mode: ?
  --
  -- This opens a window that shows you all of the keymaps for the current
  -- Telescope picker. This is really useful to discover what Telescope can
  -- do as well as how to actually do it!

  ---@type (string|vim.pack.Spec)[]
  local telescope_plugins = {
    gh 'nvim-lua/plenary.nvim',
    gh 'nvim-telescope/telescope.nvim',
    gh 'nvim-telescope/telescope-ui-select.nvim',
  }
  if vim.fn.executable 'make' == 1 then table.insert(telescope_plugins, gh 'nvim-telescope/telescope-fzf-native.nvim') end

  -- NOTE: You can install multiple plugins at once
  vim.pack.add(telescope_plugins)

  -- See `:help telescope` and `:help telescope.setup()`
  require('telescope').setup {
    -- You can put your default mappings / updates / etc. in here
    --  All the info you're looking for is in `:help telescope.setup()`
    --
    -- defaults = {
    --   mappings = {
    --     i = { ['<c-enter>'] = 'to_fuzzy_refine' },
    --   },
    -- },
    -- pickers = {}
    extensions = {
      ['ui-select'] = { require('telescope.themes').get_dropdown() },
    },
  }

  -- Enable Telescope extensions if they are installed
  pcall(require('telescope').load_extension, 'fzf')
  pcall(require('telescope').load_extension, 'ui-select')

  -- See `:help telescope.builtin`
  local builtin = require 'telescope.builtin'
  vim.keymap.set('n', '<leader>sh', builtin.help_tags, { desc = '[S]earch [H]elp' })
  vim.keymap.set('n', '<leader>sk', builtin.keymaps, { desc = '[S]earch [K]eymaps' })
  vim.keymap.set('n', '<leader>sf', builtin.find_files, { desc = '[S]earch [F]iles' })
  vim.keymap.set('n', '<leader>ss', builtin.builtin, { desc = '[S]earch [S]elect Telescope' })
  vim.keymap.set({ 'n', 'v' }, '<leader>sw', builtin.grep_string, { desc = '[S]earch current [W]ord' })

  -- Search from the Git repository root.
  vim.keymap.set(
    'n',
    '<leader>sg',
    function()
      builtin.live_grep {
        cwd = vim.fs.root(0, '.git') or vim.fn.getcwd(),
      }
    end,
    { desc = '[S]earch by [G]rep (Git root)' }
  )

  -- Search from the current working directory.
  vim.keymap.set('n', '<leader>sG', builtin.live_grep, { desc = '[S]earch by [G]rep (CWD)' })

  vim.keymap.set('n', '<leader>sd', builtin.diagnostics, { desc = '[S]earch [D]iagnostics' })
  vim.keymap.set('n', '<leader>sr', builtin.resume, { desc = '[S]earch [R]esume' })
  vim.keymap.set('n', '<leader>s.', builtin.oldfiles, { desc = '[S]earch Recent Files ("." for repeat)' })
  vim.keymap.set('n', '<leader>sc', builtin.commands, { desc = '[S]earch [C]ommands' })
  vim.keymap.set('n', '<leader><leader>', builtin.buffers, { desc = '[ ] Find existing buffers' })

  -- Grep Search dotfiles
  vim.keymap.set('n', '<leader>sD', function()
    builtin.live_grep {
      cwd = vim.fn.expand '~/dotfiles',
      additional_args = function()
        return {
          '--hidden',
          '--follow',
          '--glob',
          '!.git/*',
        }
      end,
    }
  end, { desc = '[S]earch [D]otfiles' })

  -- Add Telescope-based LSP pickers when an LSP attaches to a buffer.
  -- If you later switch picker plugins, this is where to update these mappings.
  vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('telescope-lsp-attach', { clear = true }),
    callback = function(event)
      local buf = event.buf

      -- Find references for the word under your cursor.
      vim.keymap.set('n', 'grr', builtin.lsp_references, { buffer = buf, desc = '[G]oto [R]eferences' })

      -- Jump to the implementation of the word under your cursor.
      -- Useful when your language has ways of declaring types without an actual implementation.
      vim.keymap.set('n', 'gri', builtin.lsp_implementations, { buffer = buf, desc = '[G]oto [I]mplementation' })

      -- Jump to the definition of the word under your cursor.
      -- This is where a variable was first declared, or where a function is defined, etc.
      -- To jump back, press <C-t>.
      vim.keymap.set('n', 'grd', builtin.lsp_definitions, { buffer = buf, desc = '[G]oto [D]efinition' })

      -- Fuzzy find all the symbols in your current document.
      -- Symbols are things like variables, functions, types, etc.
      vim.keymap.set('n', 'gO', builtin.lsp_document_symbols, { buffer = buf, desc = 'Open Document Symbols' })

      -- Fuzzy find all the symbols in your current workspace.
      -- Similar to document symbols, except searches over your entire project.
      vim.keymap.set('n', 'gW', builtin.lsp_dynamic_workspace_symbols, { buffer = buf, desc = 'Open Workspace Symbols' })

      -- Jump to the type of the word under your cursor.
      -- Useful when you're not sure what type a variable is and you want to see
      -- the definition of its *type*, not where it was *defined*.
      vim.keymap.set('n', 'grt', builtin.lsp_type_definitions, { buffer = buf, desc = '[G]oto [T]ype Definition' })
    end,
  })

  -- Override default behavior and theme when searching
  vim.keymap.set('n', '<leader>/', function()
    -- You can pass additional configuration to Telescope to change the theme, layout, etc.
    builtin.current_buffer_fuzzy_find(require('telescope.themes').get_dropdown {
      winblend = 10,
      previewer = false,
    })
  end, { desc = '[/] Fuzzily search in current buffer' })

  -- It's also possible to pass additional configuration options.
  --  See `:help telescope.builtin.live_grep()` for information about particular keys
  vim.keymap.set(
    'n',
    '<leader>s/',
    function()
      builtin.live_grep {
        grep_open_files = true,
        prompt_title = 'Live Grep in Open Files',
      }
    end,
    { desc = '[S]earch [/] in Open Files' }
  )

  -- Shortcut for searching your Neovim configuration files
  vim.keymap.set('n', '<leader>sn', function() builtin.find_files { cwd = vim.fn.stdpath 'config', follow = true } end, { desc = '[S]earch [N]eovim files' })
end

-- Better search result visibility.
vim.pack.add {
  gh 'kevinhwang91/nvim-hlslens',
}

require('hlslens').setup {
  calm_down = true,
}

local hlslens = require 'hlslens'

vim.keymap.set('n', 'n', function()
  local ok = pcall(function() vim.cmd('normal! ' .. vim.v.count1 .. 'n') end)

  if ok then hlslens.start() end
end)

vim.keymap.set('n', 'N', function()
  local ok = pcall(function() vim.cmd('normal! ' .. vim.v.count1 .. 'N') end)

  if ok then hlslens.start() end
end)

vim.keymap.set('n', '*', function()
  vim.cmd 'normal! *'
  hlslens.start()
end)

vim.keymap.set('n', '#', function()
  vim.cmd 'normal! #'
  hlslens.start()
end)

vim.keymap.set('n', 'g*', function()
  vim.cmd 'normal! g*'
  hlslens.start()
end)

vim.keymap.set('n', 'g#', function()
  vim.cmd 'normal! g#'
  hlslens.start()
end)

-- ============================================================
-- SECTION 6: LSP
-- LSP keymaps, server configuration, Mason tools installations
-- ============================================================

-- Lua development support for Neovim plugins
vim.pack.add {
  gh 'folke/lazydev.nvim',
  gh 'LuaCATS/luassert',
  gh 'LuaCATS/busted',
}

require('lazydev').setup {
  library = {
    { path = 'luassert/library', words = { 'assert' } },
    {
      path = 'busted/library',
      words = { 'describe', 'it', 'before_each', 'after_each' },
    },
  },
}

do
  -- [[ LSP Configuration ]]
  -- Brief aside: **What is LSP?**
  --
  -- LSP is an initialism you've probably heard, but might not understand what it is.
  --
  -- LSP stands for Language Server Protocol. It's a protocol that helps editors
  -- and language tooling communicate in a standardized fashion.
  --
  -- In general, you have a "server" which is some tool built to understand a particular
  -- language (such as `gopls`, `lua_ls`, `rust_analyzer`, etc.). These Language Servers
  -- (sometimes called LSP servers, but that's kind of like ATM Machine) are standalone
  -- processes that communicate with some "client" - in this case, Neovim!
  --
  -- LSP provides Neovim with features like:
  --  - Go to definition
  --  - Find references
  --  - Autocompletion
  --  - Symbol Search
  --  - and more!
  --
  -- Thus, Language Servers are external tools that must be installed separately from
  -- Neovim. This is where `mason` and related plugins come into play.
  --
  -- If you're wondering about lsp vs treesitter, you can check out the wonderfully
  -- and elegantly composed help section, `:help lsp-vs-treesitter`

  --  This function gets run when an LSP attaches to a particular buffer.
  --    That is to say, every time a new file is opened that is associated with
  --    an lsp (for example, opening `main.rs` is associated with `rust_analyzer`) this
  --    function will be executed to configure the current buffer
  vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('kickstart-lsp-attach', { clear = true }),
    callback = function(event)
      -- NOTE: Remember that Lua is a real programming language, and as such it is possible
      -- to define small helper and utility functions so you don't have to repeat yourself.
      --
      -- In this case, we create a function that lets us more easily define mappings specific
      -- for LSP related items. It sets the mode, buffer and description for us each time.
      local map = function(keys, func, desc, mode)
        mode = mode or 'n'
        vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
      end

      -- Rename the variable under your cursor.
      --  Most Language Servers support renaming across files, etc.
      map('grn', vim.lsp.buf.rename, '[R]e[n]ame')

      -- Execute a code action, usually your cursor needs to be on top of an error
      -- or a suggestion from your LSP for this to activate.
      map('gra', vim.lsp.buf.code_action, '[G]oto Code [A]ction', { 'n', 'x' })

      -- WARN: This is not Goto Definition, this is Goto Declaration.
      --  For example, in C this would take you to the header.
      map('grD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')

      vim.keymap.set(
        'n',
        'K',
        function()
          vim.lsp.buf.hover {
            border = 'rounded',
            max_width = 100,
            max_height = 30,
            title = ' Documentation ',
            title_pos = 'center',
            wrap = true,
          }
        end,
        {
          buffer = event.buf,
          desc = 'LSP: Hover Documentation',
        }
      )

      -- LSP remains active, without automatic reference highlighting.
      local client = vim.lsp.get_client_by_id(event.data.client_id)

      -- The following code creates a keymap to toggle inlay hints in your
      -- code, if the language server you are using supports them
      --
      -- This may be unwanted, since they displace some of your code
      if client and client:supports_method('textDocument/inlayHint', event.buf) then
        map('<leader>th', function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf }) end, '[T]oggle Inlay [H]ints')
      end
    end,
  })

  -- Schema definitions for JSON and YAML language servers.
  vim.pack.add {
    gh 'b0o/SchemaStore.nvim',
  }

  -- Enable the following language servers
  --  Feel free to add/remove any LSPs that you want here. They will automatically be installed.
  --  See `:help lsp-config` for information about keys and how to configure
  ---@type table<string, vim.lsp.Config>
  local servers = {
    -- C / C++
    clangd = {
      cmd = {
        'clangd',
        '--background-index',
        '--clang-tidy',
        '--completion-style=detailed',
      },
    },

    -- Shell
    bashls = {},

    -- C#
    roslyn_ls = {},

    -- Python
    basedpyright = {},

    -- JavaScript / TypeScript
    vtsls = {},

    -- Web
    html = {},
    cssls = {},

    -- Data / config formats
    jsonls = {
      settings = {
        json = {
          schemas = require('schemastore').json.schemas(),
          validate = { enable = true },
        },
      },
    },

    yamlls = {
      settings = {
        yaml = {
          schemaStore = {
            enable = false,
            url = '',
          },
          schemas = require('schemastore').yaml.schemas(),
        },
      },
    },

    taplo = {}, -- TOML

    -- Documentation
    marksman = {}, -- Markdown

    -- Containers
    dockerls = {},
    docker_compose_language_service = {},

    -- SQL
    sqlls = {},

    -- Terraform
    terraformls = {},

    -- Special Lua Config, as recommended by neovim help docs
    lua_ls = {
      on_init = function(client)
        client.server_capabilities.documentFormattingProvider = false -- Disable formatting (formatting is done by stylua)

        if client.workspace_folders then
          local path = client.workspace_folders[1].name
          if path ~= vim.fn.stdpath 'config' and (vim.uv.fs_stat(path .. '/.luarc.json') or vim.uv.fs_stat(path .. '/.luarc.jsonc')) then return end
        end

        local current_settings = client.config.settings --[[@as lspconfig.settings.lua_ls]]
        client.config.settings.Lua = vim.tbl_deep_extend('force', current_settings.Lua, {
          runtime = {
            version = 'LuaJIT',
            path = { 'lua/?.lua', 'lua/?/init.lua' },
          },
          workspace = {
            checkThirdParty = false,
            -- NOTE: this is a lot slower and will cause issues when working on your own configuration.
            --  See https://github.com/neovim/nvim-lspconfig/issues/3189
            library = vim.api.nvim_get_runtime_file('', true),
          },
        })
      end,
      ---@type lspconfig.settings.lua_ls
      settings = {
        Lua = {
          format = { enable = false }, -- Disable formatting (formatting is done by stylua)
        },
      },
    },
  }

  vim.pack.add {
    gh 'neovim/nvim-lspconfig',
    gh 'mason-org/mason.nvim',
    gh 'mason-org/mason-lspconfig.nvim',
    gh 'WhoIsSethDaniel/mason-tool-installer.nvim',
  }

  -- Automatically install LSPs and related tools to stdpath for Neovim
  require('mason').setup {}

  -- Translates between nvim-lspconfig server names and mason.nvim package names (e.g. lua_ls <-> lua-language-server)
  require('mason-lspconfig').setup {
    automatic_enable = false, -- Change this to true if you want to automatically enable servers that are installed manually (e.g. via :Mason / :MasonInstall)
  }

  -- Ensure the servers and tools above are installed
  --
  -- To check the current status of installed tools and/or manually install
  -- other tools, you can run
  --    :Mason
  --
  -- You can press `g?` for help in this menu.
  local ensure_installed = vim.tbl_filter(function(name) return name ~= 'clangd' end, vim.tbl_keys(servers or {}))
  vim.list_extend(ensure_installed, {
    -- You can add other tools here that you want Mason to install
    -- Shell
    'shfmt',

    -- Lua
    'stylua',

    -- C#
    'csharpier',

    -- Python
    'ruff',

    -- Web / JS / TS / JSON / YAML / Markdown
    'prettier',

    -- TOML
    'taplo',

    -- SQL
    'sql-formatter',

    -- Terraform
    'terraform',
  })

  require('mason-tool-installer').setup { ensure_installed = ensure_installed }

  for name, server in pairs(servers) do
    vim.lsp.config(name, server)
    vim.lsp.enable(name)
  end
end

-- Better UI and previews for LSP code actions.
vim.pack.add {
  gh 'rachartier/tiny-code-action.nvim',
}

require('tiny-code-action').setup {
  backend = 'vim',

  picker = {
    'buffer',
    opts = {
      hotkeys = true,
      hotkeys_mode = 'text_diff_based',
      auto_preview = false,
      auto_accept = false,
      position = 'cursor',
      keymaps = {
        preview = 'K',
        close = { 'q', '<Esc>' },
        select = '<CR>',
        preview_close = { 'q', '<Esc>' },
      },
    },
  },
}

vim.keymap.set({ 'n', 'x' }, '<leader>ca', function() require('tiny-code-action').code_action() end, {
  desc = '[C]ode [A]ction',
})

-- ============================================================
-- SECTION 7: FORMATTING
-- conform.nvim setup and keymap
-- ============================================================
do
  -- [[ Formatting ]]
  vim.pack.add { gh 'stevearc/conform.nvim' }
  require('conform').setup {
    notify_on_error = false,
    format_on_save = {
      timeout_ms = 1000,
      lsp_format = 'fallback',
    },
    default_format_opts = {
      lsp_format = 'fallback', -- Use external formatters if configured below, otherwise use LSP formatting. Set to `false` to disable LSP formatting entirely.
    },
    -- You can also specify external formatters in here.
    formatters_by_ft = {
      -- C/C++
      c = { 'clang-format' },
      cpp = { 'clang-format' },

      -- Shell
      sh = { 'shfmt' },

      -- Lua
      lua = { 'stylua' },

      -- C#
      cs = { 'csharpier' },

      -- Python
      python = { 'ruff_format' },

      -- JavaScript / TypeScript
      javascript = { 'prettier' },
      javascriptreact = { 'prettier' },
      typescript = { 'prettier' },
      typescriptreact = { 'prettier' },

      -- Web
      html = { 'prettier' },
      css = { 'prettier' },
      scss = { 'prettier' },
      less = { 'prettier' },

      -- Data / configuration
      json = { 'prettier' },
      jsonc = { 'prettier' },
      yaml = { 'prettier' },
      toml = { 'taplo' },

      -- Documentation
      markdown = { 'prettier' },
      ['markdown.mdx'] = { 'prettier' },

      -- SQL
      sql = { 'sql_formatter' },

      -- Terraform / HCL
      terraform = { 'terraform_fmt' },
      ['terraform-vars'] = { 'terraform_fmt' },
      hcl = { 'terraform_fmt' },
    },
  }

  -- Prevent adding new comment new line with o/O
  vim.api.nvim_create_autocmd('FileType', {
    pattern = '*',
    callback = function() vim.opt_local.formatoptions:remove 'o' end,
  })

  vim.keymap.set({ 'n', 'v' }, '<leader>f', function() require('conform').format { async = true } end, { desc = '[F]ormat buffer' })
end

-- ============================================================
-- SECTION 8: AUTOCOMPLETE & SNIPPETS
-- blink.cmp and luasnip setup
-- ============================================================
do
  -- [[ Snippet Engine ]]

  -- NOTE: You can also specify plugin using a version range for its git tag.
  --  See `:help vim.version.range()` for more info
  vim.pack.add { { src = gh 'L3MON4D3/LuaSnip', version = vim.version.range '2.*' } }
  local luasnip = require 'luasnip'

  luasnip.setup {
    keep_roots = false,
    link_roots = false,
    exit_roots = true,

    region_check_events = { 'CursorMoved', 'CursorMovedI', 'InsertEnter' },
    delete_check_events = { 'TextChanged', 'TextChangedI' },
  }

  -- C++ lambda expression.
  luasnip.add_snippets('cpp', {
    luasnip.snippet(
      'lam',
      require('luasnip.extras.fmt').fmta('[<>](<>) {\n\t<>\n}<>', {
        luasnip.insert_node(1),
        luasnip.insert_node(2),
        luasnip.insert_node(3),
        luasnip.insert_node(0),
      })
    ),
  })

  -- Compare two buffer positions.
  local function before(r1, c1, r2, c2) return r1 < r2 or (r1 == r2 and c1 < c2) end

  -- Visually select an argument for editing.
  local function select_argument(node)
    local sr, sc, er, ec = node:range()

    if sr == er and sc == ec then return end

    -- Convert Treesitter's exclusive end position.
    if vim.o.selection ~= 'exclusive' then
      if ec == 0 then
        er = er - 1
        ec = #vim.api.nvim_buf_get_lines(0, er, er + 1, false)[1]
      end

      local line = vim.api.nvim_buf_get_lines(0, er, er + 1, false)[1]
      ec = ec > 0 and vim.fn.byteidx(line, vim.fn.charidx(line, ec - 1)) or 0
    end

    local keys = {
      '<Esc>',
      ('<Cmd>call cursor(%d,%d)<CR>'):format(sr + 1, sc + 1),
      'v',
      ('<Cmd>call cursor(%d,%d)<CR>'):format(er + 1, ec + 1),
    }

    vim.api.nvim_feedkeys(vim.keycode(table.concat(keys)), 'ni', false)
  end

  -- Navigate only within the current snippet or argument list.
  local function jump_argument(direction)
    if vim.bo.buftype ~= '' or not vim.bo.modifiable then return end

    local mode = vim.fn.mode()
    local cursor = vim.api.nvim_win_get_cursor(0)
    local row, col = cursor[1] - 1, cursor[2]

    -- Use the beginning of the selection as our position.
    if mode == 'v' or mode == 's' then
      local anchor = vim.fn.getpos 'v'
      local r, c = anchor[2] - 1, anchor[3] - 1

      if before(r, c, row, col) then
        row, col = r, c
      end
    end

    -- Navigate active snippet placeholders without jumping to the exit.
    if luasnip.in_snippet() and pcall(luasnip.activate_node, {
      strict = true,
      select = false,
      pos = { row, col },
    }) then
      if luasnip.locally_jumpable(direction) then
        local destination = luasnip.jump_destination(direction)

        if destination and (destination:get_jump_index() or 0) > 0 then
          luasnip.jump(direction)
          return
        end
      end

      -- Fall through to Treesitter for argument wraparound.
    end

    -- Handwritten C/C++ argument navigation.
    local ft = vim.bo.filetype
    if ft ~= 'cpp' and ft ~= 'c' then return end

    local ok, parser = pcall(vim.treesitter.get_parser, 0)
    if not ok or not parser then return end

    parser:parse()

    local found, node = pcall(vim.treesitter.get_node, {
      pos = { row, col },
    })

    if not found then return end

    -- Find the nearest enclosing argument or parameter list.
    while node do
      local kind = node:type()

      if kind == 'argument_list' or kind == 'parameter_list' then break end

      node = node:parent()
    end

    -- Never jump outside the current argument list.
    if not node then return end

    local args = {}

    for child in node:iter_children() do
      if child:named() and child:type() ~= 'comment' and not child:missing() then args[#args + 1] = child end
    end

    local target

    for i, arg in ipairs(args) do
      local sr, sc, er, ec = arg:range()

      local inside = not before(row, col, sr, sc) and (before(row, col, er, ec) or (mode == 'i' and row == er and col == ec))

      if inside then
        target = args[i + direction]
        break
      end

      if direction == 1 and before(row, col, sr, sc) then
        target = arg
        break
      elseif direction == -1 and before(sr, sc, row, col) then
        target = arg
      end
    end

    -- Wrap around within the current argument list.
    if not target then target = direction == 1 and args[1] or args[#args] end

    if target then
      -- Preserve snippet editing when wrapping around arguments.
      if luasnip.in_snippet() then
        local sr, sc = target:range()

        if pcall(luasnip.activate_node, {
          strict = true,
          select = true,
          pos = { sr, sc },
        }) then return end
      end

      -- Existing arguments use normal Visual mode.
      select_argument(target)
    end
  end

  -- Dedicated argument navigation.
  vim.keymap.set({ 'n', 'i', 's', 'x' }, '<Tab>', function() jump_argument(1) end, { desc = 'Next argument' })

  vim.keymap.set({ 'n', 'i', 's', 'x' }, '<S-Tab>', function() jump_argument(-1) end, { desc = 'Previous argument' })

  -- Cancel active snippets when pressing Escape.
  vim.keymap.set({ 'i', 's', 'x' }, '<Esc>', function()
    while luasnip.get_active_snip() do
      luasnip.unlink_current()
    end

    vim.api.nvim_feedkeys(vim.keycode '<Esc>', 'ni', false)
  end, { desc = 'Exit mode and cancel snippet' })

  -- `friendly-snippets` contains a variety of premade snippets.
  --    See the README about individual language/framework/plugin snippets:
  --    https://github.com/rafamadriz/friendly-snippets
  --
  -- vim.pack.add { gh 'rafamadriz/friendly-snippets' }
  -- require('luasnip.loaders.from_vscode').lazy_load()

  -- [[ Autocomplete Engine ]]
  vim.pack.add { { src = gh 'saghen/blink.cmp', version = vim.version.range '1.*' } }
  require('blink.cmp').setup {
    keymap = {
      preset = 'enter',

      ['<C-n>'] = { 'select_next', 'show', 'fallback' },
      ['<C-p>'] = { 'select_prev', 'show', 'fallback' },

      -- Argument navigation is handled independently.
      ['<Tab>'] = false,
      ['<S-Tab>'] = false,
    },

    appearance = {
      nerd_font_variant = 'mono',
    },

    completion = {
      menu = {
        auto_show = false,
        border = 'rounded',
        max_height = 15,

        draw = {
          padding = 1,
          gap = 2,

          columns = {
            { 'kind_icon' },
            { 'label', gap = 1 },
            { 'kind' },
          },

          components = {
            kind_icon = {
              text = function(ctx)
                local icon = require('mini.icons').get('lsp', ctx.kind)
                return icon
              end,

              highlight = function(ctx)
                local _, hl = require('mini.icons').get('lsp', ctx.kind)
                return hl
              end,
            },

            label = {
              width = {
                fill = true,
                min = 30,
                max = 80,
              },

              text = function(ctx) return require('colorful-menu').blink_components_text(ctx) end,

              highlight = function(ctx) return require('colorful-menu').blink_components_highlight(ctx) end,
            },

            kind = {
              width = { min = 10, max = 14 },

              highlight = function(ctx)
                local _, hl = require('mini.icons').get('lsp', ctx.kind)
                return hl
              end,
            },
          },
        },
      },
      documentation = {
        auto_show = false,
        auto_show_delay_ms = 100,
        update_delay_ms = 50,
        treesitter_highlighting = true,

        window = {
          border = 'rounded',

          min_width = 60,
          max_width = 120,
          max_height = 30,

          scrollbar = true,

          direction_priority = {
            menu_north = { 'n', 's', 'e', 'w' },
            menu_south = { 's', 'n', 'e', 'w' },
          },
        },
      },

      ghost_text = {
        enabled = false,
      },
    },

    sources = {
      default = { 'lsp', 'path', 'snippets', 'buffer' },

      providers = {
        lsp = {
          -- Prefer brace initialization for C++ member initializers.
          transform_items = function(_, items)
            if vim.bo.filetype ~= 'cpp' then return items end

            local kind = vim.lsp.protocol.CompletionItemKind

            for _, item in ipairs(items) do
              if item.client_name == 'clangd' and item.kind == kind.Field then
                local text = item.textEdit and item.textEdit.newText or item.insertText

                if text then
                  local name = text:match '^([%w_]+)%(%$0%)$' or text:match '^([%w_]+)%(%)$'

                  if name then
                    local replacement = name .. '{$0}'

                    item.insertTextFormat = vim.lsp.protocol.InsertTextFormat.Snippet
                    item.insertText = replacement

                    if item.textEdit then item.textEdit.newText = replacement end
                  end
                end
              end
            end

            return items
          end,
        },
      },
    },

    snippets = { preset = 'luasnip' },

    fuzzy = { implementation = 'lua' },

    signature = {
      enabled = true,
      trigger = { enabled = false },
    },
  }
end

vim.pack.add { gh 'xzbdmw/colorful-menu.nvim' }

require('colorful-menu').setup {
  ls = {
    clangd = {
      extra_info_hl = '@comment',
      align_type_to_right = true,
    },
  },
}

-- ============================================================
-- SECTION 9: TREESITTER
-- Parser installation, syntax highlighting, folds, indentation
-- ============================================================
do
  -- [[ Configure Treesitter ]]
  --  Used to highlight, edit, and navigate code
  --
  --  See `:help nvim-treesitter-intro`

  -- NOTE: You can also specify a branch or a specific commit
  vim.pack.add { { src = gh 'nvim-treesitter/nvim-treesitter', version = 'main' } }

  vim.pack.add { gh 'nvim-treesitter/nvim-treesitter-context' }

  require('treesitter-context').setup {
    max_lines = 3,
  }

  -- Ensure basic parsers are installed
  local parsers = { 'bash', 'c', 'cpp', 'diff', 'html', 'lua', 'luadoc', 'markdown', 'markdown_inline', 'query', 'vim', 'vimdoc' }
  require('nvim-treesitter').install(parsers)

  ---@param buf integer
  ---@param language string
  local function treesitter_try_attach(buf, language)
    -- Check if a parser exists and load it
    if not vim.treesitter.language.add(language) then return end

    -- Check if the buffer is valid (might not be after install completes)
    if not vim.api.nvim_buf_is_valid(buf) then return end

    -- Enable syntax highlighting and other treesitter features
    vim.treesitter.start(buf, language)

    -- Enable treesitter based folds
    -- For more info on folds see `:help folds`
    -- vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
    -- vim.wo.foldmethod = 'expr'

    -- Check if treesitter indentation is available for this language, and if so enable it
    -- in case there is no indent query, the indentexpr will fallback to the vim's built in one
    local has_indent_query = vim.treesitter.query.get(language, 'indents') ~= nil

    -- Enable treesitter based indentation
    if has_indent_query then vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()" end
  end

  local available_parsers = require('nvim-treesitter').get_available()
  vim.api.nvim_create_autocmd('FileType', {
    callback = function(args)
      local buf, filetype = args.buf, args.match

      local language = vim.treesitter.language.get_lang(filetype)
      if not language then return end

      local installed_parsers = require('nvim-treesitter').get_installed 'parsers'

      if vim.tbl_contains(installed_parsers, language) then
        -- Enable the parser if it is already installed
        treesitter_try_attach(buf, language)
      elseif vim.tbl_contains(available_parsers, language) then
        -- If a parser is available in `nvim-treesitter`, auto-install it and enable it after the installation is done
        require('nvim-treesitter').install(language):await(function() treesitter_try_attach(buf, language) end)
      else
        -- Try to enable treesitter features in case the parser exists but is not available from `nvim-treesitter`
        treesitter_try_attach(buf, language)
      end
    end,
  })
end

-- ============================================================
-- SECTION 10: OPTIONAL EXAMPLES / NEXT STEPS
-- kickstart.plugins.* examples
-- ============================================================
do
  -- The following comments only work if you have downloaded the kickstart repo, not just copy pasted the
  -- init.lua. If you want these files, they are in the repository, so you can just download them and
  -- place them in the correct locations.

  -- NOTE: Next step on your Neovim journey: Add/Configure additional plugins for Kickstart
  --
  --  Here are some example plugins that I've included in the Kickstart repository.
  --  Uncomment any of the lines below to enable them (you will need to restart nvim).
  --
  -- require 'kickstart.plugins.debug'
  -- require 'kickstart.plugins.indent_line'
  -- require 'kickstart.plugins.lint'
  -- require 'kickstart.plugins.autopairs'
  -- require 'kickstart.plugins.neo-tree'

  -- NOTE: You can add your own plugins, configuration, etc. in `lua/custom/plugins/*.lua`.
  --
  -- For independent modules, uncomment the convenience loader:
  -- require 'custom.plugins'
  --
  -- `custom.plugins` automatically loads files from that directory, but their
  -- order is unspecified. If plugins depend on each other, keep them in the same
  -- file and put their `vim.pack.add()` and `setup()` calls in the required order.
  --
  -- If separate modules need a specific order, require them explicitly instead:
  -- require 'custom.plugins.colorscheme'
  -- require 'custom.plugins.ui'
  -- require 'custom.plugins.git'
end

-- ============================================================
-- SECTION 11: DEBUGGING
-- nvim-dap, GDB, dap-view
-- ============================================================
do
  vim.pack.add {
    gh 'mfussenegger/nvim-dap',
    { src = gh 'igorlfs/nvim-dap-view', version = vim.version.range '1.*' },
    gh 'theHamsta/nvim-dap-virtual-text',
  }

  local dap = require 'dap'
  local dapview = require 'dap-view'

  dapview.setup {
    auto_toggle = true,

    winbar = {
      controls = {
        enabled = true,
      },
    },

    windows = {
      position = 'above',
      size = 0.30,
    },

    hover = {
      border = 'rounded',
    },
  }

  require('nvim-dap-virtual-text').setup {}

  -- GDB provides a native Debug Adapter Protocol implementation.
  dap.adapters.gdb = {
    type = 'executable',
    command = 'gdb',
    args = {
      '--interpreter=dap',
      '--eval-command',
      'set print pretty on',
    },
  }

  local cpp_configurations = {
    {
      name = 'Launch executable',
      type = 'gdb',
      request = 'launch',

      program = function()
        local dir = vim.fn.expand '%:p:h'
        local name = vim.fn.expand '%:t:r'

        return dir .. '/.build/' .. name
      end,

      cwd = function() return vim.fn.expand '%:p:h' end,
      stopAtBeginningOfMainSubprogram = false,
    },

    {
      name = 'Attach to process',
      type = 'gdb',
      request = 'attach',

      program = function()
        local dir = vim.fn.expand '%:p:h'
        local name = vim.fn.expand '%:t:r'

        return dir .. '/.build/' .. name
      end,

      pid = function() return require('dap.utils').pick_process() end,

      cwd = function() return vim.fn.expand '%:p:h' end,
    },
  }

  dap.configurations.cpp = cpp_configurations
  dap.configurations.c = cpp_configurations

  -- Debugger keymaps.
  vim.keymap.set('n', '<leader>db', dap.toggle_breakpoint, {
    desc = '[D]ebug [B]reakpoint',
  })

  vim.keymap.set('n', '<leader>dB', function() dap.set_breakpoint(vim.fn.input 'Breakpoint condition: ') end, {
    desc = '[D]ebug conditional [B]reakpoint',
  })

  vim.keymap.set('n', '<leader>dc', dap.continue, {
    desc = '[D]ebug [C]ontinue',
  })

  vim.keymap.set('n', '<leader>dC', function() dap.run_to_cursor() end, { desc = 'Run to Cursor' })

  vim.keymap.set('n', '<leader>dn', dap.step_over, {
    desc = '[D]ebug [N]ext / step over',
  })

  vim.keymap.set('n', '<leader>di', dap.step_into, {
    desc = '[D]ebug step [I]nto',
  })

  vim.keymap.set('n', '<leader>do', dap.step_out, {
    desc = '[D]ebug step [O]ut',
  })

  vim.keymap.set('n', '<leader>dt', dap.terminate, {
    desc = '[D]ebug [T]erminate',
  })

  vim.keymap.set('n', '<leader>dl', dap.run_last, {
    desc = '[D]ebug run [L]ast',
  })

  -- Toggle the entire debugger view.
  vim.keymap.set('n', '<leader>du', dapview.toggle, {
    desc = '[D]ebug [U]I',
  })

  -- Inspect/evaluate the variable under the cursor.
  vim.keymap.set({ 'n', 'v' }, '<leader>de', dapview.hover, {
    desc = '[D]ebug [E]valuate',
  })

  -- Jump directly to the integrated REPL.
  vim.keymap.set('n', '<leader>dr', function() dapview.jump_to_view 'repl' end, {
    desc = '[D]ebug [R]EPL',
  })

  -- Add expression under cursor / selection to watches.
  vim.keymap.set({ 'n', 'v' }, '<leader>dw', dapview.add_expr, {
    desc = '[D]ebug [W]atch expression',
  })
end

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
