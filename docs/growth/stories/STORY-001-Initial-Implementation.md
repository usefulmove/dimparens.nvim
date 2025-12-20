**Status:** Completed
**Epic:** dimparens.nvim PRD
**PRD Reference:** FR1, FR2, FR5
**Assigned Agent:** Coding Agent
**Date Created:** 2025-12-19
**Target Completion:** 2025-12-19

## 1. Context & Background
This story covers the initial setup of the plugin, including the configuration module, the color calculation logic, and the basic Treesitter query mechanism.

## 2. Acceptance Criteria (Definition of Done)
- [x] Project structure initialized.
- [x] `config.lua` handles default settings.
- [x] `highlight.lua` successfully calculates a dimmed color.
- [x] `init.lua` sets up autocommands to apply dimming on buffer load.
- [x] Treesitter query for at least one language (e.g., Lua) is functional.

## 3. Technical Implementation
- Created `lua/dimparens/config.lua` for options.
- Created `lua/dimparens/highlight.lua` for color logic.
- Created `lua/dimparens/init.lua` as entry point.
- Implemented `queries/<lang>/highlights.scm` for captured delimiters in Lua, Scheme, and Python.

## 4. Context Control Manifest (CCM)
- **Active Soil (Write Access)**:
  - `lua/dimparens/init.lua`
  - `lua/dimparens/config.lua`
  - `lua/dimparens/highlight.lua`
  - `queries/lua/highlights.scm`
  - `queries/scheme/highlights.scm`
  - `queries/python/highlights.scm`
- **Reference Soil (Read Access)**:
  - `docs/soil/prd/dimparens.md`
  - `docs/soil/arch/dimparens.md`

## 5. Risk Register
| Risk | Impact | Probability | Mitigation Strategy |
|------|--------|-------------|--------------------|
| TS Query collision | Medium | Medium | Use a specific capture name like `@DimParens` |
| Performance on large files | Low | Low | Rely on Neovim's native TS highlighting engine |
