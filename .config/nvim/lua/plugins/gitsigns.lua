-- Adds git related signs to the gutter, as well as utilities for managing changes
-- https://github.com/lewis6991/gitsigns.nvim

return {
  'lewis6991/gitsigns.nvim',
  init = function()
    -- Populate the quickfix list with every hunk in the repo, to navigate across
    -- files with ]q and [q. Mapped globally so it also works in buffers gitsigns
    -- is not attached to, like the empty buffer on start.
    vim.keymap.set('n', '<leader>gq', function()
      require('gitsigns').setqflist('all')
    end, { desc = '[G]it hunks to [q]uickfix list' })
  end,
  opts = {
    attach_to_untracked = true,
    signs = {
      add = { text = '|' },
      change = { text = '|' },
      delete = { text = '|' },
      topdelete = { text = '|' },
      changedelete = { text = '|' },
    },
    on_attach = function(bufnr)
      local gitsigns = require('gitsigns')

      local function map(mode, l, r, opts)
        opts = opts or {}
        opts.buffer = bufnr
        vim.keymap.set(mode, l, r, opts)
      end

      -- Navigation
      map('n', ']c', function()
        if vim.wo.diff then
          vim.cmd.normal({ ']c', bang = true })
        else
          gitsigns.nav_hunk('next')
        end
      end, { desc = 'Jump to next git [c]hange' })

      map('n', '[c', function()
        if vim.wo.diff then
          vim.cmd.normal({ '[c', bang = true })
        else
          gitsigns.nav_hunk('prev')
        end
      end, { desc = 'Jump to previous git [c]hange' })

      -- Actions
      -- visual mode
      map('v', '<leader>gr', function()
        gitsigns.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') })
      end, { desc = '[G]it [r]eset hunk' })
      -- normal mode
      map('n', '<leader>gs', gitsigns.stage_hunk, { desc = '[G]it [s]tage hunk' })
      map('n', '<leader>gr', gitsigns.reset_hunk, { desc = '[G]it [r]eset hunk' })
      map('n', '<leader>gS', gitsigns.stage_buffer, { desc = '[G]it [s]tage buffer' })
      map('n', '<leader>gR', gitsigns.reset_buffer, { desc = '[G]it [r]eset buffer' })
      map('n', '<leader>gp', gitsigns.preview_hunk_inline, { desc = '[G]it [p]review hunk' })
      map('n', '<leader>gb', function()
        gitsigns.blame_line({ full = true })
      end, { desc = '[G]it [b]lame line' })
      map('n', '<leader>gB', gitsigns.blame, { desc = '[G]it [b]lame buffer' })
      map('n', '<leader>gd', gitsigns.diffthis, { desc = '[G]it [d]iff against index' })
      map('n', '<leader>gD', function()
        gitsigns.diffthis('@')
      end, { desc = '[G]it [d]iff against last commit' })
      -- Text object
      map({ 'o', 'x' }, 'ih', gitsigns.select_hunk)
    end,
  },
}
