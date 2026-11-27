# neovim config
The config's main purpose is to use Neovim as an IDE on a personal machine.
It's a personal config and may change any time without notice or concern.

A colossal thank you to the authors of the fantastic plugins!

# Installation instructions (arch)
Install neovim and some dependencies that are needed for various plugins:

    pacman -S neovim
    pacman -S fd
    pacman -S ripgrep # live grep
    pacman -S tree-sitter-cli # treesitter
    pacman -S ctags # astral
    pacman -S python-lsp-server # lsp 
    pacman -S ruff # lsp
    pacman -S lua-language-server # lsp # FIXME: unsure if this works
    pacman -S llama-cpp
    pacman -S ollama
    pacman -S npm
    yay -S pi
    npm i -g pi-acp


# Environment
Start AI providers:

    systemctl --user start ollama.service
    systemctl --user start llama-ftm.service

# NeoVIM cheat sheet

## ctrlpvim/ctrlp.vim

CTRL-p			Open CTRL-P command line
	F5			Refresh
	CTRL-f		cycle between most recently used files, files, buffers
	CTRL-d		toggle between path and filename-only search
	CTRL-r		toggle between regex and normal search
	CTRL-y		create a new file and its parent directories

## zlass/abolish.nvim

improved substitute, keeping capitalization when search-and-replacing

:%S             global search-and-replace
:S              visual search-and-replace

## Telescope

