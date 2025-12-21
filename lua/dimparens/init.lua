local M = {}
local config = require("dimparens.config")
local highlight = require("dimparens.highlight")

local enabled = true
local ns = vim.api.nvim_create_namespace("dimparens")

-- The query to match delimiters - simple and universal
local QUERY_STRING = [[
  ["(" ")" "[" "]" "{" "}"] @DimParens
]]

-- Map filetypes to treesitter language names
local ft_to_lang = {
  lua = "lua",
  python = "python",
  scheme = "scheme",
  lisp = "commonlisp",
  javascript = "javascript",
  typescript = "typescript",
  c = "c",
  cpp = "cpp",
}


function M.setup(opts)
  config.setup(opts)
  highlight.setup_highlights(config.options)

  vim.api.nvim_create_autocmd({ "FileType", "BufEnter", "BufWinEnter" }, {
    callback = function(args)
      if not enabled then
        return
      end
      local ft = vim.bo[args.buf].filetype
      if vim.tbl_contains(config.options.languages, ft) then
        M.apply_dimming(args.buf, ft)
      end
    end,
  })

  vim.api.nvim_create_user_command("DimParensToggle", function()
    M.toggle()
  end, {})

  vim.api.nvim_create_user_command("DimParensStatus", function()
    local hl = vim.api.nvim_get_hl(0, { name = config.options.highlight_group })
    local extmark_count = #vim.api.nvim_buf_get_extmarks(0, ns, 0, -1, {})
    print("DimParens: " .. (enabled and "Enabled" or "Disabled"))
    print("Highlight Group (" .. config.options.highlight_group .. "):")
    print(vim.inspect(hl))
    print("Extmarks in current buffer: " .. extmark_count)
  end, {})

  -- Apply dimming to all currently loaded buffers (fixes race condition with lazy loading)
  for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_loaded(bufnr) then
      local ft = vim.bo[bufnr].filetype
      if ft ~= "" and vim.tbl_contains(config.options.languages, ft) then
        M.apply_dimming(bufnr, ft)
      end
    end
  end
end

function M.apply_dimming(bufnr, ft)
  local lang = ft_to_lang[ft] or ft

  -- Get the parser for this buffer
  local ok, parser = pcall(vim.treesitter.get_parser, bufnr, lang)
  if not ok or not parser then
    return
  end

  -- Parse the query
  local query_ok, query = pcall(vim.treesitter.query.parse, lang, QUERY_STRING)
  if not query_ok or not query then
    -- Query might not be valid for this language, silently skip
    return
  end

  -- Clear existing extmarks
  vim.api.nvim_buf_clear_namespace(bufnr, ns, 0, -1)

  -- Get the tree
  local tree = parser:parse()[1]
  if not tree then
    return
  end

  local root = tree:root()

  -- Iterate over all captures and apply highlights
  for id, node, _ in query:iter_captures(root, bufnr, 0, -1) do
    local name = query.captures[id]
    if name == "DimParens" then
      local start_row, start_col, end_row, end_col = node:range()
      vim.api.nvim_buf_set_extmark(bufnr, ns, start_row, start_col, {
        end_row = end_row,
        end_col = end_col,
        hl_group = config.options.highlight_group,
        priority = 200, -- High priority to override other highlights
      })
    end
  end
end

function M.toggle()
  enabled = not enabled

  if enabled then
    highlight.setup_highlights(config.options)
    -- Re-apply to all buffers
    for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
      if vim.api.nvim_buf_is_loaded(bufnr) then
        local ft = vim.bo[bufnr].filetype
        if vim.tbl_contains(config.options.languages, ft) then
          M.apply_dimming(bufnr, ft)
        end
      end
    end
  else
    -- Clear all extmarks
    for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
      if vim.api.nvim_buf_is_loaded(bufnr) then
        vim.api.nvim_buf_clear_namespace(bufnr, ns, 0, -1)
      end
    end
  end

  vim.notify("DimParens " .. (enabled and "enabled" or "disabled"))
end

return M
