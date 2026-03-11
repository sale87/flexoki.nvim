# flexoki.nvim

A Neovim colorscheme ported from [mthierman/Flexoki](https://github.com/mthierman/Flexoki), based on the [Flexoki](https://stephango.com/flexoki) color system by [Steph Ango](https://stephango.com).

## Colors

![Dark](https://raw.githubusercontent.com/mthierman/Flexoki/main/data/screenshot-dark.png)
![Light](https://raw.githubusercontent.com/mthierman/Flexoki/main/data/screenshot-light.png)

## Installation

**lazy.nvim**
```lua
{
    "yourusername/flexoki.nvim",
    priority = 1000,
    config = function()
        vim.cmd("colorscheme flexoki-dark")
    end,
}
```

**packer.nvim**
```lua
use {
    "yourusername/flexoki.nvim",
    config = function()
        vim.cmd("colorscheme flexoki-dark")
    end,
}
```

## Usage

```lua
-- Dark variant
vim.cmd("colorscheme flexoki-dark")

-- Light variant
vim.cmd("colorscheme flexoki-light")
```

Or with optional setup:

```lua
require("flexoki").setup({
    style = "dark", -- "dark" or "light"
})
vim.cmd("colorscheme flexoki-dark")
```

## Features

- Dark and light variants
- [Tree-sitter](https://github.com/nvim-treesitter/nvim-treesitter) support
- LSP semantic token support
- Terminal colors
- Plugin highlights:
  - [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim)
  - [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim)
  - [nvim-tree](https://github.com/nvim-tree/nvim-tree.lua)
  - [neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim)
  - [which-key.nvim](https://github.com/folke/which-key.nvim)
  - [indent-blankline.nvim](https://github.com/lukas-reineke/indent-blankline.nvim)
  - [flash.nvim](https://github.com/folke/flash.nvim)
  - [nvim-cmp](https://github.com/hrsh7th/nvim-cmp)
  - [blink.cmp](https://github.com/Saghen/blink.cmp)
  - [mini.nvim](https://github.com/echasnovski/mini.nvim)
  - [snacks.nvim](https://github.com/folke/snacks.nvim)
  - [trouble.nvim](https://github.com/folke/trouble.nvim)
  - [nvim-notify](https://github.com/rcarriga/nvim-notify)
  - [nvim-navic](https://github.com/SmiteshP/nvim-navic)

## Credits

- [Steph Ango](https://stephango.com) — creator of the [Flexoki](https://stephango.com/flexoki) color system
- [mthierman](https://github.com/mthierman) — [VSCode theme](https://github.com/mthierman/Flexoki) this port is based on

## License

MIT
