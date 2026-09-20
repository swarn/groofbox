local oklch = require("groofbox.oklch").oklch

--   h  actual color                          groofbox palette
--  00
--  10
--  20
--  30  red    #FF0000 oklch(0.63 0.26 29)    oklch(65% 0.20 28) red
--  40
--  50
--  60                                        oklch(73% 0.16 56) orange
--  70  orange #FFA500 oklch(0.79 0.17 71)
--  80
--  90                                        oklch(80% 0.15 90) yellow
-- 100
-- 110  yellow #FFFF00 oklch(0.97 0.21 110)
-- 120
-- 130                                        oklch(75% 0.16 130) green
-- 140  green  #00FF00 oklch(0.87 0.29 142)
-- 150
-- 160
-- 170                                        oklch(74% 0.12 170) aqua
-- 180
-- 190                                        With any more c, this blue
-- 200  cyan   #00FFFF oklch(0.91 0.15 195)   stands out way too much.
-- 210                                        oklch(72% 0.08 210) blue
-- 220
-- 230
-- 240                                        /                   /
-- 250                                        /                   /
-- 260  blue   #0000FF oklch(0.45 0.31 264)   /                   /
-- 270
-- 280                                        The avoided blue zone
-- 290
-- 300  purple #9D00FF oklch(0.56 0.30 303)   /                   /
-- 310                                        /                   /
-- 320                                        /                   /
-- 330
-- 340
-- 350                                        oklch(71% 0.13 350) purple

return {
  gray0  = oklch(0.198, 0.004, 77),     -- text in inverted areas
  gray1  = oklch(0.241, 0.005, 77),     -- background
  gray2  = oklch(0.286, 0.006, 77),     -- raised background
  gray3  = oklch(0.327, 0.007, 77),     -- popup menu
  gray4  = oklch(0.370, 0.010, 77),     -- popup menu selection
  gray5  = oklch(0.414, 0.013, 77),     -- very dim: LineNr, NonText, EndOfBuffer
  gray6  = oklch(0.456, 0.015, 77),
  gray7  = oklch(0.501, 0.018, 77),
  gray8  = oklch(0.543, 0.020, 77),     -- Conceal, Whitespace, PmenuThumb
  gray9  = oklch(0.585, 0.022, 77),
  gray10 = oklch(0.628, 0.024, 77),     -- Virtual text
  gray11 = oklch(0.676, 0.028, 77),
  gray12 = oklch(0.725, 0.030, 77),     -- comments
  gray13 = oklch(0.764, 0.031, 77),
  gray14 = oklch(0.803, 0.033, 77),     -- slightly dimmed text
  gray15 = oklch(0.846, 0.035, 77),
  gray16 = oklch(0.890, 0.037, 77),     -- normal text
  gray17 = oklch(0.932, 0.030, 77),     -- PmenuSel
  gray18 = oklch(0.975, 0.020, 77),

  purple = oklch(71, 0.13, 350),
  red    = oklch(65, 0.20, 28),
  orange = oklch(73, 0.16, 56),
  yellow = oklch(81, 0.15, 90),
  green  = oklch(75, 0.16, 130),
  aqua   = oklch(74, 0.12, 170),
  blue   = oklch(72, 0.08, 210),

  -- Between gray3 and gray4, with a bit more saturation for the visual selection.
  visual = oklch(0.350, 0.018, 77),

  -- Slightly darker for use as background color behind dark text.
  hl_red    = oklch(59, 0.20, 28),
  hl_orange = oklch(62, 0.13, 56),
  hl_yellow = oklch(74, 0.15, 90),

  -- Much darker for use behind light text in diffs and some selections.
  bg_red   = oklch(35, 0.09, 28),
  bg_green = oklch(33, 0.06, 130),
  bg_blue  = oklch(33, 0.06, 240),

  -- Stand-out for small, transient highlights like Leap labels.
  supergreen = oklch(87, 0.23, 130),
  superblue  = oklch(77, 0.14, 210),
}
