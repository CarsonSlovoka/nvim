-- :pu=nvim_get_runtime_file('**/autosave.nvim/*', v:true)
vim.pack.add({ "https://github.com/CarsonSlovoka/autosave.nvim" })
-- vim.cmd.packadd("autosave.nvim")

require("autosave").setup({
  formatters_by_ft = {
    -- json = { "jq" },
    -- json = { "my_jq" },
    python = { "isort", "black" },
    -- python = { "isort" },
    -- python = { "black" },
    xml = { "xmlstarlet" },
  },
  -- 有內建的: definitions 如果不滿意，可以自定義: formatters 來修改
  -- formatters = {
  --   my_jq = {
  --     command = "jq",
  --     args = { "--monochrome-output", "--indent", "4", "." },
  --   },
  --   xmlstarlet = {
  --     command = "xmlstarlet",
  --     args = { "fo", "--indent-spaces", "2", "--encode", "UTF-8", "-" },
  --   },
  -- },
  -- lsp_fallback = true,
})
