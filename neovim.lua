return {
    {
        "bjarneo/aether.nvim",
        name = "aether",
        priority = 1000,
        opts = {
            disable_italics = false,
            colors = {
                -- Monotone shades (base00-base07)
                base00 = "#232529", -- Default background
                base01 = "#787c87", -- Lighter background (status bars)
                base02 = "#232529", -- Selection background
                base03 = "#787c87", -- Comments, invisibles
                base04 = "#d6d8dc", -- Dark foreground
                base05 = "#dcd6d6", -- Default foreground
                base06 = "#dcd6d6", -- Light foreground
                base07 = "#d6d8dc", -- Light background

                -- Accent colors (base08-base0F)
                base08 = "#b18786", -- Variables, errors, red
                base09 = "#bb9391", -- Integers, constants, orange
                base0A = "#bab292", -- Classes, types, yellow
                base0B = "#98b398", -- Strings, green
                base0C = "#95a8b0", -- Support, regex, cyan
                base0D = "#9e9eb8", -- Functions, keywords, blue
                base0E = "#bea7b7", -- Keywords, storage, magenta
                base0F = "#bcb48f", -- Deprecated, brown/yellow
            },
        },
        config = function(_, opts)
            require("aether").setup(opts)
            vim.cmd.colorscheme("aether")

            -- Enable hot reload
            require("aether.hotreload").setup()
        end,
    },
    {
        "LazyVim/LazyVim",
        opts = {
            colorscheme = "aether",
        },
    },
}
