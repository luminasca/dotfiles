local autopairs = require("nvim-autopairs")

autopairs.setup({
    map_cr = false,
})

vim.keymap.set("i", "<CR>", function()
    if vim.fn.pumvisible() == 1 then
        return vim.keycode("<C-y>")
    end

    return autopairs.autopairs_cr()
end, {
    expr = true,
    silent = true,
    replace_keycodes = false,
})
