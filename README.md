# nvim-config

My personal Neovim configuration tailored for general development and LaTeX writing with **VimTeX**.

## Features

* **LaTeX Workflow:** Integrated [VimTeX](https://github.com) setup for compiling, viewing, and navigating `.tex` documents.
* **Plugin Management:** Automated plugin installation and version locking.
* **Modern Editing:** Custom keybindings, clean UI, and syntax highlighting.

## Prerequisites

Before installing this configuration, ensure you have the following installed:

* **Neovim** (`v0.10.0` or higher)
* **Git**
* **A Nerd Font** (for UI and statusline icons)
* **LaTeX Distribution** (e.g., [TeX Live](https://tug.org) or [MiKTeX](https://miktex.org)) for VimTeX compilation
* **PDF Viewer** (e.g., Zathura, Skim, or SumatraPDF) configured for inverse/forward search
* **ripgrep** & **fd** (recommended for fast fuzzy finding)

## 🚀 Installation

Because this repository stores the configuration inside an `nvim/` subdirectory, you can clone the repository and copy or symlink the `nvim` folder into your system's configuration path.

### 1. Back up your existing configuration
```bash
# Linux / macOS
mv ~/.config/nvim ~/.config/nvim.bak
mv ~/.local/share/nvim ~/.local/share/nvim.bak

# Windows (PowerShell)
Move-Item $env:LOCALAPPDATA\nvim $env:LOCALAPPDATA\nvim.bak
Move-Item $env:LOCALAPPDATA\nvim-data $env:LOCALAPPDATA\nvim-data.bak
```

### 2. Clone and link the `nvim/` directory

#### Linux / macOS
```bash
git clone https://github.com ~/nvim-config
ln -s ~/nvim-config/nvim ~/.config/nvim
```

#### Windows (PowerShell as Administrator)
```powershell
git clone https://github.com $HOME\nvim-config
New-Item -ItemType SymbolicLink -Path $env:LOCALAPPDATA\nvim -Target $HOME\nvim-config\nvim
```

### 3. Launch Neovim
```bash
nvim
```
Your plugin manager will automatically bootstrap and install all configured plugins on first launch.

## Repository Structure

```text
nvim-config/
├── README.md
└── nvim/                 # Neovim configuration directory
    ├── init.lua          # Entry point (or init.vim)
    └── ...               # Plugin specs, keymaps, and VimTeX settings
```

## VimTeX Shortcuts

| Keybinding | Mode | Action |
| :--- | :--- | :--- |
| `<localleader>ll` | Normal | Start/stop continuous compilation |
| `<localleader>lv` | Normal | View compiled PDF |
| `<localleader>lc` | Normal | Clean auxiliary build files |
| `<localleader>le` | Normal | Toggle compilation errors/warnings |
| `<localleader>lt` | Normal | Open table of contents |
