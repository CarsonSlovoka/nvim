-- vim.cmd.packadd("image-preview.nvim")
vim.pack.add({ "https://github.com/CarsonSlovoka/image-preview.nvim" })
-- `:pu=nvim_get_runtime_file('**/image-preview.nvim/*', v:true)`

-- https://github.com/CarsonSlovoka/image-preview.nvim/blob/92d27f8dd34a8b7536845d5488ef6e7aa835cf03/lua/image-preview/config.lua#L33-L56
require("image-preview").setup({
  oil_support = true, -- 是否在 oil.nvim buffer 中支援預覽
  -- 預設位置與大小（可被 show / update 的 opts 覆寫）
  default = {
    placement = "top-right", -- "center" | "top" | "bottom" | "top-left" | "top-right" | "bottom-left" | "bottom-right"
    -- 或自訂函式 function(img_w, img_h, cols, rows) return {row, col, width, height} end
    -- row = 2,                 -- 指定絕對位置時會優先於 placement
    -- col = 5,
    width = 40, -- 不指定則自動依圖片比例縮放
    height = 20,
  },
  mermaid = {
    -- cache = false, -- 只用memory_cache
    memory_cache_max = 12,
  },
  -- auto = {
  --   image_exts = {
  --     "png",
  --     "webp"
  --   }
  -- },
})
-- require("image-preview").update(nil, { placement = "center", width = 40 })

require("image-preview").enable_auto({
  filetypes = { "markdown" },
})


-- 📝 簡單版本的實作參考(用OS內建的工具): `git show -p fd9a896f:lua/config/keymaps.lua | bat -l lua -P -r 402:448`
-- vim.keymap.set({ 'n', 'v' }, '<leader>gi', require("image-preview").toggle, { desc = '預覽或關閉圖片' }) -- 不方便切換
vim.keymap.set({ 'n', 'v' }, '<F6>', require("image-preview").toggle, { desc = '預覽或關閉圖片' })
