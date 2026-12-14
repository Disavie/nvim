require("davis.remaps")
require("davis.options")
require("davis.lazy")



--/nvim/lua/davis/init.lua
--[[
require("lazy").setup({
    {"nvim-treesitter/nvim-treesitter", branch = 'master', lazy = false, build = ":TSUpdate"}
})
]]
ColorMyPencils()
