local hsluv = require("groofbox.hsluv").hsluv_to_hex

-- hsluv(  0,100,25) hsluv(  0,100,40) hsluv(  0,100,55) hsluv(  0,100,70) hsluv(  0,100,85)
-- hsluv( 15,100,25) hsluv( 15,100,40) hsluv( 15,100,55) hsluv( 15,100,70) hsluv( 15,100,85)
-- hsluv( 30,100,25) hsluv( 30,100,40) hsluv( 30,100,55) hsluv( 30,100,70) hsluv( 30,100,85)
-- hsluv( 45,100,25) hsluv( 45,100,40) hsluv( 45,100,55) hsluv( 45,100,70) hsluv( 45,100,85)
-- hsluv( 60,100,25) hsluv( 60,100,40) hsluv( 60,100,55) hsluv( 60,100,70) hsluv( 60,100,85)
-- hsluv( 75,100,25) hsluv( 75,100,40) hsluv( 75,100,55) hsluv( 75,100,70) hsluv( 75,100,85)
-- hsluv( 90,100,25) hsluv( 90,100,40) hsluv( 90,100,55) hsluv( 90,100,70) hsluv( 90,100,85)
-- hsluv(105,100,25) hsluv(105,100,40) hsluv(105,100,55) hsluv(105,100,70) hsluv(105,100,85)
-- hsluv(120,100,25) hsluv(120,100,40) hsluv(120,100,55) hsluv(120,100,70) hsluv(120,100,85)
-- hsluv(135,100,25) hsluv(135,100,40) hsluv(135,100,55) hsluv(135,100,70) hsluv(135,100,85)
-- hsluv(150,100,25) hsluv(150,100,40) hsluv(150,100,55) hsluv(150,100,70) hsluv(150,100,85)
-- hsluv(165,100,25) hsluv(165,100,40) hsluv(165,100,55) hsluv(165,100,70) hsluv(165,100,85)
-- hsluv(180,100,25) hsluv(180,100,40) hsluv(180,100,55) hsluv(180,100,70) hsluv(180,100,85)
-- hsluv(195,100,25) hsluv(195,100,40) hsluv(195,100,55) hsluv(195,100,70) hsluv(195,100,85)
-- hsluv(210,100,25) hsluv(210,100,40) hsluv(210,100,55) hsluv(210,100,70) hsluv(210,100,85)
-- hsluv(225,100,25) hsluv(225,100,40) hsluv(225,100,55) hsluv(225,100,70) hsluv(225,100,85)
-- hsluv(240,100,25) hsluv(240,100,40) hsluv(240,100,55) hsluv(240,100,70) hsluv(240,100,85)
-- hsluv(255,100,25) hsluv(255,100,40) hsluv(255,100,55) hsluv(255,100,70) hsluv(255,100,85)
-- hsluv(270,100,25) hsluv(270,100,40) hsluv(270,100,55) hsluv(270,100,70) hsluv(270,100,85)
-- hsluv(285,100,25) hsluv(285,100,40) hsluv(285,100,55) hsluv(285,100,70) hsluv(285,100,85)
-- hsluv(300,100,25) hsluv(300,100,40) hsluv(300,100,55) hsluv(300,100,70) hsluv(300,100,85)
-- hsluv(315,100,25) hsluv(315,100,40) hsluv(315,100,55) hsluv(315,100,70) hsluv(315,100,85)
-- hsluv(330,100,25) hsluv(330,100,40) hsluv(330,100,55) hsluv(330,100,70) hsluv(330,100,85)
-- hsluv(345,100,25) hsluv(345,100,40) hsluv(345,100,55) hsluv(345,100,70) hsluv(345,100,85)

-- red       hsl(  0, 100, 50) hsluv(12, 100, 53)
-- orange    hsl( 40, 100, 50) hsluv(45, 100, 75)
-- yellow    hsl( 60, 100, 50) hsluv(86, 100, 97)
--           hsl( 90, 100, 50)
-- green     hsl(120, 100, 50) hsluv(128, 100, 87)
--           hsl(150, 100, 50)
-- cyan      hsl(180, 100, 50) hsluv(192, 100, 91)
--           hsl(210, 100, 50)
-- blue      hsl(240, 100, 50) hsluv(266, 100, 32)
-- purple    hsl(270, 100, 50) hsluv(307, 100, 30)
-- magenta   hsl(300, 100, 50)
--           hsl(330, 100, 50)

return {
  --                             | gbm   | notes
  gray0  = hsluv{60, 10,  7}, -- |       | text in inverted areas
  gray1  = hsluv{60, 10, 12}, -- | bg0   | normal bg
  gray2  = hsluv{60, 10, 17}, -- | bg1&2 | raised background
  gray3  = hsluv{60, 12, 22}, -- | bg3&4 | visual selection
  gray4  = hsluv{60, 14, 27},
  gray5  = hsluv{60, 16, 32}, -- | bg5   | very dim text
  gray6  = hsluv{60, 18, 37},
  gray7  = hsluv{60, 20, 42},
  gray8  = hsluv{60, 20, 47}, -- | gray0 |
  gray9  = hsluv{60, 20, 52},
  gray10 = hsluv{60, 20, 57}, -- | gray1 | Virtual text
  gray11 = hsluv{60, 20, 62}, -- | gray2 |
  gray12 = hsluv{60, 22, 67}, -- |       | comments
  gray13 = hsluv{60, 25, 72},
  gray14 = hsluv{60, 30, 77}, -- |       | slightly dimmed text
  gray15 = hsluv{60, 30, 82},
  gray16 = hsluv{60, 35, 87}, -- | fg0&1 | normal text
  gray17 = hsluv{60, 40, 92},
  gray18 = hsluv{60, 40, 97},

  --                              gbm
  purple = hsluv{350, 55, 64}, -- hsluv(355, 48, 64)
  red    = hsluv{ 15, 90, 58}, -- hsluv(15, 95, 58)
  orange = hsluv{ 30, 90, 67}, -- hsluv(30, 98, 67)
  yellow = hsluv{ 60, 90, 82}, -- hsluv(57, 94, 80)
  green  = hsluv{100, 90, 75}, -- hsluv(87, 95, 73)
  aqua   = hsluv{145, 55, 75}, -- hsluv(120, 51, 73)
  blue   = hsluv{195, 50, 68}, -- hsluv(159, 32, 65)

  -- Slightly darker for use as background behind dark text.
  hl_red    = hsluv{ 15,  90, 50},
  hl_orange = hsluv{ 30, 100, 60},
  hl_yellow = hsluv{ 60, 100, 75},
  hl_green  = hsluv{100,  90, 68},

  -- Much darker for use behind light text in diffs and some selections.
  bg_red   = hsluv{ 15, 65, 23},
  bg_green = hsluv{120, 65, 23},
  bg_blue  = hsluv{250, 65, 15},

  -- Stand-out for small, transient highlights like Flash labels.
  supergreen = hsluv{110, 100, 87},
  superblue  = hsluv{210, 100, 75},

  -- Dark background for render-markdown headers.
  block_blue = hsluv{250, 65, 25},
  block_aqua = hsluv{145, 65, 25},
}
