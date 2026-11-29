vim.api.nvim_create_autocmd("VimEnter", {
    callback = function()
        vim.fn["goda_cmp#enable"]()
    end,
})
