local bigfile = function(bufnr)
    local max_filesize = 3 * 1024 * 1024 -- 3MB
    local check_stats = vim.loop.fs_stat
    local ok, stats = pcall(check_stats, vim.api.nvim_buf_get_name(bufnr))
    if ok and stats and stats.size > max_filesize then
        return true
    else
        return false
    end
end

vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("code_edit", { clear = true }),
    pattern = FiletypeCode,
    callback = function(event)
        if not bigfile(event.buf) then
            pcall(vim.treesitter.start, event.buf)
        end
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        vim.bo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
    end,
})

return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        commit = vim.fn.has("nvim-0.12") == 0 and "7caec274fd19c12b55902a5b795100d21531391f" or nil,
        version = false,
        lazy = true,
        build = ":TSUpdate",
        opts_extend = { "ensure_installed" },
        opts = {
            ensure_installed = {
                "bash",
                "c",
                "cmake",
                "comment",
                "cpp",
                "diff",
                "gitattributes",
                "gitignore",
                "go",
                "html",
                "http",
                "java",
                "javascript",
                "jsdoc",
                "json",
                "llvm",
                "lua",
                "luadoc",
                "luap",
                "make",
                "markdown",
                "markdown_inline",
                "ninja",
                "nix",
                "perl",
                "printf",
                "python",
                "query",
                "regex",
                "rust",
                "vim",
                "vimdoc",
                "xml",
                "yaml",
            },

            indent = { enable = true },
            folds = { enable = true },
            highlight = { enable = true },
        },
    },

    {
        "nvim-treesitter/nvim-treesitter-textobjects",
        dependencies = { "nvim-treesitter" },
        branch = "main",
        ft = FiletypeCode,
        keys = {
            -- stylua: ignore start
            {
                "]f",
                mode = { "n", "x", "o" },
                function()
                    require("nvim-treesitter-textobjects.move").goto_next_start(
                        "@function.outer")
                end,
                desc = "Next Function Start",
            },
            {
                "[f",
                mode = { "n", "x", "o" },
                function()
                    require("nvim-treesitter-textobjects.move").goto_previous_start(
                        "@function.outer")
                end,
                desc = "Previous Function Start",
            },
            {
                "]s",
                mode = { "n", "x", "o" },
                function()
                    require("nvim-treesitter-textobjects.move").goto_next_start(
                        "@class.outer")
                end,
                desc = "Next Class Start",
            },
            {
                "[s",
                mode = { "n", "x", "o" },
                function()
                    require("nvim-treesitter-textobjects.move").goto_previous_start(
                        "@class.outer")
                end,
                desc = "Previous Class Start",
            },
            -- stylua: ignore end
        },
        opts = {
            select = { lookahead = true },
            move = { set_jumps = true },
        },
    },

    {
        "nvim-treesitter/nvim-treesitter-context",
        ft = FiletypeCode,
        dependencies = { "nvim-treesitter" },
        config = function()
            require("treesitter-context").setup({
                mode = "cursor",
                max_lines = 3,
            })
            if _G.Snacks then
                Snacks.toggle({
                    name = "Treesitter Context",
                    get = function()
                        -- Starts enabled once a buffer is read.
                        return require("treesitter-context").enabled()
                    end,
                    set = function(state)
                        local tsc = require("treesitter-context")
                        if state then
                            tsc.enable()
                        else
                            tsc.disable()
                        end
                    end,
                }):map("<leader>ut")
            end
        end,
    },

    {
        "kevinhwang91/nvim-ufo",
        lazy = true,
        keys = {
            -- stylua: ignore start
            { "zM", function() require("ufo").closeAllFolds() end,  desc = "Close All Folds", },
            { "zR", function() require("ufo").openAllFolds() end,   desc = "Open All Folds", },
            { "zm", function() require("ufo").closeFoldsWith() end, desc = "Close Fold with v:count", },
            -- stylua: ignore end
        },
        dependencies = {
            { "kevinhwang91/promise-async", lazy = true },
            { "nvim-treesitter" },
            -- {'nvim-lspconfig'},
        },
        config = function()
            local status_ok, ufo = pcall(require, "ufo")
            if not status_ok then
                return
            end

            vim.o.foldcolumn = "1" -- '0' is not bad
            vim.o.foldlevel = 99 -- Using ufo provider need a large value, feel free to decrease the value
            vim.o.foldlevelstart = 99
            vim.o.foldenable = true

            vim.keymap.set("n", "K", function()
                local winid = ufo.peekFoldedLinesUnderCursor()
                if not winid then
                    -- choose one of coc.nvim and nvim lsp
                    vim.lsp.buf.hover()
                end
            end)

            ufo.setup({
                provider_selector = function(_, _, _)
                    return { "treesitter", "indent" }
                end,
            })
        end,
    },

    {
        "JoosepAlviste/nvim-ts-context-commentstring",
        lazy = true,
        opts = {
            enable_autocmd = false,
        },
    },
}
