local M = {}

local bit = bit or require("bit")

--- Helper to get highlight values
local function get_hl(name)
  local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = name, link = false })
  if not ok then return nil end
  return hl
end

--- Convert decimal color to RGB
local function decode_color(color)
  if not color then return nil end
  return {
    r = bit.rshift(bit.band(color, 0xFF0000), 16),
    g = bit.rshift(bit.band(color, 0x00FF00), 8),
    b = bit.band(color, 0x0000FF),
  }
end

--- Convert RGB to decimal color
local function encode_color(rgb)
  if not rgb then return nil end
  return bit.lshift(rgb.r, 16) + bit.lshift(rgb.g, 8) + rgb.b
end

--- Blend two colors
local function blend(fg, bg, alpha)
  if not fg or not bg then return nil end
  local function b(f, g)
    return math.floor(f * alpha + g * (1 - alpha))
  end
  return {
    r = b(fg.r, bg.r),
    g = b(fg.g, bg.g),
    b = b(fg.b, bg.b),
  }
end

--- Setup the highlights
function M.setup_highlights(config)
  -- Warn if termguicolors is not set (colors won't work properly)
  if not vim.o.termguicolors then
    vim.notify(
      "dimparens.nvim: 'termguicolors' is not enabled. Colors may not display correctly.",
      vim.log.levels.WARN
    )
  end

  local normal = get_hl("Normal")
  local comment = get_hl("Comment")

  local fg_color = normal and normal.fg
  local bg_color = normal and (normal.bg or 0x000000)

  local final_fg

  if config.dim_weight and fg_color and bg_color then
    local fg_rgb = decode_color(fg_color)
    local bg_rgb = decode_color(bg_color)
    local blended = blend(fg_rgb, bg_rgb, config.dim_weight)
    final_fg = encode_color(blended)
  else
    final_fg = comment and comment.fg or (normal and normal.fg)
  end

  -- Create the highlight group with the calculated color
  vim.api.nvim_set_hl(0, config.highlight_group, {
    fg = final_fg,
  })
end

return M
