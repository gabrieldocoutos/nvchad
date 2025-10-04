# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

This is a **NvChad v2.5** configuration repository. NvChad is a Neovim configuration framework that acts as a plugin, providing a structured way to customize Neovim with lazy-loading and modern plugins.

## Architecture

### Core Structure

This repository follows NvChad's modular architecture:

```
init.lua                    # Entry point: bootstraps lazy.nvim, loads NvChad plugin, and imports user configs
lua/
  ├── chadrc.lua           # NvChad-specific settings (theme, UI customization)
  ├── options.lua          # Vim options (extends nvchad.options)
  ├── mappings.lua         # Key mappings (extends nvchad.mappings)
  ├── autocmds.lua         # Autocommands (extends nvchad.autocmds)
  ├── configs/
  │   ├── lazy.lua         # Lazy.nvim configuration
  │   ├── lspconfig.lua    # LSP server configurations
  │   └── conform.lua      # Formatter configurations (conform.nvim)
  └── plugins/
      └── init.lua         # Plugin specifications (lazy.nvim)
```

### Plugin System

- **Plugin Manager**: `lazy.nvim` with lazy-loading enabled by default
- **NvChad Integration**: NvChad is imported as a plugin (`import = "nvchad.plugins"`)
- **User Plugins**: Defined in `lua/plugins/init.lua`

### Key Architectural Principles

1. **Extends, Not Replaces**: All user configs extend NvChad defaults
   - `require "nvchad.options"` is called first, then custom options
   - Same pattern for mappings, autocmds

2. **Event-Driven Loading**: Plugins load on specific events
   - `conform.nvim`: Loads on `BufWritePre` for format-on-save
   - Most plugins: `lazy = true` by default (from lazy.lua)

3. **Separation of Concerns**:
   - `chadrc.lua`: NvChad framework settings only
   - `configs/`: Plugin-specific configurations
   - `plugins/init.lua`: Plugin declarations and lazy specs

## LSP & Formatting Setup

### LSP Configuration (`lua/configs/lspconfig.lua`)

- **Enabled Servers**: `html`, `cssls`, `eslint`, `ts_ls` (TypeScript/JavaScript)
- **ESLint**: Configured with code actions on save enabled
- **TypeScript**: `ts_ls` has formatting disabled (delegated to Prettier)

### Formatting (`lua/configs/conform.lua`)

Format-on-save is enabled with the following pipeline:

- **JavaScript/TypeScript**: `prettier` → `eslint_d` (format then lint/fix)
- **Lua**: `stylua`
- **Other**: `prettier` for CSS, HTML, JSON, Markdown
- **Timeout**: 3000ms (increased from default to prevent timeouts)

**Important**: The `eslint_d` daemon must be running. If you encounter timeouts, restart it:
```bash
eslint_d restart
```

## Current Theme & UI

- **Theme**: `chadracula` (set in `lua/chadrc.lua`)
- **Line Numbers**: Absolute + relative numbers enabled (`lua/options.lua`)
- **Status Line**: NvChad's default statusline

## Custom Key Mappings

Defined in `lua/mappings.lua`:
- `;` → `:` (enter command mode in normal mode)
- `jk` → `<ESC>` (exit insert mode)

## Development Notes

### Adding New Plugins

1. Add plugin spec to `lua/plugins/init.lua`
2. If the plugin requires configuration, create a file in `lua/configs/`
3. Reference the config in the plugin spec: `opts = require "configs.yourconfig"`

### Adding LSP Servers

1. Add server name to the `servers` table in `lua/configs/lspconfig.lua`
2. If custom setup is needed, use `lspconfig.servername.setup { ... }`

### Modifying Formatters

Edit `lua/configs/conform.lua`:
- Add filetypes to `formatters_by_ft`
- Formatters run in array order (e.g., prettier before eslint_d)
- Adjust `timeout_ms` if formatters are slow

### Performance Optimization

`lua/configs/lazy.lua` disables many default Neovim plugins for faster startup:
- netrw, gzip, tar, zip, tutor, etc.
- If you need any disabled plugin, remove it from the `disabled_plugins` list
