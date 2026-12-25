return {
    {
        "romus204/tree-sitter-manager.nvim",
        cmd = { 'TSInstall', 'TSManager', 'TSUpdate', 'TSUninstall' },
        dependencies = {},
        opts = {
            auto_install = 1,
        },
    },
    {
        'chrishrb/gx.nvim',
        opts = {
            handlers = {
                search = false, -- disable searching the web
            },
            select_prompt = false,
        }
    },
    {
        'windwp/nvim-autopairs',
        event = 'InsertEnter',
        opts = {},
        init = function()
            local Rule = require('nvim-autopairs.rule')
            local npairs = require('nvim-autopairs')
            npairs.add_rule(Rule('{', '}', '-tex'))
            table.insert(require('nvim-autopairs').get_rules("'")[1].not_filetypes, "tex")
        end
    },
    {
        'kylechui/nvim-surround',
        event = 'VeryLazy',
        opts = {}
    },
    {
        'NeogitOrg/neogit',
        cmd = { 'Neogit' },
        dependencies = {
            'nvim-lua/plenary.nvim',
            'sindrets/diffview.nvim',
            'nvim-telescope/telescope.nvim',
        },
    },
    {
        'nvzone/minty',
        cmd = { 'Shades', 'Huefy' },
        dependencies = {
            'nvzone/volt',
        },
    },
    -- {
    --     'p00f/cphelper.nvim',
    --     cmd = { 'CphReceive', 'CphTest', 'CphRetest', 'CphEdit', 'CphDelete' },
    --     dependencies = {
    --         'nvim-lua/plenary.nvim'
    --     },
    -- }
    {
	'xeluxee/competitest.nvim',
        cmd = { 'CompetiTest' },
	dependencies = 'MunifTanjim/nui.nvim',
        opts = {
            runner_ui = {
                interface = "split",
            },
            popup_ui = {
		total_width = 0.95,
		total_height = 0.95,
            },
            companion_port = 27121,
            compile_command = {
                cpp = { exec = "g++", args = { "-Wall", "-O3", "$(FNAME)", "-o", "$(FNOEXT)" } },
                rust = { exec = "cargo", args = {"build", "--release"} }
            },
            run_command = {
                rust = { exec = "cargo", args = {"run", "--release", "--quiet"} }
            },
            template_file = {
                cpp = '/home/user/.config/nvim/extra/templates/header.h',
            },
            received_problems_path = function(task, file_extension)
                local name = task.name:sub(1, 1):lower()
                local path = vim.fn.getcwd() .. "/" .. name
                if file_extension == "rs" then
                    if not vim.uv.fs_stat(path .. '/Cargo.toml') then
                        local res = vim.system({"cargo", "init", path}, {text = true}):wait()
                        vim.fn.mkdir(name .. "/testcases", "p")
                        vim.fn.writefile({
                            'return {',
                            '    testcases_directory = "../testcases"',
                            '}'
                        }, path .. "/.competitest.lua")
                        if res.code ~= 0 then
                            error(res.stderr)
                        end
                        return path .. "/src/main.rs"
                    end
                end
                -- return string.format("%s/%s.%s", vim.fn.getcwd(), string.lower(string.sub(task.name,1,1)), file_extension)
                return path .. '.' .. file_extension
            end,
            received_contests_problems_path = function(task, file_extension)
                local name = task.name:sub(1,1):lower()
                if file_extension == "rs" then
                    return name .. '/src/main.rs'
                end
                return name .. '.' .. file_extension
            end,
        },
    },
    {
        'vimwiki/vimwiki',
        cmd = { 'VimwikiIndex', 'VimwikiMakeDiaryNote', 'VimwikiDiaryIndex', 'VimwikiUISelect' },
        keys = {
            '<leader>vw', '<leader>vt', '<leader>vs', '<leader>vi',
            '<leader>v<leader>w', '<leader>v<leader>t', '<leader>v<leader>t',
            '<leader>v<leader>y', '<leader>v<leader>m'
        }
    },
    {
        'lambdalisue/vim-suda',
        cmd = { 'SudaWrite', 'SudaRead' }
    },
    {
        'andymass/vim-matchup',
    },
    {
        'rareitems/anki.nvim',
        opts = {
            tex_support = true,
            models = {
                ["Basic"] = "fallback::definitions",
                ["Cloze"] = "fallback::theorems",
                ["Dual"] = "fallback::theorems",
            }
        }
    },
    {
        'salkin-mada/openscad.nvim',
        dependencies = {
            'ibhagwan/fzf-lua',
            'L3MON4D3/LuaSnip'
        },
        ft = 'openscad',
        opts = {}
    }
}
