# dimparens.nvim

A Neovim plugin to dim parentheses and other delimiters for better code clarity, especially useful for Lisp-like languages.

## Installation

Using [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
  "usefulmove/dimparens.nvim",
  config = function()
    require("dimparens").setup({
      -- your configuration here
    })
  end
}
```

## Configuration

Default options:

```lua
require("dimparens").setup({
  dim_weight = 0.5, -- How much to dim (not yet fully implemented via blending)
  highlight_group = "DimParens", -- Highlight group to use
  languages = {
    "lua",
    "scheme",
    "lisp",
    "python",
    "javascript",
    "typescript",
  },
})
```

## Features

- Uses Treesitter for accurate delimiter detection.
- Automatically calculates a dimmed color based on your `Comment` highlight.
- Toggleable via `:DimParensToggle`.
