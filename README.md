<div align="center"> <img src="./palette.png" width="100px">      <h1>poimandresish.nvim</h1>
</div>

<p align="center">
  <a href="#">
    <img alt="Made with Lua" src="https://img.shields.io/badge/Made%20with%20Lua-00359F.svg?style=for-the-badge&logo=lua" style="vertical-align:center" />
  </a>
</p>

neovim theme based on the [poimandres vscode theme](https://github.com/drcmda/poimandres-theme), written in Lua with treesitter support.

![Poimandresish Screenshot](./screenshot.png)

### Plugin Support

- [TreeSitter](https://github.com/nvim-treesitter/nvim-treesitter)
- [LSP Diagnostics](https://neovim.io/doc/user/lsp.html)
- [LSP Trouble](https://github.com/folke/lsp-trouble.nvim)
- [Git Signs](https://github.com/lewis6991/gitsigns.nvim)
- [Telescope](https://github.com/nvim-telescope/telescope.nvim)
- [NvimTree](https://github.com/kyazdani42/nvim-tree.lua)
- [Lualine](https://github.com/hoob3rt/lualine.nvim)
- [Indent Blankline](https://github.com/lukas-reineke/indent-blankline.nvim)
- [Hop](https://github.com/phaazon/hop.nvim)
- [Leap](https://github.com/ggandor/leap.nvim)

_More plugins will be supported as I personally need it, or when it is requested._

## 📦 Installation

_**IMPORTANT!** The `setup` function has to be invoked before the colorscheme is set!_

Install with [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
-- Lua

{
  'webhooked/poimandresish.nvim',
  lazy = false,
  priority = 1000,
  config = function()
    require('poimandresish').setup {
      -- leave this setup function empty for default config
      -- or refer to the configuration section
      -- for configuration options
    }
  end,

  -- optionally set the colorscheme within lazy config
  init = function()
    vim.cmd("colorscheme poimandresish")
  end
}
```

<details>
<summary>Install with packer:</summary>

[packer.nvim](https://github.com/wbthomason/packer.nvim)

```lua
-- Lua

use {
  'webhooked/poimandresish.nvim',
  config = function()
    require('poimandresish').setup {
      -- leave this setup function empty for default config
      -- or refer to the configuration section
      -- for configuration options
    }
  end
}
```

</details>

<details>
<summary>Install with vim-plug:</summary>
  
[vim-plug](https://github.com/junegunn/vim-plug)
  
```vim
" Vim Script

Plug 'webhooked/poimandresish.nvim'

lua << EOF
require('poimandresish').setup {
" leave this setup function empty for default config
" or refer to the configuration section
" for configuration options
}
EOF

````

</details>


## 🚀 Usage

**Enable the colorscheme**:

_**IMPORTANT!** The `setup` function has to be invoked before the colorscheme is set!_

```lua
-- Lua

vim.cmd('colorscheme poimandresish')
````

```vim
" Vim Script

colorscheme poimandresish
```

### Light variant

`poimandresish` follows `'background'`: dark loads the `night` variant, light
loads the light palette (both configurable with `background`, below). Changing
`'background'` later, by hand or with a plugin such as
[auto-dark-mode.nvim](https://github.com/f-person/auto-dark-mode.nvim),
reloads the theme in the matching variant.

`poimandresish-light` always loads the light palette and sets `'background'`
to light:

```lua
vim.cmd('colorscheme poimandresish-light')
```

The light palette keeps every color's role and hue from the dark one, with
lightness flipped: accents are deepened to at least 5:1 contrast on the
background (`#F4F6FA`), body text is `#272C3B` (12.9:1), and the dim colors
(line numbers, whitespace, borders) stay as dim as in the dark theme.

Matching terminal themes are in [`extra/`](./extra): Ghostty
(`extra/ghostty/poimandresish-light`) and WezTerm
(`extra/wezterm/poimandresish-light.toml`).

## ⚙️ Configuration:

**Setup function options**:

```lua
require('poimandresish').setup {
  bold_vert_split = false, -- use bold vertical separators
  dim_nc_background = false, -- dim 'non-current' window backgrounds
  disable_background = false, -- disable background
  disable_float_background = false, -- disable background for floats
  disable_italics = false, -- disable italics
  transparent = false, -- enable transparent background (overrides disable_background)
  background = { -- background color variants
    light = "light", -- used when vim.o.background = "light"
    dark = "night",  -- used when vim.o.background = "dark"
  },
  -- Available background options:
  --   dark palette:  "noir" (#13151D), "night" (#1B1E28), "storm" (#252B37)
  --   light palette: "light" (#F4F6FA)
  -- Any of them works in either slot, e.g. light = "storm" keeps a dark theme
  -- when 'background' is light.
  -- You can also use the simplified options:
  -- bold = false,    -- shorthand for bold_vert_split
  -- italics = true,  -- shorthand for disable_italics (inverted)
}
```

**Example configurations**:

```lua
-- Transparent background with no italics
require('poimandresish').setup {
  transparent = true,
  italics = false,
}

-- Storm when dark, the light palette when light
require('poimandresish').setup {
  background = {
    light = "light",
    dark = "storm",
  },
  bold = false,
  italics = false,
}

-- Always dark: noir background, even when 'background' is light
require('poimandresish').setup {
  background = {
    light = "noir",
    dark = "noir",
  },
}
```

To enable Poimandresish for `Lualine`, just set the theme in your Lualine configuration:

```lua
require('lualine').setup {
  options = {
    -- ... your lualine config
    theme = 'poimandresish'
    -- ... your lualine config
  }
}
```

The lualine theme follows the loaded variant, light included; `theme = 'auto'`
also works with `poimandresish-light`.

## Contributions

Feel free to help improving the color scheme by opening issues and PRs with features, fixes or changes.
