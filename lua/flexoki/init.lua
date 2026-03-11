local M = {}

M.options = {
    style = "dark", -- "dark" or "light"
}

function M.setup(opts)
    M.options = vim.tbl_deep_extend("force", M.options, opts or {})
end

function M.load(style)
    style = style or M.options.style

    if vim.g.colors_name then
        vim.cmd("hi clear")
    end

    vim.o.termguicolors = true
    vim.g.colors_name = "flexoki-" .. style

    local palette = require("flexoki.palette")
    local p = (style == "light") and palette.light or palette.dark

    require("flexoki.theme").setup(p)
end

return M
