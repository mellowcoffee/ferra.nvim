## 🌒 ferra.nvim

Neovim port of the [Ferra](https://github.com/casperstorm/ferra) colorscheme.
It is based on the Kakoune version, with minor modifications.

### Requirements

- Neovim >= 0.8
- A `termguicolors`-capable terminal

### Installation

Assuming lazy.nvim:

```lua
{
  "mellowcoffee/ferra.nvim",
  lazy = false,
  priority = 1000,
}
```

Then:

```lua
vim.cmd.colorscheme("ferra")
```

### Modifications

The "night" color, which is used for backgrounds, has been changed from
`#2b292d` to `#2c292d`.
