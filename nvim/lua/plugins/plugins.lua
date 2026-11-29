return {
    'mfussenegger/nvim-dap-python',
    'mfussenegger/nvim-dap',
    'nvim-neotest/nvim-nio',
    'rcarriga/nvim-dap-ui',
    'theHamsta/nvim-dap-virtual-text',
    'shaunsingh/nord.nvim',
    "lambdalisue/vim-seethrough",
    "tani/vim-artemis",
    {
        'nvim-lualine/lualine.nvim',
        dependencies = { 'nvim-tree/nvim-web-devicons' },
        config = function()
            require('lualine').setup()
        end
    },
    {
    "nvim-treesitter/nvim-treesitter",
        branch = "main",
        lazy = false,
        build = ":TSUpdate",
    },
    'haringsrob/nvim_context_vt',
    { "lukas-reineke/indent-blankline.nvim", main = "ibl", opts = {} },
    {
        "windwp/nvim-autopairs",
        config = function()
            require("plugins.autopairs")
        end,
    },
    {
        'Shougo/goda-cmp.vim',
        dependencies = {
            'Shougo/goda.vim',
            'Shougo/goda-cmp-ui-native.vim',
        },
        lazy = false,
    },
    {
        "dense-analysis/ale",
        init = function()
            vim.g.ale_disable_lsp = 1
            vim.g.ale_completion_enabled = 0
            vim.g.ale_linters_explicit = 1
            vim.g.ale_linters = {
                python = { "ruff" },
                go = { "govet" },
            }
            vim.g.ale_set_signs = 1
            vim.g.ale_set_highlights = 1
            vim.g.ale_virtualtext_cursor = 1
            vim.g.ale_lint_on_text_changed = "always"
            vim.g.ale_lint_on_insert_leave = 1
            vim.g.ale_lint_on_save = 1
            vim.g.ale_lint_delay = 500
        end,
    },
}
