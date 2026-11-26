--[[ require 'poimandresish.highlights' ]]
local utils = require 'poimandresish.utils'

local M = {}

local config = {
  bold_vert_split = false,
  dark_variant = 'main',
  disable_background = false,
  disable_float_background = false,
  disable_italics = false,
  dim_nc_background = false,
  transparent = false,
  -- Variant per 'background': noir, night or storm (dark palette), or light.
  background = {
    light = 'light',
    dark = 'night',
  },

  groups = {
    background = 'background3',
    panel = 'background3',
    border = 'none',
    comment = 'blueGray3',
    link = 'blue3',
    punctuation = 'blue3',

    error = 'pink3',
    hint = 'blue1',
    info = 'blue3',
    warn = 'yellow',

    git_add = 'teal1',
    git_change = 'blue2',
    git_delete = 'pink3',
    git_dirty = 'blue4',
    git_ignore = 'blueGray1',
    git_merge = 'blue2',
    git_rename = 'teal3',
    git_stage = 'blue1',
    git_text = 'teal2',

    headings = {
      h1 = 'teal2',
      h2 = 'yellow',
      h3 = 'pink3',
      h4 = 'pink2',
      h5 = 'blue1',
      h6 = 'blue2',
    },
  },
  highlight_groups = {},
}

function M.setup(opts)
  opts = opts or {}
  -- vim.g.poimandresish_variant = opts.dark_variant or 'main'

  if opts.groups and type(opts.groups.headings) == 'string' then
    opts.groups.headings = {
      h1 = opts.groups.headings,
      h2 = opts.groups.headings,
      h3 = opts.groups.headings,
      h4 = opts.groups.headings,
      h5 = opts.groups.headings,
      h6 = opts.groups.headings,
    }
  end

  config.user_variant = opts.dark_variant or nil
  config = vim.tbl_deep_extend('force', config, opts)

  -- Handle transparent option (overrides disable_background for compatibility)
  if config.transparent then
    config.disable_background = true
    config.disable_float_background = true
  end
  
  -- Handle bold option (for backward compatibility)
  if opts.bold ~= nil then
    config.bold_vert_split = opts.bold
  end
  
  -- Handle italics option (for backward compatibility)
  if opts.italics ~= nil then
    config.disable_italics = not opts.italics
  end
end

--- The background variant to load: `variant` if given, else the one
--- `config.background` assigns to the current 'background'. Resolved on every
--- load, so changing 'background' (which reloads the colorscheme) switches it.
local function resolve_variant(variant)
  if variant then
    return variant
  end
  local bg = config.background or {}
  if vim.o.background == 'light' then
    return bg.light
  end
  return bg.dark
end

--- Loads the theme. Called by colors/*.lua.
---@param opts? { variant?: string, name?: string } variant forces a background variant, name sets g:colors_name
function M.colorscheme(opts)
  opts = opts or {}
  local variant = resolve_variant(opts.variant)

  -- The light palette needs 'background' light, so plugins and the default
  -- highlights `hi clear` restores agree with it; set it before `hi clear`.
  -- (Changing 'background' reloads the active colorscheme; Neovim skips that
  -- reload while a :colorscheme is running.)
  if variant == 'light' and vim.o.background ~= 'light' then
    vim.o.background = 'light'
  end

  if vim.g.colors_name then
    vim.cmd 'hi clear'
  end

  vim.opt.termguicolors = true
  vim.g.colors_name = opts.name or 'poimandresish'

  -- The palette module reads the variant when it is (re)loaded.
  vim.g.poimandresish_background = variant
  package.loaded['poimandresish.palette'] = nil

  local theme = require('poimandresish.theme').get(config)

  -- Set theme highlights
  for group, color in pairs(theme) do
    -- Skip highlight group if user overrides
    if config.highlight_groups[group] == nil then
      utils.highlight(group, color)
    end
  end

  -- Set user highlights
  for group, color in pairs(config.highlight_groups) do
    utils.highlight(group, color)
  end
end

return M
