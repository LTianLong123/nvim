-- 搜索器
return {
    "nvim-telescope/telescope.nvim",
    dependencies = {
        "nvim-lua/plenary.nvim",
        {
            "nvim-telescope/telescope-fzf-native.nvim",
            build = "cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release -DCMAKE_POLICY_VERSION_MINIMUM=3.5 && "
                .. "cmake --build build --config Release && "
                .. "cmake --install build --prefix build",
        },
    },
    cmd = "Telescope",
    opts = {
        defaults = {
            winblend = 30, -- 浮动窗口半透明效果
            file_ignore_patterns = {
                '.git',
                'lazy-lock.json',
                'node_modules',
                'yarn.lock',
                'schema.gql',
            },
            dynamic_preview_title = true,
            path_display = { 'smart' }
        },
        extensions = {
            fzf = {
                fuzzy = true,
                override_generic_sorter = true,
                override_file_sorter = true,
                case_mode = "smart_case",
            },
        },
        layout_config = {
            horizontal = {
                preview_cutoff = 100,
                preview_width = 0.5
            }
        },
        pickers = {
            find_files = {
                hidden = true,
                theme = "ivy"
            }
        }
    },
    config = function(_, opts)
        local telescope = require("telescope")
        telescope.setup(opts)
        telescope.load_extension("fzf")
    end,
}
