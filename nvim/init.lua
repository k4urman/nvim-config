-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git", "clone", "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable", -- latest stable release
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

-- General Neovim settings
vim.g.mapleader = " "           -- Set leader key to space
vim.g.maplocalleader = ","      -- Set local leader key
vim.opt.number = true           -- Show line numbers
vim.opt.relativenumber = true   -- Show relative line numbers
vim.opt.expandtab = true        -- Use spaces instead of tabs
vim.opt.shiftwidth = 4          -- Number of spaces for each indentation
vim.opt.tabstop = 4             -- Number of spaces a tab counts for
vim.opt.softtabstop = 4         -- Number of spaces for tab in editing
vim.opt.smartindent = true      -- Smart indentation
vim.opt.wrap = false            -- Disable line wrapping
vim.opt.cursorline = true       -- Highlight current line
vim.opt.termguicolors = true    -- Enable true color support
vim.opt.mouse = "a"             -- Enable mouse support
vim.opt.clipboard = "unnamedplus" -- Use system clipboard
vim.opt.ignorecase = true       -- Case-insensitive searching
vim.opt.smartcase = true        -- Case-sensitive if uppercase in search
vim.opt.updatetime = 300        -- Faster update time
vim.opt.timeoutlen = 500        -- Time to wait for mapped sequence

-- Set up LazyVim with plugins
require("lazy").setup({

    -- Theme: Catppuccin
    {
        "catppuccin/nvim",
        name = "catppuccin",
        priority = 1000,
        lazy = false,
        config = function()
            require("catppuccin").setup({
                flavour = "mocha",
                transparent_background = false,
                integrations = {
                    treesitter = true,
                    cmp = true,
                    lsp_trouble = true,
                    telescope = true,
                    gitsigns = true,
                },
            })
            vim.cmd.colorscheme("catppuccin")
        end,
    },

    -- Dashboard
    { "goolord/alpha-nvim" },

    -- VimTeX for LaTeX (Windows + SumatraPDF)
    {
        "lervag/vimtex",
        lazy = false,
        config = function()
            vim.g.vimtex_view_method = "general"
            vim.g.vimtex_view_general_viewer = "C:/Users/manin/AppData/Local/Programs/SumatraPDF/SumatraPDF.exe"
            vim.g.vimtex_view_general_options = "-reuse-instance -forward-search @tex @line @pdf"
            vim.g.vimtex_compiler_method = "latexmk"
            vim.g.vimtex_compiler_latexmk = {
                build_dir = "build",
                continuous = 1,
                executable = "latexmk",
                options = {
                    "-verbose",
                    "-file-line-error",
                    "-synctex=1",
                    "-interaction=nonstopmode",
                    "-shell-escape",
                },
            }
            -- Set SumatraPDF viewer path (adjust if installed elsewhere)
            vim.g.vimtex_view_general_viewer = "SumatraPDF"
            vim.g.vimtex_view_general_options = [[-reuse-instance -forward-search @tex @line @pdf]]

            vim.api.nvim_create_autocmd("FileType", {
                pattern = "tex",
                callback = function()
                    vim.keymap.set("n", "<leader>ll", "<cmd>VimtexCompile<CR>", { buffer = true })
                    vim.keymap.set("n", "<leader>lv", "<cmd>VimtexView<CR>", { buffer = true })
                end,
            })
        end,
    },

    -- Treesitter
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        config = function()
            require("nvim-treesitter.configs").setup({
                ensure_installed = { "lua", "python", "cpp", "latex", "markdown" },
                highlight = { enable = true },
                indent = { enable = true },
            })
        end,
    },


-- LSP
{
    "neovim/nvim-lspconfig",
    config = function()
        local on_attach = function(client, bufnr)
            local bufmap = function(mode, lhs, rhs)
                vim.api.nvim_buf_set_keymap(bufnr, mode, lhs, rhs, { noremap = true, silent = true })
            end
            bufmap("n", "gd", "<cmd>lua vim.lsp.buf.definition()<CR>")
            bufmap("n", "K", "<cmd>lua vim.lsp.buf.hover()<CR>")
            bufmap("n", "gi", "<cmd>lua vim.lsp.buf.implementation()<CR>")
            bufmap("n", "<leader>rn", "<cmd>lua vim.lsp.buf.rename()<CR>")
            bufmap("n", "<leader>ca", "<cmd>lua vim.lsp.buf.code_action()<CR>")
            bufmap("n", "gr", "<cmd>lua vim.lsp.buf.references()<CR>")
        end

        local capabilities = vim.lsp.protocol.make_client_capabilities()

        -- Python (pyright)
        vim.lsp.config.pyright = {
            default_config = {
                cmd = { "pyright-langserver", "--stdio" },
                filetypes = { "python" },
                root_markers = { "pyproject.toml", "setup.py", ".git" },
            },
        }

        -- C/C++ (clangd)
        vim.lsp.config.clangd = {
            default_config = {
                cmd = { "clangd" },
                filetypes = { "c", "cpp", "objc", "objcpp" },
                root_markers = { "compile_commands.json", ".git" },
            },
        }

        -- LaTeX (texlab full path)
        vim.lsp.config.texlab = {
            default_config = {
                cmd = { "C:/Users/manin/Downloads/texlab/texlab.exe" }, -- full path to texlab.exe
                filetypes = { "tex", "bib" },
                root_markers = { ".git", ".latexmkrc" },
            },
        }

        -- Start all configured servers
        for _, server in pairs({ "pyright", "clangd", "texlab" }) do
            vim.lsp.start(vim.lsp.config[server])
        end
    end,
},


    -- Completion
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
        },
        config = function()
            local cmp = require("cmp")
            cmp.setup({
                mapping = {
                    ["<C-n>"] = cmp.mapping.select_next_item(),
                    ["<C-p>"] = cmp.mapping.select_prev_item(),
                    ["<C-y>"] = cmp.mapping.confirm({ select = true }),
                    ["<C-Space>"] = cmp.mapping.complete(),
                },
                sources = {
                    { name = "nvim_lsp" },
                    { name = "buffer" },
                    { name = "path" },
                },
            })
        end,
    },

    -- oil.nvim (file explorer)
    {
        "stevearc/oil.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            require("oil").setup({
                default_file_explorer = true,
                columns = { "icon" },
                delete_to_trash = true,
                skip_confirm_for_simple_edits = true,
            })
            vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })
        end,
    },

    -- Autocorrect plugin
    {
        "https://git.sr.ht/~swaits/thethethe.nvim",
        event = "VeryLazy",
        opts = { delay_ms = 2000 },
        config = function(_, opts)
            require("thethethe").setup(opts)
        end,
    },
})

-- Configure alpha-nvim
require("alpha").setup(require("alpha.themes.startify").config)

-- Keymappings
vim.keymap.set("n", "<leader>w", ":w<CR>", { desc = "Save file" })
vim.keymap.set("n", "<leader>q", ":q<CR>", { desc = "Quit" })
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move to bottom window" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move to top window" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

-- Filetype-specific settings
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "markdown", "text", "tex" },
    callback = function()
        vim.opt_local.spell = true
        vim.opt_local.spelllang = "en_us"
    end,
})

