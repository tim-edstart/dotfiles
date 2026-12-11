-- A one-page handbook of the shortcuts used most for coding, opened with ,k or :Handbook.
-- Only keys mapped in the buffer you open it from are shown, so a removed or renamed
-- mapping drops out instead of being listed wrong. LSP keys appear only in a buffer with a language server.

local M = {}

local sections = {
  { 'Find', {
    { '<C-p>', 'Files' },
    { '<C-g>', 'Live grep (in visual mode: grep the selection)' },
    { '<leader>rg', 'Grep the word under the cursor' },
    { '<leader>H', 'Recent files' },
    { '<leader>B', 'Open buffers' },
    { '<leader>E', 'File tree' },
    { '<leader>N', 'File tree at the current file' },
  } },
  { 'Code', {
    { 'gd', 'Go to definition' },
    { 'gr', 'References' },
    { 'gi', 'Implementations' },
    { 'gt', 'Type definition' },
    { 'gp', 'Peek definition' },
    { 'gO', 'Symbols in this file' },
    { 'gb', 'Jump back' },
    { 'gB', 'Jump forward' },
    { '<leader>rn', 'Rename' },
    { '<leader>ca', 'Code actions' },
    { '<leader>I', 'Toggle inlay hints' },
  } },
  { 'Problems', {
    { ']d', 'Next diagnostic ([d previous)' },
    { ']e', 'Next error ([e previous)' },
    { '<C-w>d', 'Show the diagnostic under the cursor' },
    { '<C-q>', 'Toggle the quickfix list' },
    { ']q', 'Next quickfix item ([q previous)' },
  } },
  { 'Tests', {
    { '<leader>tr', 'Run the nearest test' },
    { '<leader>tR', 'Run every test in the file' },
    { '<leader>to', 'Show test output' },
  } },
  { 'Build and debug', {
    { '<F5>', 'Save and build' },
    { '<M-F5>', 'Save and debug' },
    { '<F9>', 'Toggle breakpoint' },
    { '<F10>', 'Step over' },
    { '<F11>', 'Step into' },
    { '<S-F11>', 'Step out' },
    { '<C-F10>', 'Run to cursor' },
    { '<S-F5>', 'Stop debugging' },
  } },
  { 'Git', {
    { '<leader>gs', 'Status' },
    { '<leader>gb', 'Blame' },
    { '<leader>gd', 'Diff against the index' },
    { '<leader>gw', 'Stage this file' },
    { '<leader>FG', 'Commits' },
  } },
  { 'Edit', {
    { 'gcc', 'Toggle comment (gc + motion)' },
    { '<leader>s"', 'Surround the word with " (also \' ( [ { `)' },
    { 'ga', 'Align (ga + motion)' },
    { '<leader>*', 'Highlight the word under the cursor' },
    { '<leader><Space>', 'Clear search highlight' },
    { '<leader>w', 'Save' },
  } },
  { 'Windows', {
    { '<C-h>', 'Move to the split or tmux pane left (C-j/k/l likewise)' },
    { '<C-w>z', 'Maximise or restore the split' },
    { '<C-t>', 'New tab' },
    { '<leader>tt', 'Terminal in a split' },
  } },
}

local function shown(lhs)
  return lhs:gsub('<leader>', vim.g.mapleader or '\\')
end

local KEY_WIDTH = 16

--- The handbook's lines, and a highlight group for each line's key column or title.
local function lines_for(buf)
  local lines, highlights = {}, {}
  local mapped = function(lhs)
    return vim.api.nvim_buf_call(buf, function() return vim.fn.maparg(lhs, 'n') ~= '' end)
  end
  for _, section in ipairs(sections) do
    local rows = vim.tbl_filter(function(entry) return mapped(entry[1]) end, section[2])
    if #rows > 0 then
      if #lines > 0 then table.insert(lines, '') end
      table.insert(lines, section[1])
      highlights[#lines] = { 'Title', 0, -1 }
      for _, entry in ipairs(rows) do
        table.insert(lines, string.format('  %-' .. KEY_WIDTH .. 's%s', shown(entry[1]), entry[2]))
        highlights[#lines] = { 'Special', 2, 2 + #shown(entry[1]) }
      end
    end
  end
  return lines, highlights
end

function M.open()
  local lines, highlights = lines_for(vim.api.nvim_get_current_buf())
  local width = 0
  for _, line in ipairs(lines) do width = math.max(width, vim.fn.strdisplaywidth(line)) end
  local height = math.min(#lines, vim.o.lines - 6)

  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  local ns = vim.api.nvim_create_namespace('handbook')
  for row, hl in pairs(highlights) do
    vim.api.nvim_buf_set_extmark(buf, ns, row - 1, hl[2], { end_col = hl[3] == -1 and #lines[row] or hl[3], hl_group = hl[1] })
  end
  vim.bo[buf].modifiable = false
  vim.api.nvim_open_win(buf, true, {
    relative = 'editor', style = 'minimal', border = 'single',
    title = ' Handbook ', title_pos = 'center',
    width = width + 2, height = height,
    row = math.floor((vim.o.lines - height) / 2) - 1,
    col = math.floor((vim.o.columns - width) / 2),
  })
  for _, key in ipairs({ 'q', '<Esc>' }) do
    vim.keymap.set('n', key, '<Cmd>close<CR>', { buffer = buf, nowait = true })
  end
end

function M.setup()
  vim.api.nvim_create_user_command('Handbook', M.open, { desc = 'Most used shortcuts' })
  vim.keymap.set('n', '<leader>k', M.open, { desc = 'Shortcut handbook' })
end

return M
