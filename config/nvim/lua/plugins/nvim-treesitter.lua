require("nvim-treesitter").setup({})

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "python", "go", "nim", "lua" },
    callback = function()
        vim.treesitter.start()
    end,
})
