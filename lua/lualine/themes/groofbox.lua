local p = require "groofbox.palette"

return {
  normal = {
    a = { fg = p.gray0, bg = p.gray11 },
    b = { fg = p.gray15, bg = p.gray6 },
    c = { fg = p.gray13, bg = p.gray4 },
  },
  insert = {
    a = { fg = p.gray0, bg = p.blue },
    b = { fg = p.gray15, bg = p.gray6 },
    c = { fg = p.gray13, bg = p.gray4 },
  },
  visual = {
    a = { fg = p.gray0, bg = p.orange },
    b = { fg = p.gray15, bg = p.gray6 },
    c = { fg = p.gray13, bg = p.gray4 },
  },
  replace = {
    a = { fg = p.gray0, bg = p.red },
    b = { fg = p.gray15, bg = p.gray6 },
    c = { fg = p.gray13, bg = p.gray4 },
  },
  command = {
    a = { fg = p.gray0, bg = p.green },
    b = { fg = p.gray15, bg = p.gray6 },
    c = { fg = p.gray13, bg = p.gray4 },
  },
  inactive = {
    a = { bg = p.gray0, fg = p.gray13 },
    b = { fg = p.gray15, bg = p.gray6 },
    c = { fg = p.gray13, bg = p.gray4 },
  },
}
