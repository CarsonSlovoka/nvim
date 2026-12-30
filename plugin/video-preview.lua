vim.pack.add({ "https://github.com/CarsonSlovoka/video-preview.nvim" })
-- vim.cmd.packadd("video-preview.nvim")

require('video-preview').setup({
  -- language = "en",
  language = "zh-TW",
  width = 1080,
  height = 720,

  -- display
  -- mode = "clean",
  -- show_info = true,

  max_width = 4096,
  max_height = 2160,

  zoom = {
    min = 5,
    max = 400,
    initial = 100,
    step = 5,
  },

  alpha = 100,
  alpha_step = 5,

  audio = {
    volume = 50,
    volume_min = 0,
    volume_max = 400,
    volume_step = 5,
    enabled = true
  },

  default_keymaps = true,
  keymaps = {
    -- 播放
    help = '?',
    toggle = '<Space>',
    seek_backward = 'h',
    seek_forward = 'l',
    seek_to = 't',
    restart = 'r',
    escape = '<Esc>',
    stop = 'q',

    -- 畫面與縮放
    fullscreen = 'f',
    toggle_info = 'i',
    zoom_out = '<lt>',
    zoom_in = '>',
    zoom_reset = '=',

    -- 可視區
    pan_left = { '<Left>', '[' },
    pan_right = { '<Right>', ']' },
    pan_up = '<Up>',
    pan_down = '<Down>',
    pan_reset = '<Home>',

    -- 解析度與不透明度
    quality_down = 'J',
    quality_up = 'K',
    quality_reset = 'R',
    alpha_down = 'a',
    alpha_up = 'A',
    alpha_reset = '0',

    -- 聲音與影音偏移
    mute = 'm',
    volume_up = '+',
    volume_down = '-',
    -- offset_backward = '[',
    -- offset_forward = ']',
    offset_backward = false,
    offset_forward = false,
    offset_reset = '<Bslash>',
  },
  speed = { min = 0.1, max = 8, initial = 1, step = 0.25 },
})

local video = require('video-preview')
vim.keymap.set('n', '<leader>gx', function()
  video.open_under_cursor({ audio = true })
end)
