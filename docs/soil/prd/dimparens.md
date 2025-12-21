**Project:** dimparens.nvim
**Version:** 0.1.0
**Status:** Implemented
**Author:** opencode (Scrum Master Agent)
**Date:** 2025-12-19
**Last Updated:** 2025-12-20

## 1. Problem Statement
In many programming languages, especially functional ones like Scheme and Lisp, parentheses are structural and pervasive. Standard syntax highlighting often gives them high visual weight, which can distract from the actual logic (the "meat" of the code). De-emphasizing these delimiters improves readability by making the functional content stand out.

## 2. Goals & Objectives
- **Primary Goal**: Provide a lightweight, high-performance Neovim plugin that dims parentheses, brackets, and braces.
- **Success Metrics**:
  - Zero noticeable latency when opening large files.
  - Accurate dimming that excludes brackets inside strings and comments.
  - Seamless integration with any Neovim colorscheme.

## 3. User Personas
- **The Lisp Enthusiast**: Wants to see the code structure without being overwhelmed by the "sea of parens."
- **The Minimalist Coder**: Prefers a clean, low-contrast UI where structural elements are subtle.

## 4. Functional Requirements
- **FR1**: ✅ Use Treesitter to identify structural delimiters (`(`, `)`, `[`, `]`, `{`, `}`).
- **FR2**: ✅ Automatically calculate a "dimmed" color based on the current theme's `Normal` background and foreground.
- **FR3**: ✅ Provide a simple toggle command (`DimParensToggle`).
- **FR4**: ✅ Allow users to specify which languages to enable/disable.
- **FR5**: ✅ Support manual highlight group configuration.
- **FR6**: ✅ Provide status command (`DimParensStatus`) for debugging.

## 5. Non-Functional Requirements
- **Performance**: ✅ Uses extmarks with high priority for efficient highlighting.
- **Compatibility**: Requires Neovim 0.9+ with `termguicolors` enabled.

## 6. Constraints & Dependencies
- **Dependencies**: 
  - Neovim 0.9+
  - Treesitter parsers for target languages (e.g., `:TSInstall lua python scheme`)
  - `termguicolors` must be enabled for proper color rendering
- **Constraints**: Written in pure Lua.

## 7. Scope Baseline
- **In Scope**:
  - Treesitter-based dimming for any language with a TS parser installed.
  - Dynamic highlight group creation with color blending.
  - Configurable dim weight (0 = background color, 1 = normal text color).
- **Out of Scope**:
  - Rainbow parentheses (use `nvim-ts-rainbow` or `rainbow-delimiters.nvim` for that).
  - Regex-based fallback for non-Treesitter environments.

## 8. Risks & Assumptions
| Risk | Impact | Probability | Mitigation |
|------|--------|-------------|------------|
| Colorscheme `Comment` too similar to background | Medium | Low | Use `dim_weight` blending instead of Comment color |
| Missing Treesitter parser | High | Medium | Plugin silently skips; user must install parsers |
| `termguicolors` not enabled | High | Low | Plugin warns user on setup |
| Race condition with lazy loading | High | High | ✅ Fixed: Apply to loaded buffers in setup() |

## 9. Implementation Status
- **Core Features**: Complete
- **Commands**: `DimParensToggle`, `DimParensStatus`
- **Tested Languages**: Lua, Python, Scheme (requires TS parsers)
