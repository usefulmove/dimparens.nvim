local M = {}

M.defaults = {
  dim_weight = 0.5, -- How much to dim (0 = background, 1 = normal text)
  highlight_group = "DimParens",
  languages = {
    "lua",
    "scheme",
    "lisp",
    "python",
    "javascript",
    "typescript",
  },
}

M.options = {}

function M.setup(opts)
  M.options = vim.tbl_deep_extend("force", M.defaults, opts or {})
end

return M
