local M = {}

-- Flexoki color palette by Steph Ango (https://stephango.com/flexoki)
-- Ported from https://github.com/mthierman/Flexoki VSCode theme

M.dark = {
    -- Backgrounds (darkest to lightest)
    bg     = "#100F0F",
    bg_1   = "#1C1B1A",
    bg_2   = "#282726",
    bg_3   = "#343331",
    bg_4   = "#403E3C",
    -- UI grays
    ui     = "#575653",
    ui_2   = "#878580",
    -- Text
    tx_3   = "#575653",
    tx_2   = "#878580",
    tx     = "#CECDC3",
    -- Extra surfaces (for terminal colors)
    paper  = "#F2F0E5",
    base   = "#FFFCF0",
    -- Accent colors (bright variants for dark mode)
    red     = "#D14D41",
    orange  = "#DA702C",
    yellow  = "#D0A215",
    green   = "#879A39",
    cyan    = "#3AA99F",
    blue    = "#4385BE",
    purple  = "#8B7EC8",
    magenta = "#CE5D97",
    -- Muted accent variants
    red_dim     = "#AF3029",
    orange_dim  = "#BC5215",
    yellow_dim  = "#AD8301",
    green_dim   = "#66800B",
    cyan_dim    = "#24837B",
    blue_dim    = "#205EA6",
    purple_dim  = "#5E409D",
    magenta_dim = "#A02F6F",
}

M.light = {
    -- Backgrounds (lightest to darkest)
    bg     = "#FFFCF0",
    bg_1   = "#F2F0E5",
    bg_2   = "#E6E4D9",
    bg_3   = "#DAD8CE",
    bg_4   = "#CECDC3",
    -- UI grays
    ui     = "#B7B5AC",
    ui_2   = "#6F6E69",
    -- Text
    tx_3   = "#B7B5AC",
    tx_2   = "#6F6E69",
    tx     = "#100F0F",
    -- Extra surfaces (for terminal colors)
    paper  = "#1C1B1A",
    base   = "#100F0F",
    -- Accent colors (muted variants for light mode)
    red     = "#AF3029",
    orange  = "#BC5215",
    yellow  = "#AD8301",
    green   = "#66800B",
    cyan    = "#24837B",
    blue    = "#205EA6",
    purple  = "#5E409D",
    magenta = "#A02F6F",
    -- Bright accent variants
    red_dim     = "#D14D41",
    orange_dim  = "#DA702C",
    yellow_dim  = "#D0A215",
    green_dim   = "#879A39",
    cyan_dim    = "#3AA99F",
    blue_dim    = "#4385BE",
    purple_dim  = "#8B7EC8",
    magenta_dim = "#CE5D97",
}

return M
