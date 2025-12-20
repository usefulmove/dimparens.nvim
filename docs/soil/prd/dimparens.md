**Project:** dimparens.nvim
**Version:** 0.1.0
**Status:** Approved
**Author:** opencode (Scrum Master Agent)
**Date:** 2025-12-19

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
- **FR1**: Use Treesitter to identify structural delimiters (`(`, `)`, `[`, `]`, `{`, `}`).
- **FR2**: Automatically calculate a "dimmed" color based on the current theme's `Normal` and `Comment` highlights.
- **FR3**: Provide a simple toggle command (`DimParensToggle`).
- **FR4**: Allow users to specify which languages to enable/disable.
- **FR5**: Support manual highlight group configuration.

## 5. Non-Functional Requirements
- **Performance**: Highlighting must be asynchronous or leverage Neovim's internal engines to avoid UI blocking.
- **Compatibility**: Requires Neovim 0.9+ for optimal Treesitter and Lua API support.

## 6. Constraints & Dependencies
- **Dependencies**: `nvim-treesitter` (optional but highly recommended for accuracy).
- **Constraints**: Must be written in pure Lua.

## 7. Scope Baseline
- **In Scope**:
  - Treesitter-based dimming for major languages (Lua, Scheme, Lisp, Python, JS/TS, C/C++).
  - Dynamic highlight group creation.
- **Out Scope**:
  - Rainbow parentheses (use `nvim-ts-rainbow` for that).
  - Regex-based fallback (for now, focus on Treesitter).

## 8. Risks & Assumptions
- **Risk**: Some colorschemes might have `Comment` highlights that are too dark/light, making dimmed parens invisible.
- **Mitigation**: Allow user override and provide a default "midway" calculation.
