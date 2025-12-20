**Project:** dimparens.nvim
**Version:** 0.1.0
**Status:** Approved
**Author:** opencode (Architect Agent)
**Date:** 2025-12-19

## 1. System Overview
`dimparens.nvim` is a Lua-based Neovim plugin that leverages Treesitter queries to apply a specific highlight group to structural delimiters.

## 2. Architectural Principles
- **Minimalism**: Small footprint, no unnecessary dependencies.
- **Performance**: Use Neovim's `vim.treesitter.query.add_directive` or standard namespace highlighting.
- **Transparency**: Easily toggleable and configurable.

## 3. System Architecture
```mermaid
graph TD
    A[init.lua] --> B[config.lua]
    A --> C[highlight.lua]
    A --> D[query.lua]
    C --> E[Neovim API: nvim_set_hl]
    D --> F[Treesitter Engines]
```

## 4. Component Details
- **`init.lua`**: Orchestrates setup, autocommands, and user commands.
- **`config.lua`**: Merges user options with defaults.
- **`highlight.lua`**: Logic for extracting colors and defining the `DimParens` highlight group.
- **`query.lua`**: Interface for loading and applying Treesitter queries.

## 5. Technology Stack
- **Language**: Lua 5.1
- **API**: Neovim Lua API (`vim.api`, `vim.treesitter`)

## 6. Key Design Decisions
- **Decision**: Use `vim.api.nvim_set_hl` with a priority higher than syntax but lower than search.
- **Decision**: Leverage `queries/` directory for language-specific Treesitter captures.

## 7. Development Standards
- Follow `stylua` formatting.
- Namespace all functions under `M`.
