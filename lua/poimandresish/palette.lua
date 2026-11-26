--- Poimandresish palettes.
---
--- `dark` is the original Poimandres palette. `light` keeps every slot's role
--- and hue from `dark`, with lightness flipped for a light background:
---
---   * accents (yellow, teal, blue, pink) are deepened to at least 5:1 on the
---     background (4.5:1 on the cursorline), so they still work both as text
---     and as a label background behind `background2` text;
---   * text slots get darker where dark gets brighter (`white` is the
---     strongest text, `text` the body, `blueGray1..3` progressively dimmer);
---   * surface slots (`blueGray4`, `background1`) become light tints.
---
--- A few slots are used both as text and as a background in the dark theme
--- (blueGray3 is line numbers and the selection). Light can't do both with one
--- color, so those uses go through the semantic slots at the bottom of each
--- table, which in `dark` repeat the original values exactly.
---
--- The active palette depends on `vim.g.poimandresish_background`, which
--- `require('poimandresish').colorscheme()` sets before requiring this module.

local variants = {
  dark = {
    yellow = '#FFF8AD',
    teal1 = '#5DE4C7',
    teal2 = '#5FB3A1',
    teal3 = '#42675A',
    blue1 = '#89DDFF',
    blue2 = '#ADD7FF',
    blue3 = '#91B4D5',
    blue4 = '#7390AA',
    pink1 = '#FAE4FC',
    pink2 = '#FCC5E9',
    pink3 = '#D0679D',
    blueGray1 = '#A6ACCD',
    blueGray2 = '#8389a6',
    blueGray3 = '#506477',
    blueGray4 = '#33374a',
    background1 = '#303340',
    background2 = '#1B1E28',
    background3 = '#171922',
    text = '#E4F0FB',
    white = '#FFFFFF',
    none = 'NONE',

    -- semantic slots (see header)
    selection = '#506477', -- Visual, picker selection (blueGray3)
    search_bg = '#506477', -- Search (blueGray3)
    search_fg = '#FFFFFF', -- Search (white)
    match_paren_bg = '#506477', -- MatchParen (blueGray3)
    scrollbar = '#8389a6', -- PmenuSbar (blueGray2)
    scrollbar_thumb = '#506477', -- PmenuThumb (blueGray3)
    active_parameter = '#A6ACCD', -- LspSignatureActiveParameter (blueGray1)
    diff_blend = 0.5, -- share of the git color in Diff* backgrounds

    -- :terminal colors 0-15; black follows the editor background
    terminal = {
      'background3', -- 0 black
      '#D0679D', -- 1 red (pink3)
      '#5DE4C7', -- 2 green (teal1)
      '#FFF8AD', -- 3 yellow
      '#89DDFF', -- 4 blue (blue1)
      '#FCC5E9', -- 5 magenta (pink2)
      '#89DDFF', -- 6 cyan (blue1)
      '#FFFFFF', -- 7 white
      'background3', -- 8 bright black
      '#D0679D', -- 9 bright red
      '#5DE4C7', -- 10 bright green
      '#FFF8AD', -- 11 bright yellow
      '#ADD7FF', -- 12 bright blue (blue2)
      '#FCC5E9', -- 13 bright magenta
      '#ADD7FF', -- 14 bright cyan (blue2)
      '#FFFFFF', -- 15 bright white
    },
  },

  -- Contrast on background2 (#F4F6FA), the dark theme's in brackets.
  light = {
    yellow = '#7D5F00', -- 5.5:1 [15.3] functions; deep gold, yellow's hue
    teal1 = '#00755F', -- 5.2:1 [10.6] strings, numbers, tags
    teal2 = '#3A7368', -- 5.1:1 [6.7] return, css classes, md code
    teal3 = '#6E988D', -- 3.0:1 [2.6] git renamed (dim)
    blue1 = '#06699A', -- 5.6:1 [11.0] hints, links
    blue2 = '#3765A8', -- 5.4:1 [11.0] operators, properties, builtins
    blue3 = '#4D6986', -- 5.3:1 [7.7] keywords, punctuation
    blue4 = '#71879E', -- 3.4:1 [5.0] NonText, git dirty (dim)
    pink1 = '#87457F', -- 6.1:1 [13.9]
    pink2 = '#A34483', -- 5.2:1 [11.3] h4, magenta
    pink3 = '#B5366D', -- 5.2:1 [4.8] errors, escapes, falsy
    blueGray1 = '#4E5573', -- 6.8:1 [7.5] identifiers, types
    blueGray2 = '#646A85', -- 4.9:1 [4.8] comments
    blueGray3 = '#8F9AAB', -- 2.6:1 [2.7] line numbers, whitespace (dim)
    blueGray4 = '#E4E9F0', -- cursorline, menu selection
    background1 = '#D6DCE6', -- borders, indent guides
    background2 = '#F4F6FA',
    background3 = '#F4F6FA',
    text = '#272C3B', -- 12.9:1 [14.4]
    white = '#141824', -- 16.4:1 [16.6] strongest text
    none = 'NONE',

    -- semantic slots (see header)
    selection = '#CFDAE8', -- text 9.8:1 on it
    search_bg = '#CFDAE8',
    search_fg = '#141824',
    match_paren_bg = '#DDE5F0', -- blue2 4.6:1 on it
    scrollbar = '#E4E9F0',
    scrollbar_thumb = '#B4BECC',
    active_parameter = '#CFDAE8',
    diff_blend = 0.2, -- text stays above 9:1 on every Diff* background

    -- Black and white as light terminal themes use them: black is the text
    -- color, white a readable grey. Bright black is the comment color, so
    -- dimmed output (zsh-autosuggestions) still looks dimmed.
    terminal = {
      '#272C3B', -- 0 black (text)
      '#B5366D', -- 1 red (pink3)
      '#00755F', -- 2 green (teal1)
      '#7D5F00', -- 3 yellow
      '#06699A', -- 4 blue (blue1)
      '#A34483', -- 5 magenta (pink2)
      '#06699A', -- 6 cyan (blue1)
      '#8F9AAB', -- 7 white (blueGray3)
      '#646A85', -- 8 bright black (blueGray2)
      '#B5366D', -- 9 bright red
      '#00755F', -- 10 bright green
      '#7D5F00', -- 11 bright yellow
      '#3765A8', -- 12 bright blue (blue2)
      '#A34483', -- 13 bright magenta
      '#3765A8', -- 14 bright cyan (blue2)
      '#8F9AAB', -- 15 bright white
    },
  },
}

--- Background variants: the editor background (background2 and background3).
--- `light` also switches to the light palette.
local backgrounds = {
  noir = '#13151D',
  night = '#1B1E28',
  storm = '#252B37',
  light = '#F4F6FA',
}

local variant = vim.g.poimandresish_background
local palette = vim.deepcopy(variant == 'light' and variants.light or variants.dark)

local bg = backgrounds[variant]
if bg then
  palette.background2 = bg
  palette.background3 = bg
end

-- Terminal entries naming a slot follow it (dark black = the background).
for i, color in ipairs(palette.terminal) do
  palette.terminal[i] = palette[color] or color
end

return palette
