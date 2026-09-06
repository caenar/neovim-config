-- Optional theme plugins loaded on demand.
-- Switch themes by commenting out `vesper` here and enabling another,
-- or just run `:colorscheme <name>` manually.
-- To disable this entire file, remove the `{ import = "themes" }` line in lazy_setup.lua.

---@type LazySpec
return {

  {
    "datsfilipe/vesper.nvim",
    name = "vesper",
    lazy = false,
    config = function() vim.cmd.colorscheme "vesper" end,
  },
  {
    "tx3stn/nightjungle.nvim",
    lazy = false,
    config = function()
      require("nightjungle").setup()
      vim.cmd.colorscheme "nightjungle"
    end,
  },
  { "wesgibbs/vim-irblack" },
  { "mohseenrm/brutus", lazy = false },
  {
    "yonatanperel/lake-dweller.nvim",
    lazy = false,
    config = function()
      require("lake-dweller").setup { variant = "lake-dweller" }
      vim.cmd.colorscheme "lake-dweller"
    end,
  },
  {
    "Aejkatappaja/sora",
    lazy = false,
    opts = {},
    config = function(_, opts)
      require("sora").setup(opts)
      vim.cmd.colorscheme "sora"
    end,
  },
  {
    "pablobfonseca/cyberpunk-theme",
    config = function()
      require("cyberpunk").setup {}
      vim.cmd.colorscheme "cyberpunk"
    end,
  },
  {
    "k8adev/hyper-term-black.nvim",
    lazy = false,
    priority = 1000,
    config = function() vim.cmd.colorscheme "hyper-term-black" end,
  },
  {
    "moyiz/observatory.nvim",
    lazy = false,
    priority = 1000,
    config = function() vim.cmd.colorscheme "observatory-milkyway" end,
  },
  {
    "code/pierre-theme.nvim",
    priority = 1000,
    lazy = false,
    config = function()
      require("pierre").setup {
        style = "dark",
      }
      vim.cmd.colorscheme "pierre"
    end,
  },
  {
    "kyuna0312/nightcity.nvim",
    lazy = false,
    priority = 1000,
    config = function() vim.cmd.colorscheme "nightcity" end,
  },
  {
    "danhat1020/silence.nvim",
    config = function() vim.cmd "colorscheme silence" end,
  },
  {
    "Ferouk/bearded-nvim",
    name = "bearded",
    priority = 1000,
    build = function()
      local doc = vim.fs.joinpath(vim.fn.stdpath "data", "lazy", "bearded", "doc")
      pcall(vim.cmd, "helptags " .. doc)
    end,
    config = function()
      require("bearded").setup { flavor = "arc" }
      vim.cmd.colorscheme "bearded"
    end,
  },
  {
    "slugbyte/lackluster.nvim",
    lazy = false,
    priority = 1000,
    init = function() vim.cmd.colorscheme "lackluster" end,
  },
  {
    "ZhiWei-Ou/grayveil.nvim",
    priority = 1000,
    config = function()
      require("grayveil").setup {
        transparent = false,
        terminal_colors = true,
      }
    end,
  },
  { "ankushbhagats/pastel.nvim", lazy = false, opts = {}, config = true },
  { "bluz71/vim-moonfly-colors", name = "moonfly", lazy = false, priority = 1000 },
  { "bluz71/vim-nightfly-colors", name = "nightfly", lazy = false, priority = 1000 },
  { "zitrocode/carvion.nvim", lazy = false, priority = 1000, opts = {} },
  { "germansc/honyx.nvim", lazy = false, priority = 1000, opts = {} },
  { "achiurizo/lazypunk", lazy = false, priority = 1000 },
  { "folke/tokyonight.nvim", lazy = false, opts = {} },
  { "dgox16/oldworld.nvim", lazy = false },
  { "forest-nvim/sequoia.nvim", lazy = false },
  { "Everblush/nvim", name = "everblush" },
  { "builtbyleo/oc-2.nvim" },
  { "YedTheEmo/gore.nvim" },
  { "ramojus/mellifluous.nvim" },
  { "cocopon/iceberg.vim" },
  { "haishanh/night-owl.vim" },
  { "EdenEast/nightfox.nvim" },
  { "projekt0n/github-nvim-theme" },
  { "olivercederborg/poimandres.nvim" },
}
