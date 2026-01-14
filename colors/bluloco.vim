vim9script

if exists('syntax_on')
  syntax reset
endif

set termguicolors

import autoload 'bluloco.vim'

# Check if user has set up config before loading
if !exists('g:bluloco_config')
  g:bluloco_config = {}
endif

bluloco.Setup(g:bluloco_config)
bluloco.Load()
