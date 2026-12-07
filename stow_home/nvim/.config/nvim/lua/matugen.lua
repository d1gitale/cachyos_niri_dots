 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#f4fbf9',
    base01 = '#e9efee',
    base02 = '#e3e9e8',
    base03 = '#6f7978',
    base04 = '#3f4948',
    base05 = '#161d1c',
    base06 = '#161d1c',
    base07 = '#161d1c',
    base08 = '#ba1a1a',
    base09 = '#4a607b',
    base0A = '#4a6362',
    base0B = '#006a67',
    base0C = '#b1c8e8',
    base0D = '#80d5d1',
    base0E = '#b0ccca',
    base0F = '#cce8e6',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#161d1c',          bg = '#f4fbf9' })
  hi('TelescopeBorder',         { fg = '#6f7978',             bg = '#f4fbf9' })
  hi('TelescopePromptNormal',   { fg = '#161d1c',          bg = '#f4fbf9' })
  hi('TelescopePromptBorder',   { fg = '#6f7978',             bg = '#f4fbf9' })
  hi('TelescopePromptPrefix',   { fg = '#006a67',             bg = '#f4fbf9' })
  hi('TelescopePromptCounter',  { fg = '#3f4948',  bg = '#f4fbf9' })
  hi('TelescopePromptTitle',    { fg = '#f4fbf9',             bg = '#006a67' })
  hi('TelescopePreviewTitle',   { fg = '#f4fbf9',             bg = '#4a6362' })
  hi('TelescopeResultsTitle',   { fg = '#f4fbf9',             bg = '#4a607b' })
  hi('TelescopeSelection',      { fg = '#161d1c',          bg = '#e3e9e8' })
  hi('TelescopeSelectionCaret', { fg = '#006a67',             bg = '#e3e9e8' })
  hi('TelescopeMatching',       { fg = '#006a67',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#161d1c',          bg = '#f4fbf9' })
  hi('MiniPickBorder',         { fg = '#6f7978',             bg = '#f4fbf9' })
  hi('MiniPickPrompt',   { fg = '#161d1c',          bg = '#f4fbf9' })
  hi('MiniPickPromptPrefix',   { fg = '#006a67',             bg = '#f4fbf9' })
  hi('MiniPickBorderText',    { fg = '#f4fbf9',             bg = '#006a67' })
  hi('MiniPickMatchCurrent',      { fg = '#161d1c',          bg = '#e3e9e8' })
  hi('MiniPickPromptCaret', { fg = '#006a67',             bg = '#e3e9e8' })
  hi('MiniPickMatchRanges',       { fg = '#006a67',             bold = true })
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
