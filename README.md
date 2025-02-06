# Ftommasi's neovim config

## Installation

This config depends on a few things. It is setup  using lua and packer.nvim (requires neovim >=0.10)

* Install neovim

* Copy contents of this repo under ~/.config/nvim (Linux and OSX) or %AppData%\Local\nvim (Windows)

* Install [Packer.nvim](https://github.com/wbthomason/packer.nvim?tab=readme-ov-file#Quickstart)
    * On Linx/OSX:
        ```
        git clone --depth 1 https://github.com/wbthomason/packer.nvim\
        ~/.local/share/nvim/site/pack/packer/start/packer.nvim
        ```

    * On Windows:
        ```
        git clone https://github.com/wbthomason/packer.nvim "$env:LOCALAPPDATA\nvim-data\site\pack\packer\start\packer.nvim"
        ```
* source `lua/ftommasi/packer.lua` (open file in neovim and `:so`) 
* run `PackerUpdate` to install all plugins

* add any other desired plugins to `lua/ftommasi/packer.lua` and configure your plugins accordingly under `after/`


