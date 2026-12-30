return {
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        config = function()
            require("nvim-treesitter.configs").setup({
                ensure_installed = {
                    "vimdoc",
                    "vue",
                    'tsx',
                    "javascript",
                    "typescript",
                    "lua",
                    "jsdoc",
                    "bash",
                    "php",
                },

                -- Automatically install missing parsers when entering buffer
                -- Recommendation: set to false if you don"t have `tree-sitter` CLI installed locally
                auto_install = true,

                indent = {
                    enable = true,
                    disable = { "markdown", "markdown_inline", "mdx" },
                },

                highlight = {
                    -- `false` will disable the whole extension
                    enable = true,
                    disable = function(lang, buf)
                        if lang == "markdown" or lang == "markdown_inline" or lang == "mdx" then
                            return true
                        end

                        if lang == "html" then
                            print("disabled")
                            return true
                        end

                        local max_filesize = 100 * 1024 -- 100 KB
                        local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
                        if ok and stats and stats.size > max_filesize then
                            vim.notify(
                                "File larger than 100KB treesitter disabled for performance",
                                vim.log.levels.WARN,
                                { title = "Treesitter" }
                            )
                            return true
                        end
                    end,

                    -- Setting this to true will run `:h syntax` and tree-sitter at the same time.
                    -- Set this to `true` if you depend on "syntax" being enabled (like for indentation).
                    -- Using this option may slow down your editor, and you may see some duplicate highlights.
                    -- Instead of true it can also be a list of languages
                    additional_vim_regex_highlighting = { "markdown" },
                },
            })

            vim.api.nvim_create_autocmd("FileType", {
                pattern = { "markdown", "rmd", "quarto", "mdx", "markdown.mdx" },
                callback = function(event)
                    pcall(vim.treesitter.stop, event.buf)

                    vim.schedule(function()
                        if vim.api.nvim_buf_is_valid(event.buf) then
                            pcall(vim.treesitter.stop, event.buf)
                        end
                    end)
                end,
            })

            local treesitter_parser_config = require("nvim-treesitter.parsers").get_parser_configs()
            treesitter_parser_config.templ = {
                install_info = {
                    url = "https://github.com/vrischmann/tree-sitter-templ.git",
                    files = { "src/parser.c", "src/scanner.c" },
                    branch = "master",
                },
            }

            vim.treesitter.language.register("templ", "templ")

            treesitter_parser_config.blood = {
                install_info = {
                    url = "https://github.com/anomalyco/tree-sitter-blood",
                    files = { "src/parser.c", "src/scanner.c" },
                    branch = "main",
                    generate_requires_npm = false,
                    requires_generate_from_grammar = false,
                },
                filetype = "blood",
            }
        end,
    },

    {
        "nvim-treesitter/nvim-treesitter-context",
        after = "nvim-treesitter",
        config = function()
            require("treesitter-context").setup({
                enable = true, -- Enable this plugin (Can be enabled/disabled later via commands)
                multiwindow = false, -- Enable multiwindow support.
                max_lines = 3, -- How many lines the window should span. Values <= 0 mean no limit.
                min_window_height = 0, -- Minimum editor window height to enable context. Values <= 0 mean no limit.
                line_numbers = true,
                multiline_threshold = 6, -- Maximum number of lines to show for a single context
                trim_scope = "outer", -- Which context lines to discard if `max_lines` is exceeded. Choices: 'inner', 'outer'
                mode = "cursor", -- Line used to calculate context. Choices: 'cursor', 'topline'
                -- Separator between context and content. Should be a single character string, like '-'.
                -- When separator is set, the context will only show up when there are at least 2 lines above cursorline.
                separator = nil,
                zindex = 20, -- The Z-index of the context window
                on_attach = function(buf)
                    local filetype = vim.bo[buf].filetype

                    return filetype ~= "markdown" and filetype ~= "rmd" and filetype ~= "quarto"
                end, -- (fun(buf: integer): boolean) return false to disable attaching
            })
        end,
    },
    { 
        "nvim-treesitter/nvim-treesitter-textobjects",
        dependencies = { "nvim-treesitter/nvim-treesitter" },
        config = function()
            require("nvim-treesitter.configs").setup({
                textobjects = {
                    select = {
                        enable = true,
                        lookahead = true, -- jump forward to the nearest textobject
                        keymaps = {
                            -- Function
                            ["af"] = "@function.outer", -- around function
                            ["if"] = "@function.inner", -- inner function
                            -- Parameter (for vai/vai with parameters, you might use ap/ip; here’s parameter)
                            ["aa"] = "@parameter.outer",
                            ["ia"] = "@parameter.inner",
                            -- Class
                            ["ac"] = "@class.outer",
                            ["ic"] = "@class.inner",
                        },
                        selection_modes = {
                            ["@parameter.outer"] = "v",  -- charwise
                            ["@function.outer"] = "V",   -- linewise (so vaf selects full function lines)
                            ["@class.outer"] = "<c-v>",  -- blockwise
                        },
                        include_surrounding_whitespace = true,
                    },
                },
            })
        end,
    },
    {
        "dmtrKovalenko/fold-imports.nvim",
        opts = {
            custom_fold_text = true,
            fold_text_format = "> (%d lines)",
            languages = {
                php = {
                    enabled = true,
                    parsers = { "php" },
                    queries = {
                        "(namespace_use_declaration) @import",
                        "((comment)+ @comment . (use_declaration) @import) @import_with_comment",
                        "((comment)+ @comment . (namespace_definition) @import) @import_with_comment",
                    },
                    filetypes = { "php" },
                    patterns = { "*.php" },
                },
            },
        },
        event = "BufRead",
    },
}
