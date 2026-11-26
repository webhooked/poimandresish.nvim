-- lualine's `auto` theme looks for a file named after g:colors_name. The
-- poimandresish theme already follows the loaded palette, light included.
return dofile(vim.api.nvim_get_runtime_file('lua/lualine/themes/poimandresish.lua', false)[1])
