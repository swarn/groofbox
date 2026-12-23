local M = {}

function M.load()
  if vim.g.colors_name then vim.cmd [[hi clear]] end
  vim.g.colors_name = "groofbox"

  M.set_highlights()
  M.set_terminal()
  M.create_autocmds()
  M.create_commands()
end

function M.set_highlights()
  local highlights = require "groofbox.highlights"

  for group, hl in pairs(highlights) do
    if type(hl) == "string" then hl = { link = hl } end
    vim.api.nvim_set_hl(0, group, hl)
  end
end

function M.set_terminal()
  local p = require "groofbox.palette"
  vim.o.termguicolors = true

  -- dark
  vim.g.terminal_color_0 = p.gray1
  vim.g.terminal_color_8 = p.gray10

  -- light
  vim.g.terminal_color_7 = p.gray16
  vim.g.terminal_color_15 = p.gray18

  -- colors
  vim.g.terminal_color_1 = p.red
  vim.g.terminal_color_9 = p.red

  vim.g.terminal_color_2 = p.green
  vim.g.terminal_color_10 = p.green

  vim.g.terminal_color_3 = p.yellow
  vim.g.terminal_color_11 = p.yellow

  vim.g.terminal_color_4 = p.blue
  vim.g.terminal_color_12 = p.blue

  vim.g.terminal_color_5 = p.purple
  vim.g.terminal_color_13 = p.purple

  vim.g.terminal_color_6 = p.aqua
  vim.g.terminal_color_14 = p.aqua
end

function M.cpp_highlights(args)
  local token = args.data.token
  if token.type ~= "variable" then return end

  local ht = vim.lsp.semantic_tokens.highlight_token
  local function highlight(group) ht(token, args.buf, args.data.client_id, group) end

  -- Some tokens, like std::cout, are both globals and stdlib, so they get both
  -- lsp.typemod.variable.globalScope and lsp.typemod.variable.defaultLibrary.
  -- I want the latter to have precedence, so apply it again here.
  if token.modifiers.defaultLibrary then
    highlight "@lsp.typemod.variable.defaultLibrary.cpp"
    return
  end

  -- ALL_CAPS variables that aren't const are weird.
  local text = vim.api.nvim_buf_get_text(
    args.buf, token.line, token.start_col, token.line, token.end_col, {})[1]
  local all_caps = text == string.upper(text)
  if all_caps and not token.modifiers.readonly then highlight "Error" end
end

function M.create_autocmds()
  local group = vim.api.nvim_create_augroup("MyColors", { clear = true })

  vim.api.nvim_create_autocmd("ColorSchemePre", {
    group = group,
    once = true,
    callback = function() vim.api.nvim_del_augroup_by_id(group) end,
  })

  vim.api.nvim_create_autocmd("LspAttach", {
    group = group,
    callback = function(args)
      local client = vim.lsp.get_client_by_id(args.data.client_id)
      if not client then return end

      if client.name == "clangd" then
        vim.api.nvim_create_autocmd("LspTokenUpdate", {
          buffer = args.buf,
          callback = M.cpp_highlights
        })
      end
    end,
  })
end

function M.create_commands()
  vim.api.nvim_create_user_command(
    "Colorize",
    function() require("groofbox.colorize").toggle_colorize() end,
    { desc = "Toggle live Oklch highlights in current buffer" }
  )
end

return M
