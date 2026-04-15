local plugins = require('yanvim.plugins')

-- For disable a group of plugins set to nil
-- plugins.editor = nil
-- plugins.ui = nil
-- plugins.ui.kanagawa = nil

-- Load overrides
local mason_opts = require('plugins.mason')
local conform_opts = require('plugins.conform')
local treesitter_opts = require('plugins.treesitter')

-- Helpers
local function merge(defaults, overrides) return vim.tbl_deep_extend('force', defaults or {}, overrides or {}) end

-- Merge plugin opts
plugins.tools.mason_tool_installer = merge(plugins.tools.mason_tool_installer, mason_opts)
plugins.formatter.conform = merge(plugins.formatter.conform, conform_opts)
plugins.languages.treesitter = merge(plugins.languages.treesitter, treesitter_opts)

-- Add more plugins
plugins.custom = require('plugins.custom')

plugins.ui.kanagawa.config = function(opts)
  require('kanagawa').setup(opts)
  vim.cmd('colorscheme kanagawa')
end

return plugins
