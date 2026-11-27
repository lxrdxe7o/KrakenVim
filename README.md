<div align="center">

![KrakenVim Header](assets/header.svg)

# 🐙 KRAKENVIM

[![Neovim](https://img.shields.io/badge/Neovim-0.10+-green.svg?style=for-the-badge&logo=neovim)](https://neovim.io)
[![Lua](https://img.shields.io/badge/Made%20with-Lua-blue.svg?style=for-the-badge&logo=lua)](https://www.lua.org)
[![Lazy.nvim](https://img.shields.io/badge/Powered%20by-Lazy.nvim-orange.svg?style=for-the-badge)](https://github.com/folke/lazy.nvim)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](LICENSE)

**A modern, modular Neovim config**

[Features](#-features) • [Installation](#-installation) • [Keybindings](#-keybindings) • [Plugins](#-plugin-reference)

</div>

---

## 📑 Table of Contents

- [About](#-about)
- [Features](#-features)
- [Screenshots](#-screenshots)
- [Requirements](#-requirements)
- [Installation](#-installation)
  - [Linux](#-linux)
  - [Windows](#-windows)
  - [macOS](#-macos)
- [Post-Installation Setup](#-post-installation-setup)
- [Language Support](#-language-support)
  - [Python](#python)
  - [JavaScript/TypeScript](#javascripttypescript)
  - [Java](#java)
  - [Rust](#rust)
  - [Go](#go)
  - [C/C++](#cc)
  - [Lua](#lua)
  - [Web Development](#web-development)
- [Plugin Reference](#-plugin-reference)
- [Keybindings](#-keybindings)
- [Themes](#-themes)
- [Customization](#-customization)
- [Troubleshooting](#-troubleshooting)
- [Contributing](#-contributing)
- [License](#-license)

---

## 🐙 About

**KrakenVim** is a from-scratch Neovim configuration that combines modern plugin architecture with familiar keybindings. Built with [lazy.nvim](https://github.com/folke/lazy.nvim) for lightning-fast startup times and modular plugin management.

### Philosophy

- **Clean Foundation**: Built from the ground up, no bloat
- **Muscle Memory**: Preserves AstroNvim-style keybindings for seamless transition
- **Modular Design**: Organized plugin structure for easy customization
- **Language-First**: Complete LSP, DAP, and tooling for 15+ languages
- **Performance**: Aggressive lazy loading with sub-100ms startup
- **Beautiful**: 15 carefully selected themes with persistent picker

---

## ✨ Features

- ⚡ **Blazing Fast**: Aggressive lazy loading with header caching and sub-100ms startup
- 🎨 **15 Beautiful Themes**: Persistent colorscheme picker with live preview
- 🔍 **Powerful Fuzzy Finding**: fzf-lua for lightning-fast file/text search (native fzf performance)
- 💡 **Full LSP Support**: 15+ languages with auto-completion, diagnostics, and formatting
- 🐛 **Complete Debugging**: DAP configurations for Python, JS/TS, Java, Go, Rust, C/C++
- 🌳 **Treesitter 1.0**: Next-gen syntax highlighting and code understanding
- 🤖 **AI-Powered Completion**: GitHub Copilot integration with nvim-cmp
- 🔧 **Auto-Formatting**: conform.nvim with 20+ formatters
- 🔎 **Linting**: nvim-lint for real-time code quality checks
- 🌊 **Smooth Animations**: Neoscroll for buttery scrolling
- 📊 **Beautiful UI**: Custom statusline, bufferline, dashboard (Snacks.nvim), and notifications
- 🎨 **Custom Header System**: High-quality image headers (via Chafa) or cached ASCII art headers with instant loading and persistent state
- 🎮 **Discord Presence**: Show your coding activity
- ⏱️ **Pomodoro Timer**: Built-in productivity timer
- 📝 **Note Taking**: Obsidian.nvim integration
- 🎯 **Typing Practice**: Built-in typing tutor
- 🚀 **Git Integration**: Lazygit, gitsigns, and diffview
- 📦 **Package Manager**: Mason for automatic LSP/DAP/formatter installation
- 🔄 **Session Management**: Persistent theme selection across sessions
- 🎪 **Markdown Preview**: Live preview and beautiful rendering
- 🏗️ **Build Integration**: Compiler.nvim + overseer for project builds

---

## 📸 Screenshots

### Dashboard

![Dashboard](assets/screenshots/home.png)
_Snacks dashboard with cycling image/ASCII art headers and quick actions_

**Features:**

- **High-Quality Images**: High-resolution image rendering using `chafa`
- **11 Built-in ASCII Headers**: Anime artwork (8), logos (2), minimal designs (1)
- **Header Cycling**: Navigate through images/headers with keybindings or dashboard button
- **Persistent State**: Remembers your last selected image/header across sessions
- **Custom Headers**: Convert your own images to ASCII art with included script

### Editor and Tools

<table>
  <tr>
    <td align="center" width="50%">
      <img src="assets/screenshots/ss-1.png" alt="Code editing">
      <br>
      <sub><b>Code Editing</b><br>LSP, diagnostics, and a split editor layout</sub>
    </td>
    <td align="center" width="50%">
      <img src="assets/screenshots/file-exp.png" alt="File explorer">
      <br>
      <sub><b>File Explorer</b><br>Neo-tree with Git status and file icons</sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <img src="assets/screenshots/finder.png" alt="Fuzzy finder">
      <br>
      <sub><b>Fuzzy Finder</b><br>fzf-lua file browser and preview</sub>
    </td>
    <td align="center" width="50%">
      <img src="assets/screenshots/colorscheme.png" alt="Colorscheme picker">
      <br>
      <sub><b>Colorscheme Picker</b><br>Live theme selection with persistent state</sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <img src="assets/screenshots/lazy.png" alt="Lazy plugin manager">
      <br>
      <sub><b>Lazy.nvim</b><br>Plugin status, updates, and profiling</sub>
    </td>
    <td align="center" width="50%">
      <img src="assets/screenshots/mason.png" alt="Mason package manager">
      <br>
      <sub><b>Mason</b><br>LSP, DAP, formatter, and linter management</sub>
    </td>
  </tr>
  <tr>
    <td align="center" colspan="2">
      <img src="assets/screenshots/Pasted%20image.png" alt="Keybindings reference">
      <br>
      <sub><b>Keybindings Reference</b><br>Leader mappings organized by buffer, finder, Git, and LSP workflows</sub>
    </td>
  </tr>
</table>

---

## 📦 Requirements

### Core Requirements

| Requirement   | Minimum Version | Purpose                                       |
| ------------- | --------------- | --------------------------------------------- |
| **Neovim**    | 0.10.0          | Core editor with modern Lua API               |
| **Git**       | 2.19.0          | Plugin management and version control         |
| **Node.js**   | 16.x            | LSP servers and tooling                       |
| **npm/yarn**  | Latest          | Package management                            |
| **Nerd Font** | Any             | Icons and glyphs (recommended: JetBrainsMono) |

### Recommended Tools

```bash
# Better search/find
ripgrep      # Fast grep alternative (required for fzf-lua live_grep)
fd           # Fast find alternative (better file finding)
fzf          # Fuzzy finder (fzf-lua uses native fzf for performance)

# Dashboard
chafa        # High-performance terminal image/graphics (required for image headers)

# Git tools
lazygit      # Terminal UI for Git (required for <leader>gg)

# File manager
yazi         # Modern terminal file manager (required for <leader>-)

# Build tools (optional)
gcc/clang    # C compiler for native extensions
```

### Language-Specific Dependencies

#### Python

- Python 3.8+
- pip (package manager)

#### JavaScript/TypeScript

- Node.js 16+
- npm or yarn

#### Java

- JDK 17+ (multiple versions supported via SDKMAN/asdf)
- Maven or Gradle (auto-detected)

#### Rust

- Rust 1.70+ (via rustup)
- cargo (included with Rust)

#### Go

- Go 1.20+

#### C/C++

- GCC 11+ or Clang 14+
- CMake (for project builds)

#### Web Development

- Node.js (for live-server)
- Browser for preview

---

## 🚀 Installation

### 🐧 Linux

#### Backup Existing Configuration

```bash
# Backup your current Neovim config
mv ~/.config/nvim ~/.config/nvim.backup
mv ~/.local/share/nvim ~/.local/share/nvim.backup
mv ~/.local/state/nvim ~/.local/state/nvim.backup
mv ~/.cache/nvim ~/.cache/nvim.backup
```

#### Clone KrakenVim

```bash
git clone https://github.com/lxrdxe7o/KrakenVim.git ~/.config/nvim
```

#### Install Dependencies

**Arch Linux:**

```bash
sudo pacman -S neovim git nodejs npm ripgrep fd lazygit make gcc chafa
```

**Ubuntu/Debian:**

```bash
sudo apt update
sudo apt install neovim git nodejs npm ripgrep fd-find make gcc chafa
```

**Fedora:**

```bash
sudo dnf install neovim git nodejs npm ripgrep fd-find lazygit make gcc chafa
```

#### Install a Nerd Font

```bash
# Download JetBrainsMono Nerd Font
mkdir -p ~/.local/share/fonts
cd ~/.local/share/fonts
curl -fLo "JetBrainsMono Nerd Font.ttf" \
  https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip
unzip JetBrainsMono.zip
fc-cache -fv

# Set in your terminal emulator settings
```

#### Launch Neovim

```bash
nvim
```

Lazy.nvim will automatically install all plugins on first launch. This may take 2-3 minutes.

---

### 🪟 Windows

#### Backup Existing Configuration

```powershell
# PowerShell
Move-Item -Path "$env:LOCALAPPDATA\nvim" -Destination "$env:LOCALAPPDATA\nvim.backup"
Move-Item -Path "$env:LOCALAPPDATA\nvim-data" -Destination "$env:LOCALAPPDATA\nvim-data.backup"
```

#### Clone KrakenVim

```powershell
git clone https://github.com/lxrdxe7o/KrakenVim.git "$env:LOCALAPPDATA\nvim"
```

#### Install Dependencies

**Using Scoop:**

```powershell
scoop install neovim git nodejs ripgrep fd lazygit make gcc chafa
```

**Using Chocolatey:**

```powershell
choco install neovim git nodejs ripgrep fd lazygit make mingw chafa
```

#### Install a Nerd Font

1. Download [JetBrainsMono Nerd Font](https://github.com/ryanoasis/nerd-fonts/releases/latest)
2. Extract and install the `.ttf` files
3. Set font in Windows Terminal or your terminal emulator

#### Launch Neovim

```powershell
nvim
```

---

### 🍎 macOS

#### Backup Existing Configuration

```bash
mv ~/.config/nvim ~/.config/nvim.backup
mv ~/.local/share/nvim ~/.local/share/nvim.backup
mv ~/.local/state/nvim ~/.local/state/nvim.backup
mv ~/.cache/nvim ~/.cache/nvim.backup
```

#### Clone KrakenVim

```bash
git clone https://github.com/lxrdxe7o/KrakenVim.git ~/.config/nvim
```

#### Install Dependencies

```bash
# Install Homebrew if not already installed
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Install dependencies
brew install neovim git node ripgrep fd lazygit chafa
```

#### Install a Nerd Font

```bash
brew tap homebrew/cask-fonts
brew install font-jetbrains-mono-nerd-font
```

Set the font in your terminal emulator (iTerm2, Alacritty, etc.)

#### Launch Neovim

```bash
nvim
```

---

## ⚙️ Post-Installation Setup

### First Launch

On first launch, KrakenVim will:

1. **Bootstrap lazy.nvim** - Plugin manager auto-installs
2. **Install all plugins** - 60+ plugins downloaded and configured
3. **Display Snacks dashboard** - Custom Kraken ASCII art

Wait for all plugins to install (check bottom-right notifications).

### Install LSP Servers

KrakenVim uses Mason for automatic tool installation:

```vim
:Mason
```

The following will auto-install based on your language files:

**Auto-Installed LSP Servers:**

- `lua_ls` - Lua
- `ts_ls` - TypeScript/JavaScript
- `pyright` - Python
- `gopls` - Go
- `rust_analyzer` - Rust (via rustaceanvim)
- `clangd` - C/C++
- `jdtls` - Java
- `html`, `cssls`, `tailwindcss` - Web
- `jsonls`, `yamlls`, `taplo` - Data formats
- `bashls` - Shell scripts

**Auto-Installed Formatters:**

- `stylua` - Lua
- `prettier` - JS/TS/HTML/CSS/JSON/Markdown
- `black`, `isort` - Python
- `gofumpt`, `goimports` - Go
- `rustfmt` - Rust
- `clang-format` - C/C++
- `google-java-format` - Java

**Auto-Installed Linters:**

- `eslint_d` - JavaScript/TypeScript
- `ruff` - Python
- `golangcilint` - Go
- `shellcheck` - Shell scripts

**Auto-Installed Debug Adapters:**

- `debugpy` - Python
- `js-debug-adapter` - JavaScript/TypeScript
- `delve` - Go
- `codelldb` - C/C++/Rust
- `java-debug-adapter` - Java

### Verify Installation

Check LSP status:

```vim
:LspInfo
:Mason
:checkhealth
```

---

## 🌐 Language Support

### Python

#### Setup

1. **Install Python 3.8+**

   ```bash
   # Linux
   sudo apt install python3 python3-pip python3-venv

   # macOS
   brew install python@3.11

   # Windows
   # Download from python.org
   ```

2. **LSP, Formatter, Linter Auto-Install**

   - Open any `.py` file
   - Mason auto-installs: `pyright`, `debugpy`, `black`, `isort`, `ruff`

3. **Virtual Environment Support**
   - Automatically detects `venv`, `virtualenv`, `conda`
   - Debugging configurations use active environment

#### Features

- **LSP**: Auto-completion, go-to-definition, hover docs, refactoring
- **Formatting**: Black (line length 88) + isort (import sorting)
- **Linting**: Ruff (fast Python linter)
- **Debugging**:
  - Launch current file
  - Launch with arguments
  - Django development server
  - Flask application
  - Attach to running process
- **Type Checking**: Pyright with basic mode

#### Django/Flask

Pre-configured debug profiles:

**Django:**

```vim
:DapContinue
" Select 'Launch Django'
" Starts manage.py runserver --noreload
```

**Flask:**

```vim
:DapContinue
" Select 'Launch Flask'
" Automatically sets FLASK_APP and FLASK_ENV
```

---

### JavaScript/TypeScript

#### Setup

1. **Install Node.js 16+**

   ```bash
   # Linux
   curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
   sudo apt install nodejs

   # macOS
   brew install node

   # Windows
   scoop install nodejs
   ```

2. **LSP, Formatter, Linter Auto-Install**
   - Open any `.js`, `.ts`, `.jsx`, `.tsx` file
   - Mason auto-installs: `ts_ls`, `eslint_d`, `prettier`

#### Features

- **LSP**: TypeScript language server with inlay hints
- **Formatting**: Prettier (respects `.prettierrc`)
- **Linting**: ESLint (respects `.eslintrc`)
- **Debugging**:
  - Node.js applications
  - Jest test runner
  - Mocha test runner
  - Chrome debugging for frontend
  - Custom port configuration
- **Frameworks**: React, Vue, Svelte support via Emmet + Tailwind

#### React/Vue/Svelte

Additional LSP servers auto-install for framework files:

- `svelte` - Svelte language server
- `emmet_ls` - HTML/JSX expansion
- `tailwindcss` - Tailwind CSS IntelliSense

---

### Java

#### Setup

1. **Install JDK 17+**

   **Using SDKMAN (Recommended):**

   ```bash
   curl -s "https://get.sdkman.io" | bash
   sdk install java 17.0.9-tem
   sdk install java 21.0.1-tem
   ```

   **Using Package Manager:**

   ```bash
   # Arch
   sudo pacman -S jdk-openjdk

   # Ubuntu
   sudo apt install openjdk-17-jdk

   # macOS
   brew install openjdk@17
   ```

2. **JDTLS Auto-Setup**
   - Open any `.java` file
   - nvim-jdtls auto-configures workspace
   - Automatically detects Maven/Gradle projects
   - Scans for all installed JDKs (SDKMAN, asdf, system)

#### Features

- **LSP**: Eclipse JDTLS with full Java support
- **Multi-JDK**: Automatic detection of Java 8, 11, 17, 21+
- **Project Types**: Maven, Gradle auto-detected
- **Formatting**: Google Java Style Guide
- **Debugging**:
  - Launch file/package/workspace
  - Debug tests (JUnit, TestNG)
  - Attach to running JVM
  - Hot code replacement
- **Refactoring**:
  - Extract variable/constant/method
  - Organize imports
  - Generate code (getters/setters/toString)
- **Testing**: Built-in test runner for JUnit

#### Keybindings

| Key          | Action                       |
| ------------ | ---------------------------- |
| `<leader>jo` | Organize imports             |
| `<leader>jv` | Extract variable             |
| `<leader>jc` | Extract constant             |
| `<leader>jm` | Extract method (visual mode) |
| `<leader>jt` | Test class                   |
| `<leader>jn` | Test nearest method          |
| `<leader>jr` | Compile & run current file   |

---

### Rust

#### Setup

1. **Install Rust**

   ```bash
   curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
   source $HOME/.cargo/env
   ```

2. **Rust-Analyzer Auto-Install**
   - Open any `.rs` file
   - rustaceanvim handles rust-analyzer automatically
   - No Mason installation needed

#### Features

- **LSP**: rust-analyzer via rustaceanvim (enhanced integration)
- **Formatting**: rustfmt (respects `rustfmt.toml`)
- **Debugging**: codelldb with Cargo integration
- **Cargo Integration**:
  - Auto-detects `Cargo.toml`
  - Debug binary from `target/debug/`
  - Run/test from Neovim
- **Advanced Features**:
  - Inlay hints (types, parameter names, chaining)
  - Macro expansion
  - Runnables/Testables/Debuggables picker
  - Hover actions

#### Keybindings

| Key          | Action                      |
| ------------ | --------------------------- |
| `<leader>rr` | Runnables (cargo run, etc.) |
| `<leader>rt` | Testables (run tests)       |
| `<leader>dr` | Debuggables                 |
| `<leader>rm` | Expand macro                |
| `K`          | Hover actions               |

---

### Go

#### Setup

1. **Install Go 1.20+**

   ```bash
   # Linux/macOS
   wget https://go.dev/dl/go1.21.5.linux-amd64.tar.gz
   sudo tar -C /usr/local -xzf go1.21.5.linux-amd64.tar.gz
   echo 'export PATH=$PATH:/usr/local/go/bin' >> ~/.bashrc

   # macOS (Homebrew)
   brew install go
   ```

2. **LSP Auto-Install**
   - Open any `.go` file
   - Mason auto-installs: `gopls`, `delve`, `gofumpt`, `goimports`

#### Features

- **LSP**: gopls with full Go support
- **Formatting**: gofumpt + goimports (auto-run on save)
- **Linting**: golangci-lint (multiple linters)
- **Debugging**: Delve (dlv)
  - Debug file/package/workspace
  - Debug tests
  - Attach to process
- **Inlay Hints**: Variable types, parameter names, composite literals

---

### C/C++

#### Setup

1. **Install Compiler**

   ```bash
   # Linux
   sudo apt install build-essential cmake

   # macOS
   xcode-select --install
   brew install cmake

   # Windows
   scoop install gcc cmake
   ```

2. **LSP Auto-Install**
   - Open any `.c`, `.cpp`, `.h`, `.hpp` file
   - Mason auto-installs: `clangd`, `clang-format`, `codelldb`

#### Features

- **LSP**: clangd with compile_commands.json support
- **Formatting**: clang-format (respects `.clang-format`)
- **Debugging**: CodeLLDB (LLDB-based)
  - Launch executable (with/without args)
  - Attach to process
  - CMake project support

---

### Lua

#### Setup

Pre-configured for Neovim development!

- **LSP**: lua_ls with Neovim API support
- **Formatting**: stylua (auto-install)
- **Features**:
  - Auto-completion for `vim.*` APIs
  - Diagnostics for undefined globals
  - Library integration (Neovim runtime files)
  - Inlay hints for function parameters

---

### Web Development

#### HTML/CSS/SCSS

- **LSP**: `html`, `cssls`, `emmet_ls`
- **Formatting**: Prettier
- **Features**:
  - Emmet abbreviation expansion
  - Tailwind CSS IntelliSense
  - Auto-close tags
  - Color preview

#### Live Server

```vim
:LiveServerStart
" Opens browser at http://localhost:5500
" Auto-reloads on file save

:LiveServerStop
```

**Note**: Requires `npm install -g live-server`

---

## 🔌 Plugin Reference

### 🎨 Colorschemes (15 Themes)

KrakenVim includes 15 carefully selected themes with a persistent picker:

| Theme               | Description                           | Default Style |
| ------------------- | ------------------------------------- | ------------- |
| **Bamboo**          | Default theme, warm multiplex variant | `multiplex`   |
| **Miasma**          | Dark, muted forest theme              | `dark`        |
| **Cyberdream**      | Futuristic cyberpunk aesthetic        | `default`     |
| **Gruvbox**         | Retro groove warm theme               | `dark`        |
| **Catppuccin**      | Soothing pastel theme                 | `mocha`       |
| **TokyoNight**      | Clean, vibrant night theme            | `night`       |
| **OneDark**         | Atom-inspired dark theme              | `dark`        |
| **Kanagawa**        | Inspired by famous painting           | `wave`        |
| **Rose Pine**       | Natural pine, foam, gold              | `main`        |
| **Nightfox**        | Highly customizable fox theme         | `nightfox`    |
| **Dracula**         | Classic dracula palette               | `default`     |
| **Nord**            | Arctic, north-bluish theme            | `default`     |
| **Everforest**      | Comfortable green forest              | `medium`      |
| **Solarized Osaka** | Modern solarized variant              | `dark`        |
| **Habamax**         | Neovim default fallback               | `dark`        |

#### Theme Picker

```vim
" Via keymap
<leader>fc

" Or via command
:FzfLua colorschemes
```

- **Live preview**: See theme before selecting
- **Persistent**: Choice saved across sessions
- **Escape to revert**: Cancel keeps current theme
- **Enter to save**: Apply and persist selection

All themes configured with:

- Transparent backgrounds
- Italic comments and keywords
- LSP semantic highlighting
- Treesitter integration
- Terminal colors

---

### 🔧 LSP & Language Support

| Plugin                 | Purpose                                  |
| ---------------------- | ---------------------------------------- |
| `nvim-lspconfig`       | LSP client configurations                |
| `mason.nvim`           | LSP/DAP/formatter package manager        |
| `mason-lspconfig.nvim` | Bridges mason and lspconfig              |
| `nvim-jdtls`           | Enhanced Java LSP with Eclipse JDTLS     |
| `rustaceanvim`         | Enhanced Rust support with rust-analyzer |
| `conform.nvim`         | Async formatting engine                  |
| `nvim-lint`            | Asynchronous linter integration          |
| `lsp_signature.nvim`   | Function signature hints while typing    |
| `fidget.nvim`          | LSP progress notifications               |
| `schemastore.nvim`     | JSON/YAML schema validation              |

**Supported Languages (Auto-Install):**

- Lua, Python, JavaScript, TypeScript, Java, Rust, Go, C, C++
- HTML, CSS, SCSS, Tailwind, Vue, Svelte, React
- JSON, YAML, TOML, Bash, Markdown

---

### 💬 Completion

| Plugin              | Purpose                              |
| ------------------- | ------------------------------------ |
| `nvim-cmp`          | Completion engine                    |
| `cmp-nvim-lsp`      | LSP completion source                |
| `cmp-buffer`        | Buffer word completion               |
| `cmp-path`          | File path completion                 |
| `cmp-emoji`         | Emoji completion :rocket:            |
| `LuaSnip`           | Snippet engine                       |
| `friendly-snippets` | Snippet collection (VSCode format)   |
| `copilot.lua`       | GitHub Copilot integration           |
| `copilot-cmp`       | Copilot source for nvim-cmp          |
| `nvim-autopairs`    | Auto-close brackets, quotes          |
| `lspkind.nvim`      | VSCode-like pictograms in completion |

**Completion Sources (Priority Order):**

1. Copilot (AI suggestions)
2. LSP (language server)
3. LuaSnip (snippets)
4. Emoji
5. Buffer (current file words)
6. Path (file paths)

---

### 🐛 Debugging (DAP)

| Plugin                  | Purpose                               |
| ----------------------- | ------------------------------------- |
| `nvim-dap`              | Debug Adapter Protocol client         |
| `nvim-dap-ui`           | Beautiful debugging UI                |
| `nvim-dap-virtual-text` | Show variable values as virtual text  |
| `mason-nvim-dap`        | Auto-install debug adapters via Mason |

**Pre-Configured Debug Adapters:**

| Language                  | Adapter            | Features                          |
| ------------------------- | ------------------ | --------------------------------- |
| **Python**                | debugpy            | File, args, Django, Flask, attach |
| **JavaScript/TypeScript** | js-debug-adapter   | Node, Jest, Mocha, Chrome         |
| **Java**                  | java-debug-adapter | File, tests, attach, hot reload   |
| **Go**                    | delve              | File, package, workspace, tests   |
| **Rust**                  | codelldb           | Cargo debug, file, attach         |
| **C/C++**                 | codelldb           | Executable, args, attach          |

**DAP UI Layouts:**

- Left sidebar: Scopes, breakpoints, stacks, watches
- Bottom panel: REPL, console output

---

### ✏️ Editor Enhancements

| Plugin                  | Purpose                                                  |
| ----------------------- | -------------------------------------------------------- |
| `nvim-treesitter`       | Syntax highlighting & code parsing (1.0 compatible)      |
| `mini.surround`         | Add/delete/replace surroundings (quotes, brackets, tags) |
| `mini.ai`               | Extended text objects (functions, classes, parameters)   |
| `mini.bracketed`        | Bracket navigation for diagnostics, buffers, files, etc. |
| `mini.move`             | Move lines/selections with Alt+hjkl                      |
| `Comment.nvim`          | Smart commenting (gcc, gbc)                              |
| `todo-comments.nvim`    | Highlight TODO, FIX, NOTE, HACK, etc.                    |
| `better-escape.nvim`    | Faster escape with jk/jj                                 |
| `neoscroll.nvim`        | Smooth scrolling animations                              |
| `indent-blankline.nvim` | Rainbow indent guides                                    |

**Text Objects (via mini.ai):**

- `if`/`af` - function inner/around
- `ic`/`ac` - class inner/around
- `ia`/`aa` - parameter inner/around
- `io`/`ao` - block/conditional/loop inner/around
- `iu`/`au` - function call inner/around (usage)

---

### 🔍 Navigation & Search

| Plugin           | Purpose                                      |
| ---------------- | -------------------------------------------- |
| `fzf-lua`        | Lightning-fast fuzzy finder (native fzf)     |
| `telescope.nvim` | Minimal - only for plugin dependencies       |
| `dressing.nvim`  | Uses fzf-lua for vim.ui.select               |
| `neo-tree.nvim`  | File explorer with Git integration           |
| `gitsigns.nvim`  | Git decorations and hunk operations          |
| `yazi.nvim`      | Terminal file manager integration            |

**fzf-lua Pickers:**

- Find files (hidden + no_ignore)
- Live grep (ripgrep)
- Buffers, recent files
- LSP symbols, references, diagnostics
- Help tags, keymaps
- Git branches, commits, status
- Colorscheme picker (with persistence)

---

### 🎨 UI Components

| Plugin              | Purpose                                      |
| ------------------- | -------------------------------------------- |
| `snacks.nvim`       | Dashboard, terminal, notifications, and more |
| `lualine.nvim`      | Statusline with mode, Git, diagnostics, LSP  |
| `bufferline.nvim`   | Buffer tabs with LSP diagnostics             |
| `noice.nvim`        | Modern UI for messages, cmdline, popupmenu   |
| `nvim-notify`       | Fancy notification manager                   |
| `dressing.nvim`     | Improved vim.ui.select and vim.ui.input      |
| `nvim-web-devicons` | File icons and colors                        |
| `which-key.nvim`    | Keybinding hints and documentation           |

**Dashboard Actions:**

- Find file
- New file
- Recent files
- Find text
- Config
- **Cycle Image** (cycle through image headers)
- Lazy plugin manager
- Quit

---

### 🛠️ Tools

| Plugin             | Purpose                                                 |
| ------------------ | ------------------------------------------------------- |
| `toggleterm.nvim`  | Persistent terminal windows (float/horizontal/vertical) |
| `lazygit.nvim`     | LazyGit TUI integration                                 |
| `compiler.nvim`    | Multi-language build system                             |
| `overseer.nvim`    | Task runner for builds/tests                            |
| `live-server.nvim` | Live HTML/CSS/JS preview server                         |
| `trouble.nvim`     | Pretty diagnostics, quickfix, location list             |

---

### 🎯 Extras

| Plugin                  | Purpose                                            |
| ----------------------- | -------------------------------------------------- |
| `presence.nvim`         | Discord Rich Presence (show current file/language) |
| `pomo.nvim`             | Pomodoro timer with notifications                  |
| `typr.nvim`             | Typing practice game                               |
| `obsidian.nvim`         | Note-taking with Obsidian vaults                   |
| `markdown-preview.nvim` | Live Markdown preview in browser                   |
| `render-markdown.nvim`  | Beautiful inline Markdown rendering                |

---

## ⌨️ Keybindings

**Leader Key:** `Space`
**Local Leader:** `,`

### General

| Key                      | Mode | Action                                |
| ------------------------ | ---- | ------------------------------------- |
| `<C-h/j/k/l>`            | N    | Navigate windows                      |
| `<C-Up/Down/Left/Right>` | N    | Resize windows                        |
| `<C-s>`                  | N, I | Save file                             |
| `<C-q>`                  | N    | Quit                                  |
| `jk` / `jj`              | I    | Escape to normal mode (better-escape) |
| `gcc`                    | N    | Comment line                          |
| `gc`                     | V    | Comment selection                     |
| `<M-j/k>`                | N, V | Move line/selection down/up           |
| `<M-h/l>`                | N, V | Move line/selection left/right        |
| `<leader>h`              | N    | Home (Dashboard)                      |

---

### Dashboard (`<leader>h`, `<leader>A`)

| Key          | Action                 |
| ------------ | ---------------------- |
| `<leader>h`  | Open dashboard         |
| `<leader>An` | Cycle to next image    |
| `<leader>Ap` | Cycle to prev image    |
| `<leader>Ar` | Jump to random image   |
| `<leader>Ai` | Show current image info|

---

### File Navigation (`<leader>f`)

| Key                | Action                     |
| ------------------ | -------------------------- |
| `<leader>ff`       | Find files                 |
| `<leader>fF`       | Find all files (no ignore) |
| `<leader>fg`       | Live grep                  |
| `<leader>fb`       | Buffers                    |
| `<leader>fh`       | Help tags                  |
| `<leader>fo`       | Recent files (oldfiles)    |
| `<leader>fr`       | Registers                  |
| `<leader>fk`       | Keymaps                    |
| `<leader>fd`       | Document diagnostics       |
| `<leader>fD`       | Workspace diagnostics      |
| `<leader>fs`       | Document symbols           |
| `<leader>fw`       | Grep word under cursor     |
| `<leader>fW`       | Grep WORD under cursor     |
| `<leader>fc`       | Colorscheme picker         |
| `<leader>fC`       | Commands                   |
| `<leader>fm`       | Marks                      |
| `<leader>fT`       | Find TODOs (Trouble)       |
| `<leader><leader>` | Quick buffer switcher      |
| `<leader>/`        | Search in current buffer   |
| `<leader>sr`       | Resume last search         |

---

### LSP (`<leader>l`, `g*`)

#### Navigation

| Key     | Action                      |
| ------- | --------------------------- |
| `gd`    | Go to definition            |
| `gD`    | Go to declaration           |
| `gr`    | Go to references (fzf-lua)  |
| `gi`    | Go to implementation        |
| `gy`    | Go to type definition       |
| `K`     | Hover documentation         |
| `<C-k>` | Signature help              |

#### Actions

| Key          | Action                   |
| ------------ | ------------------------ |
| `<leader>la` | Code action              |
| `<leader>lr` | Rename symbol            |
| `<leader>lf` | Format buffer            |
| `<leader>ld` | Line diagnostics (float) |
| `<leader>lh` | Signature help           |
| `<leader>li` | LSP Info                 |
| `<leader>lI` | Mason Info               |
| `<leader>lR` | References (fzf-lua)     |
| `<leader>ls` | Document symbols         |
| `<leader>lS` | Workspace symbols        |

#### Diagnostics

| Key  | Action              |
| ---- | ------------------- |
| `]d` | Next diagnostic     |
| `[d` | Previous diagnostic |

#### Toggles

| Key          | Action             |
| ------------ | ------------------ |
| `<leader>uh` | Toggle inlay hints |

---

### Debugging (`<leader>d`, Function Keys)

#### Breakpoints

| Key          | Action                 |
| ------------ | ---------------------- |
| `<leader>db` | Toggle breakpoint      |
| `<F9>`       | Toggle breakpoint      |
| `<leader>dB` | Conditional breakpoint |
| `<leader>dL` | Log point              |

#### Execution Control

| Key          | Action                 |
| ------------ | ---------------------- |
| `<leader>dc` | Continue               |
| `<F5>`       | Continue               |
| `<leader>di` | Step into              |
| `<F11>`      | Step into              |
| `<leader>do` | Step over              |
| `<F10>`      | Step over              |
| `<leader>dO` | Step out               |
| `<S-F11>`    | Step out               |
| `<leader>dC` | Run to cursor          |
| `<leader>dp` | Pause                  |
| `<leader>dt` | Terminate              |
| `<leader>dl` | Run last configuration |

#### UI & Info

| Key          | Action                          |
| ------------ | ------------------------------- |
| `<leader>du` | Toggle DAP UI                   |
| `<leader>de` | Eval expression (normal/visual) |
| `<leader>dr` | Toggle REPL                     |
| `<leader>ds` | Session info                    |
| `<leader>dw` | Widgets                         |

---

### Git (`<leader>g`)

#### Hunks

| Key           | Action            |
| ------------- | ----------------- |
| `]h`          | Next hunk         |
| `[h`          | Previous hunk     |
| `<leader>ghs` | Stage hunk        |
| `<leader>ghr` | Reset hunk        |
| `<leader>ghS` | Stage buffer      |
| `<leader>ghR` | Reset buffer      |
| `<leader>ghu` | Undo stage hunk   |
| `<leader>ghp` | Preview hunk      |
| `<leader>ghb` | Blame line (full) |
| `<leader>ghd` | Diff this         |
| `<leader>ghD` | Diff this ~       |

#### Toggles

| Key           | Action            |
| ------------- | ----------------- |
| `<leader>gtb` | Toggle line blame |
| `<leader>gtd` | Toggle deleted    |

#### Tools

| Key          | Action  |
| ------------ | ------- |
| `<leader>gg` | LazyGit |

#### Text Objects

| Key  | Mode | Action              |
| ---- | ---- | ------------------- |
| `ih` | O, X | Select hunk (inner) |

---

### Buffers (`<leader>b`)

| Key          | Action                   |
| ------------ | ------------------------ |
| `<S-h>`      | Previous buffer          |
| `<S-l>`      | Next buffer              |
| `<leader>bp` | Pin buffer               |
| `<leader>bP` | Close non-pinned buffers |
| `<leader>bo` | Close other buffers      |
| `<leader>bd` | Close current buffer     |

---

### Explorer

| Key          | Action                    |
| ------------ | ------------------------- |
| `<leader>e`  | Toggle Neo-tree           |
| `<leader>o`  | Toggle Neo-tree focus     |
| `<leader>-`  | Open Yazi at current file |
| `<leader>cw` | Open Yazi in cwd          |
| `<C-Up>`     | Resume last Yazi session  |

---

### Code Actions (`<leader>c`)

| Key          | Action                  |
| ------------ | ----------------------- |
| `<leader>ca` | LSP code action         |
| `<F6>`       | Open compiler           |
| `<S-F6>`     | Toggle compiler results |

---

### Terminal (`<leader>t`, `F7`)

| Key          | Action                 |
| ------------ | ---------------------- |
| `<F7>`       | Toggle terminal        |
| `<leader>tf` | Float terminal         |
| `<leader>th` | Horizontal terminal    |
| `<leader>tv` | Vertical terminal      |
| `<leader>tp` | Start Pomodoro (25m)   |
| `<leader>tb` | Start break (5m)       |
| `<leader>ts` | Start Pomodoro session |

---

### UI Toggles (`<leader>u`)

| Key          | Action                  |
| ------------ | ----------------------- |
| `<leader>uh` | Toggle inlay hints      |
| `<leader>un` | Toggle line numbers     |
| `<leader>ur` | Toggle relative numbers |
| `<leader>uw` | Toggle word wrap        |
| `<leader>us` | Toggle spell check      |

---

### Java Specific (`<leader>j`)

_Only available in Java files_

| Key          | Mode | Action                |
| ------------ | ---- | --------------------- |
| `<leader>jo` | N    | Organize imports      |
| `<leader>jv` | N, V | Extract variable      |
| `<leader>jc` | N, V | Extract constant      |
| `<leader>jm` | V    | Extract method        |
| `<leader>jt` | N    | Test class            |
| `<leader>jn` | N    | Test nearest method   |
| `<leader>ju` | N    | Update project config |
| `<leader>jr` | N    | Compile & run         |

---

### Rust Specific (`<leader>r`)

_Only available in Rust files_

| Key          | Action                            |
| ------------ | --------------------------------- |
| `<leader>rr` | Runnables                         |
| `<leader>rt` | Testables                         |
| `<leader>dr` | Debuggables                       |
| `<leader>rm` | Expand macro                      |
| `K`          | Hover actions (enhanced for Rust) |

---

### Markdown (`<leader>m`, `<leader>O`)

| Key          | Action                  |
| ------------ | ----------------------- |
| `<leader>mp` | Toggle Markdown preview |
| `<leader>On` | New Obsidian note       |
| `<leader>Oo` | Open in Obsidian        |
| `<leader>Os` | Search Obsidian         |
| `<leader>Oq` | Quick switch            |
| `<leader>Ob` | Show backlinks          |
| `<leader>Od` | Daily note              |

---

### Trouble (`<leader>x`)

| Key          | Action                |
| ------------ | --------------------- |
| `<leader>xx` | Diagnostics (project) |
| `<leader>xX` | Diagnostics (buffer)  |
| `<leader>xl` | Location list         |
| `<leader>xq` | Quickfix list         |
| `<leader>xt` | Todo list             |
| `<leader>xT` | Todo/Fix/Fixme list   |

---

### Text Objects (mini.ai)

#### Functions

| Key  | Mode | Action          |
| ---- | ---- | --------------- |
| `if` | O, X | Inner function  |
| `af` | O, X | Around function |

#### Classes

| Key  | Mode | Action       |
| ---- | ---- | ------------ |
| `ic` | O, X | Inner class  |
| `ac` | O, X | Around class |

#### Parameters

| Key  | Mode | Action                    |
| ---- | ---- | ------------------------- |
| `ia` | O, X | Inner parameter/argument  |
| `aa` | O, X | Around parameter/argument |

#### Blocks

| Key  | Mode | Action                        |
| ---- | ---- | ----------------------------- |
| `io` | O, X | Inner block/conditional/loop  |
| `ao` | O, X | Around block/conditional/loop |

#### Function Calls

| Key  | Mode | Action                       |
| ---- | ---- | ---------------------------- |
| `iu` | O, X | Inner function call (usage)  |
| `au` | O, X | Around function call (usage) |

#### Others

| Key  | Mode | Action                |
| ---- | ---- | --------------------- |
| `it` | O, X | Inner tag (HTML/XML)  |
| `at` | O, X | Around tag (HTML/XML) |
| `id` | O, X | Digits                |
| `ie` | O, X | Word with case        |

---

### Surroundings (mini.surround)

| Key   | Mode | Action                   |
| ----- | ---- | ------------------------ |
| `gsa` | N, V | Add surrounding          |
| `gsd` | N    | Delete surrounding       |
| `gsr` | N    | Replace surrounding      |
| `gsf` | N    | Find surrounding (right) |
| `gsF` | N    | Find surrounding (left)  |
| `gsh` | N    | Highlight surrounding    |
| `gsn` | N    | Update n_lines           |

**Examples:**

- `gsaiw"` - Surround word with quotes
- `gsd"` - Delete quotes
- `gsr"'` - Replace quotes with single quotes

---

### Navigation Brackets (mini.bracketed)

| Key         | Action                           |
| ----------- | -------------------------------- |
| `]b` / `[b` | Next/Previous buffer             |
| `]c` / `[c` | Next/Previous comment            |
| `]x` / `[x` | Next/Previous conflict marker    |
| `]d` / `[d` | Next/Previous diagnostic         |
| `]f` / `[f` | Next/Previous file               |
| `]i` / `[i` | Next/Previous indent change      |
| `]j` / `[j` | Next/Previous jump               |
| `]l` / `[l` | Next/Previous location list item |
| `]o` / `[o` | Next/Previous oldfile            |
| `]q` / `[q` | Next/Previous quickfix item      |
| `]t` / `[t` | Next/Previous treesitter node    |
| `]u` / `[u` | Next/Previous undo state         |
| `]w` / `[w` | Next/Previous window             |
| `]y` / `[y` | Next/Previous yank               |

---

### Todo Comments

| Key  | Action                |
| ---- | --------------------- |
| `]t` | Next todo comment     |
| `[t` | Previous todo comment |

**Recognized Keywords:**

- `TODO:` - Tasks to complete
- `FIX:` / `FIXME:` - Bugs to fix
- `HACK:` - Temporary workarounds
- `WARN:` / `WARNING:` - Warnings
- `PERF:` / `PERFORMANCE:` - Performance improvements
- `NOTE:` - Notes and comments

---

### Miscellaneous

| Key          | Action                 |
| ------------ | ---------------------- |
| `<leader>ty` | Typing practice (Typr) |
| `<Esc>`      | Clear search highlight |
| `<C-c>`      | Close floating windows |

---

## 🎨 Themes

### Theme Picker

KrakenVim includes a **persistent colorscheme picker**:

```vim
" Via keymap (recommended)
<leader>fc

" Or via command
:FzfLua colorschemes
```

**Features:**

- **Live Preview**: See theme changes in real-time
- **Persistent Selection**: Choice saved to `~/.local/share/nvim/colorscheme.txt`
- **Revert on Cancel**: `<Esc>` returns to original theme
- **Apply on Enter**: `<CR>` saves and persists selection

### Available Themes

1. **Bamboo** (Default) - Warm, comfortable multiplex variant
2. **Miasma** - Dark muted forest with subtle contrast
3. **Cyberdream** - Futuristic neon cyberpunk
4. **Gruvbox** - Retro groove with warm palette
5. **Catppuccin** - Soothing pastel mocha
6. **TokyoNight** - Clean Tokyo night cityscape
7. **OneDark** - Atom editor inspired
8. **Kanagawa** - Traditional Japanese painting
9. **Rose Pine** - Natural pine and foam
10. **Nightfox** - Arctic fox theme family
11. **Dracula** - Classic vampire palette
12. **Nord** - Arctic north bluish
13. **Everforest** - Comfortable forest green
14. **Solarized Osaka** - Modern solarized take
15. **Habamax** - Neovim default fallback

### Theme Configuration

All themes configured with:

- ✨ Transparent backgrounds (terminal background shows through)
- 💬 Italic comments and keywords
- 🎨 LSP semantic token highlighting
- 🌳 Full Treesitter integration
- 🎯 Terminal color support
- 🔍 fzf-lua borderless pickers

### Manual Theme Change

```lua
-- In Neovim
:colorscheme gruvbox

-- Or via Lua
:lua require("config.colorscheme").apply_colorscheme("catppuccin")
```

### Add Custom Theme

1. Add plugin to `lua/plugins/colorscheme.lua`:

   ```lua
   {
     "author/theme-name",
     lazy = false,
     priority = 1000,
     opts = {
       transparent = true,
       -- theme options
     },
   }
   ```

2. Restart Neovim
3. Select via `<leader>fc` or `:FzfLua colorschemes`

---

## 🎨 Dashboard Headers

KrakenVim includes a **custom header cycling system** for the Snacks dashboard, allowing you to personalize your startup screen with high-quality images or ASCII art designs.

### Image Dashboard (Default)

The default mode uses `chafa` to render high-quality images directly in your terminal.

- **Images Location**: `~/.config/nvim/img/`
- **Supported Formats**: PNG, JPG, JPEG, GIF
- **Resolution**: Optimized for 80x20 terminal grid with full color support

### ASCII Headers Mode

Alternatively, you can use traditional ASCII art headers. To switch to ASCII mode, edit `lua/plugins/ui.lua` and set `header_mode = "ascii"`.

Headers are organized in categories under `~/.config/nvim/ascii/headers/`:

#### Anime Category (8 headers)

High-quality ANSI color artwork:

- **Abstract Portrait** - Colorful abstract face design
- **Black Cat** - Minimalist black cat silhouette
- **Blue Bubblegum** - Anime character blowing bubblegum
- **Calm Eyes** - Serene character portrait
- **Cat Girl** - Playful neko character
- **Color Eyes** - Vibrant eye-focused portrait
- **Girl Bandaged Eyes** - Mysterious bandaged character
- **Red JPA** - Red-themed Japanese art

#### Logos Category (2 headers)

- **KrakenVim** - Custom Kraken logo
- **Neovim Official** - Standard Neovim logo

### Header Cycling

Navigate through images/headers with these keybindings:

| Key          | Action                 |
| ------------ | ---------------------- |
| `<leader>h`  | Open dashboard         |
| `<leader>An` | Cycle to next header   |
| `<leader>Ap` | Cycle to previous header|
| `<leader>Ar` | Jump to random header  |
| `<leader>Ai` | Show current header info|

Or use the **"Cycle Image"** button (press `i`) directly on the dashboard.

### Features

- ✅ **High-Resolution Graphics**: Uses `chafa` symbols for detailed terminal rendering
- ✅ **Persistent State**: Remembers your last selected image/header across Neovim sessions
- ✅ **ANSI Color Support**: Full-color support for both images and ASCII art
- ✅ **On-Demand Loading**: Only the current header is loaded into memory

### Creating Custom ASCII Headers

KrakenVim includes a script to convert your images to ASCII art for the ASCII mode:

#### Requirements

```bash
# Install libcaca for image conversion
# Ubuntu/Debian: sudo apt install caca-utils
# Arch: sudo pacman -S libcaca
```

#### Usage

```bash
# Basic usage (creates 48x24 ASCII with colors)
./scripts/img2ascii.sh path/to/image.png my_header_name
```

The script will generate a Lua file at `ascii/headers/custom/my_header_name.lua`.

### Troubleshooting Headers

#### Graphics Not Showing Correctly

- Ensure `chafa` is installed (`chafa --version`)
- Check that your terminal supports 24-bit color (`echo $COLORTERM`)
- If images look broken, try reducing your terminal font size or increasing window size

#### Custom Image Not Appearing

- Place your images in the `~/.config/nvim/img/` directory
- Restart Neovim or run `:CycleHeader` to refresh the list
- Ensure the file extension is supported (.jpg, .png, .gif)

---

## 🔧 Customization

### File Structure

```
~/.config/nvim/
├── init.lua                 # Entry point
├── lua/
│   ├── config/
│   │   ├── options.lua      # Neovim options
│   │   ├── keymaps.lua      # Global keymaps
│   │   ├── autocmds.lua     # Autocommands
│   │   └── colorscheme.lua  # Theme persistence logic
│   └── plugins/
│       ├── colorscheme.lua  # Theme plugins
│       ├── completion.lua   # nvim-cmp & snippets
│       ├── dap.lua          # Debugging configs
│       ├── editor.lua       # Editor enhancements
│       ├── lsp.lua          # LSP configurations
│       ├── tools.lua        # Terminal, git, build tools
│       ├── ui.lua           # Statusline, dashboard, etc.
│       └── extras.lua       # Discord, Pomodoro, etc.
└── ftplugin/
    └── java.lua             # Java-specific setup
```

### Adding Plugins

Create a new file in `lua/plugins/` or add to existing category:

```lua
-- lua/plugins/my-plugins.lua
return {
  {
    "author/plugin-name",
    event = "VeryLazy",  -- or cmd, keys, ft, etc.
    opts = {
      -- plugin options
    },
    config = function(_, opts)
      require("plugin-name").setup(opts)
    end,
  },
}
```

Restart Neovim and run `:Lazy` to install.

### Modifying Keymaps

Edit `lua/config/keymaps.lua`:

```lua
-- Add custom keymaps
vim.keymap.set("n", "<leader>cc", ":MyCustomCommand<CR>", { desc = "My Custom Action" })
```

Or use `which-key` for grouped keymaps in plugin configs:

```lua
require("which-key").add({
  { "<leader>m", group = "My Group" },
  { "<leader>ma", ":MyAction<CR>", desc = "My Action" },
})
```

### Adjusting LSP Settings

Edit `lua/plugins/lsp.lua` in the `handlers` section:

```lua
["lua_ls"] = function()
  lspconfig.lua_ls.setup({
    capabilities = capabilities,
    on_attach = on_attach,
    settings = {
      Lua = {
        -- Customize Lua LSP settings
        diagnostics = {
          globals = { "vim", "my_global" }
        },
      },
    },
  })
end,
```

### Language-Specific Configs

Create `ftplugin/<language>.lua`:

```lua
-- ftplugin/python.lua
vim.opt_local.tabstop = 4
vim.opt_local.shiftwidth = 4

vim.keymap.set("n", "<leader>pr", ":!python %<CR>", { buffer = true, desc = "Run Python" })
```

### Override Plugin Settings

Modify existing plugin config in `lua/plugins/<category>.lua`:

```lua
{
  "ibhagwan/fzf-lua",
  opts = {
    winopts = {
      -- Override window options
      height = 0.9,
      width = 0.9,
    },
  },
},
```

---

## 🔧 Troubleshooting

### fzf-lua Not Working

**Issue**: fzf-lua commands fail or show no results

**Solution**:

1. Ensure `fzf` is installed:
   ```bash
   # Arch
   sudo pacman -S fzf

   # Ubuntu/Debian
   sudo apt install fzf

   # macOS
   brew install fzf
   ```

2. Ensure `ripgrep` and `fd` are installed for grep and file finding

3. Check fzf-lua health:
   ```vim
   :checkhealth fzf-lua
   ```

### Mason Installation Failures

**Issue**: LSP servers fail to install

**Solution**:

```vim
:Mason
" Press 'g?' for help
" Press 'i' to install
" Press 'X' to uninstall/reinstall

" Check logs
:MasonLog
```

**Common Fixes:**

```bash
# Install build dependencies
# Ubuntu/Debian
sudo apt install build-essential

# Arch
sudo pacman -S base-devel

# macOS
xcode-select --install
```

### LSP Not Starting

**Issue**: No LSP functionality in supported language

**Check**:

```vim
:LspInfo
:checkhealth lsp
```

**Solutions**:

- Ensure language file is saved (LSP attaches on BufRead)
- Check Mason: `:Mason` and verify server installed
- Restart LSP: `:LspRestart`
- Check root directory detection (needs `.git`, `package.json`, etc.)

### DAP Not Working

**Issue**: Debugging doesn't start

**Check**:

```vim
:checkhealth dap
```

**Solutions**:

- Verify adapter installed: `:Mason`
- For Python: Check virtual environment activated
- For Java: Ensure JDK installed and in PATH
- Check `:DapShowLog` for errors

### Font Icons Not Showing

**Issue**: Boxes/squares instead of icons

**Solution**:

1. Install a [Nerd Font](https://www.nerdfonts.com/)
2. Set in terminal emulator settings
3. Restart terminal
4. Verify: `echo -e "\ue0b0 \ue0b2"` should show triangle icons

### Performance Issues

**Issue**: Slow startup or laggy editing

**Solutions**:

1. **Profile Startup**:

   ```bash
   nvim --startuptime startup.log
   ```

2. **Disable Unused Plugins**:

   - Comment out in `lua/plugins/` files
   - Or set `enabled = false` in plugin spec

3. **Reduce Treesitter Parsers**:
   Edit `lua/plugins/editor.lua`:

   ```lua
   local parsers = {
     "lua", "python", "javascript"  -- Only your used languages
   }
   ```

4. **Check Health**:
   ```vim
   :checkhealth
   ```

### Copilot Not Working

**Issue**: No Copilot suggestions

**Setup**:

```vim
:Copilot auth
" Follow GitHub authentication flow
:Copilot status
```

### Theme Not Persisting

**Issue**: Theme resets on restart

**Check**:

```bash
cat ~/.local/share/nvim/colorscheme.txt
# Should show saved theme name
```

**Fix**:

```vim
" Use the persistent colorscheme picker
<leader>fc
" Or
:FzfLua colorschemes
" Select theme and press Enter (not Escape)
```

---

## 🤝 Contributing

Contributions are welcome! Here's how:

### Reporting Bugs

1. Check existing [Issues](https://github.com/lxrdxe7o/KrakenVim/issues)
2. Create new issue with:
   - Neovim version (`:version`)
   - Operating system
   - Steps to reproduce
   - Expected vs actual behavior
   - Relevant logs (`:checkhealth`, `:LspInfo`, etc.)

### Suggesting Features

Open an issue with `[Feature Request]` tag:

- Clear description of feature
- Use case / motivation
- Example implementation (if applicable)

### Pull Requests

1. Fork the repository
2. Create feature branch: `git checkout -b feature/amazing-feature`
3. Make changes following existing code style
4. Test thoroughly
5. Commit: `git commit -m 'Add amazing feature'`
6. Push: `git push origin feature/amazing-feature`
7. Open Pull Request with description

### Code Style

- **Lua**: Follow existing formatting
- **Comments**: Explain complex logic
- **Keymaps**: Add `desc` for which-key
- **Plugins**: Use lazy loading when possible

---

## 📄 License

This project is licensed under the **MIT License**.

```
MIT License

Copyright (c) 2024 lxrdxe7o

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

<div align="center">

![KrakenVim Footer](assets/footer.svg)

**KrakenVim** - Dive deep into productivity

[![GitHub Stars](https://img.shields.io/github/stars/lxrdxe7o/KrakenVim?style=social)](https://github.com/lxrdxe7o/KrakenVim)
[![GitHub Forks](https://img.shields.io/github/forks/lxrdxe7o/KrakenVim?style=social)](https://github.com/lxrdxe7o/KrakenVim/fork)

Made with ❤️ and Lua by [lxrdxe7o](https://github.com/lxrdxe7o)

</div>
