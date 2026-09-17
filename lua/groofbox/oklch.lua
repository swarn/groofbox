local M = {}

local sin, cos, rad = math.sin, math.cos, math.rad
local max, min, floor = math.max, math.min, math.floor

local function srgb_transfer(c)
  if c <= 0.0031308 then
    return 12.92 * c
  else
    return 1.055 * (c ^ (1.0 / 2.4)) - 0.055
  end
end

---Convert Oklch to sRGB hex string
---@param l number Lightness: 0.0 to 1.0 (or 0 to 100)
---@param c number Chroma: 0.0 to ~0.37
---@param h number Hue angle: 0 to 360 degrees
---@return string hex "#RRGGBB"
function M.oklch(l, c, h)
  -- Normalize L if passed as percentage (0-100)
  if l > 1.0 then l = l / 100.0 end

  -- Oklch polar to Oklab Cartesian
  local h_rad = rad(h)
  local a = c * cos(h_rad)
  local b = c * sin(h_rad)

  -- Oklab to LMS cone space
  local l_ = l + 0.3963377774 * a + 0.2158037573 * b
  local m_ = l - 0.1055613458 * a - 0.0638541728 * b
  local s_ = l - 0.0894841775 * a - 1.2914855480 * b

  local l_cubed = l_ * l_ * l_
  local m_cubed = m_ * m_ * m_
  local s_cubed = s_ * s_ * s_

  -- LMS to linear sRGB
  local r_lin =  4.0767416621 * l_cubed - 3.3077115913 * m_cubed + 0.2309699292 * s_cubed
  local g_lin = -1.2684380046 * l_cubed + 2.6097574011 * m_cubed - 0.3413193965 * s_cubed
  local b_lin = -0.0041960863 * l_cubed - 0.7034186147 * m_cubed + 1.7076147010 * s_cubed

  -- Clamp to [0, 1]
  r_lin = max(0.0, min(1.0, r_lin))
  g_lin = max(0.0, min(1.0, g_lin))
  b_lin = max(0.0, min(1.0, b_lin))

  -- Linear sRGB to standard gamma sRGB
  local r = floor(srgb_transfer(r_lin) * 255.0 + 0.5)
  local g = floor(srgb_transfer(g_lin) * 255.0 + 0.5)
  local b_srgb = floor(srgb_transfer(b_lin) * 255.0 + 0.5)

  return string.format("#%02x%02x%02x", r, g, b_srgb)
end

return M
