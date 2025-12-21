**Project:** dimparens.nvim
**Version:** 0.1.0
**Status:** Implemented
**Author:** opencode (Architect Agent)
**Date:** 2025-12-19
**Last Updated:** 2025-12-20

## 1. System Overview
`dimparens.nvim` is a Lua-based Neovim plugin that uses Treesitter queries and extmarks to apply a dimmed highlight to structural delimiters (parentheses, brackets, braces).

## 2. Architectural Principles
- **Minimalism**: Small footprint, no external dependencies beyond Neovim's built-in APIs.
- **Performance**: Uses extmarks for efficient, buffer-local highlighting.
- **Transparency**: Easily toggleable and fully configurable.

## 3. System Architecture
```mermaid
graph TD
    A[init.lua] --> B[config.lua]
    A --> C[highlight.lua]
    A --> D[Treesitter Query Engine]
    C --> E[Neovim API: nvim_set_hl]
    A --> F[Neovim API: nvim_buf_set_extmark]
    D --> G[Language Parsers]
```

## 4. Component Details

### `init.lua` (Orchestrator)
- **Responsibilities**:
  - Plugin setup and configuration
  - Autocommand registration (`FileType`, `BufEnter`, `BufWinEnter`)
  - User command registration (`DimParensToggle`, `DimParensStatus`)
  - Extmark management via namespace `dimparens`
- **Key Functions**:
  - `M.setup(opts)`: Initialize plugin with user options
  - `M.apply_dimming(bufnr, ft)`: Apply extmarks to buffer
  - `M.toggle()`: Enable/disable dimming globally

### `config.lua` (Configuration)
- **Responsibilities**:
  - Store default options
  - Merge user options with defaults
- **Default Options**:
  - `dim_weight = 0.5` (blend factor: 0 = background, 1 = foreground)
  - `highlight_group = "DimParens"`
  - `languages = { "lua", "scheme", "lisp", "python", "javascript", "typescript" }`

### `highlight.lua` (Color Management)
- **Responsibilities**:
  - Extract colors from `Normal` highlight group
  - Blend foreground toward background based on `dim_weight`
  - Create `DimParens` highlight group
  - Warn if `termguicolors` is not enabled

## 5. Technology Stack
- **Language**: Lua 5.1 / LuaJIT
- **APIs**: 
  - `vim.api` (highlights, extmarks, autocommands)
  - `vim.treesitter` (parsing, queries)
  - `vim.bo` / `vim.o` (buffer/global options)

## 6. Key Design Decisions

### Decision 1: Extmarks over Treesitter Query Files
- **Context**: Initially tried using `queries/<lang>/highlights.scm` files.
- **Decision**: Use runtime Treesitter queries with `nvim_buf_set_extmark`.
- **Rationale**: More reliable, works with lazy loading, explicit control over priority.

### Decision 2: High Priority Extmarks
- **Context**: Default Treesitter highlights have priority ~100.
- **Decision**: Use `priority = 200` for dimparens extmarks.
- **Rationale**: Ensures our dimmed highlights override default syntax highlighting.

### Decision 3: Color Blending
- **Context**: Simply using `Comment` color was sometimes too subtle or too harsh.
- **Decision**: Implement RGB blending between `Normal.fg` and `Normal.bg`.
- **Rationale**: Gives users fine-grained control via `dim_weight` option.

### Decision 4: Immediate Application on Setup
- **Context**: With `lazy.nvim`'s `event = "VeryLazy"`, the `FileType` event fires before plugin loads.
- **Decision**: Loop through all loaded buffers in `setup()` and apply dimming immediately.
- **Rationale**: Fixes race condition where initial buffer wouldn't get dimmed.

## 7. Data Flow
```
1. User calls require("dimparens").setup(opts)
2. config.lua merges opts with defaults
3. highlight.lua creates DimParens highlight group with blended color
4. init.lua registers autocommands for future buffers
5. init.lua loops through existing buffers and applies dimming
6. For each buffer:
   a. Get Treesitter parser for language
   b. Parse query: ["(" ")" "[" "]" "{" "}"] @DimParens
   c. Iterate captures and create extmarks
```

## 8. File Structure
```
dimparens.nvim/
├── lua/
│   └── dimparens/
│       ├── init.lua      # Main entry point
│       ├── config.lua    # Configuration management
│       └── highlight.lua # Color calculation
├── docs/
│   ├── soil/
│   │   ├── prd/          # Product requirements
│   │   └── arch/         # Architecture (this file)
│   └── growth/
│       └── stories/      # Implementation stories
├── metabolism/
│   └── summaries/        # Session summaries
└── README.md
```

## 9. Development Standards
- Follow `stylua` formatting
- Namespace all module functions under `M`
- Use `pcall` for error handling on external APIs
- Prefix internal functions with `local`
