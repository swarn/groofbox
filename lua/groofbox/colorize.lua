local M = {}

local oklch_to_hex = require("groofbox.oklch").oklch

local ns = vim.api.nvim_create_namespace("oklch_colorize")

local function colorize_buffer(bufnr)
  vim.api.nvim_buf_clear_namespace(bufnr, ns, 0, -1)

  -- Flexible pattern: matches both commas and spaces, decimals and percentages
  -- Examples: oklch(0.71, 0.13, 345), oklch(71% 0.13 345), oklch( 0.65 , 0.20 , 28 )
  local pattern = "oklch%s*%(([%d%.]+)%%?%s*[,%s]%s*([%d%.]+)%s*[,%s]%s*([%d%.]+)%s*%)"
  local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)

  for line_idx, line in ipairs(lines) do
    local search_pos = 1
    while true do
      local s_col, e_col, l_str, c_str, h_str = line:find(pattern, search_pos)
      if not s_col then break end

      local l, c, h = tonumber(l_str), tonumber(c_str), tonumber(h_str)
      local hex = oklch_to_hex(l, c, h)

      -- Determine readable text color based on lightness
      local norm_l = l > 1.0 and (l / 100.0) or l

      local hl_group = "Oklch_" .. hex:sub(2)

      if norm_l > 0.4 then
        vim.api.nvim_set_hl(0, hl_group, { fg = hex })
      else
        vim.api.nvim_set_hl(0, hl_group, { bg = hex })
      end

      vim.api.nvim_buf_set_extmark(bufnr, ns, line_idx - 1, s_col - 1, {
        end_col = e_col,
        hl_group = hl_group,
        priority = 200,
      })

      search_pos = e_col + 1
    end
  end
end


local active_buffers = {} -- Map: bufnr -> autocmd_id

function M.toggle_colorize()
  local bufnr = vim.api.nvim_get_current_buf()

  if active_buffers[bufnr] then
    -- 1. Detach live updates
    vim.api.nvim_del_autocmd(active_buffers[bufnr])
    active_buffers[bufnr] = nil

    -- 2. Wipe highlights
    vim.api.nvim_buf_clear_namespace(bufnr, ns, 0, -1)
    vim.notify("Oklch colorizer disabled", vim.log.levels.INFO)
  else
    -- 1. Run immediate first pass
    colorize_buffer(bufnr)

    -- 2. Attach buffer-local live listener
    local autocmd_id = vim.api.nvim_create_autocmd({ "TextChanged", "TextChangedI" }, {
      buffer = bufnr,
      callback = function()
        if vim.api.nvim_buf_is_valid(bufnr) then colorize_buffer(bufnr) end
      end,
      desc = "Live update Oklch colors for buffer " .. bufnr,
    })

    active_buffers[bufnr] = autocmd_id
    vim.notify("Oklch colorizer enabled (live)", vim.log.levels.INFO)
  end
end

return M
