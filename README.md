# Bluloco.vim - Vim9 Script Edition

A fancy and sophisticated designer colorscheme for Vim, converted to Vim9 script from the popular [bluloco.nvim](https://github.com/uloco/bluloco.nvim) Neovim theme.

![Dark Theme Screenshot](screenshots/dark.png)
![Light Theme Screenshot](screenshots/light.png)

## Features

- 🎨 **Beautiful Design**: Comprehensive syntax highlighting with great color consistency
- 🌓 **Light & Dark Variants**: Auto-switching based on `background` setting
- ✨ **Modern Vim9 Script**: Written in modern Vim9 script for better performance
- 🔌 **No Dependencies**: Pure Vim9 implementation, no external dependencies required
- 🎯 **Extensive Plugin Support**: Works great with popular Vim plugins
- ⚙️ **Highly Configurable**: Transparency, italics, terminal colors, and more

## Requirements

- Vim 9.0 or later with Vim9 script support
- `termguicolors` support in your terminal

## Installation

### Using [vim-plug](https://github.com/junegunn/vim-plug)

```vim
Plug 'DanBradbury/bluloco.vim'
```

### Using [Vundle](https://github.com/VundleVim/Vundle.vim)

```vim
Plugin 'DanBradbury/bluloco.vim'
```

### Using [Pathogen](https://github.com/tpope/vim-pathogen)

```bash
cd ~/.vim/bundle
git clone https://github.com/DanBradbury/bluloco.vim.git
```

### Manual Installation

Copy the following files to your `~/.vim` directory:
- `colors/bluloco.vim`
- `autoload/bluloco.vim`
- `doc/bluloco.txt`

## Usage

Add to your `.vimrc`

```vim
colorscheme bluloco
```

### Specific Variants

Dark / light colorschemes are loaded based on `&background`

```vim
set background=dark
colorscheme bluloco
```

## Configuration

Configure bluloco by setting `g:bluloco_config` **before** loading the colorscheme:

```vim
let g:bluloco_config = {
  \ 'style': 'auto',
  \ 'transparent': v:false,
  \ 'italics': v:false,
  \ 'terminal': v:true,
  \ 'guicursor': v:true
  \ }

colorscheme bluloco
```

### Configuration Options

| Option | Type | Default | Description |
|--------|------|---------|-------------|
| `italics` | Boolean | `false` | Enable italics for keywords, comments, and markup |
| `terminal` | Boolean | `true` in GUI | Enable bluloco colors in integrated terminal |
| `guicursor` | Boolean | `true` | Set colorful cursor matching the theme |


## Supported Plugins

Bluloco includes highlights for many popular plugins:

- TreeSitter
- LSP/CoC
- GitGutter/GitSigns
- NERDTree
- vim-airline/lightline
- fzf.vim
- CtrlP

## Color Palette

### Dark Theme

| Color | Hex | Usage |
|-------|-----|-------|
| Background | `#282c34` | Editor background |
| Foreground | `#abb2bf` | Default text |
| Red | `#f9867b` | Errors, important |
| Green | `#3fc56b` | Strings, success |
| Yellow | `#f9c859` | Warnings, functions |
| Blue | `#3fc4de` | Keywords, info |
| Magenta | `#ce9cdf` | Statements |
| Cyan | `#10b1fe` | Types, constants |

### Light Theme

| Color | Hex | Usage |
|-------|-----|-------|
| Background | `#f9f9f9` | Editor background |
| Foreground | `#383a42` | Default text |
| Red | `#d52753` | Errors, important |
| Green | `#10a778` | Strings, success |
| Yellow | `#c5a332` | Warnings, functions |
| Blue | `#275fe4` | Keywords, info |
| Magenta | `#823ff1` | Statements |
| Cyan | `#0098dd` | Types, constants |

## FAQ

### Does this work with Neovim?

This theme is specifically designed for Vim 9+. For Neovim, please use the original [bluloco.nvim](https://github.com/uloco/bluloco.nvim).

### My colors look wrong

Make sure you have:
1. Vim 9.0 or later
2. `set termguicolors` in your vimrc
3. A terminal that supports true colors (24-bit color)

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## Credits

- Original Neovim theme: [bluloco.nvim](https://github.com/uloco/bluloco.nvim) by [uloco](https://github.com/uloco)
- Original VS Code themes: [Bluloco Light](https://github.com/uloco/theme-bluloco-light) and [Bluloco Dark](https://github.com/uloco/theme-bluloco-dark)

---

Made with ❤️ using Vim9 script
