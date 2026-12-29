-- Custom zero-dependency file bookmarks (inspired by Harpoon V2)
-- Public globals:
--   MarkFile(), ListFileMarks(), GoToBookmark()

local data_file = vim.fn.stdpath('data') .. '/bookmarks.json'

local highlight_ns = vim.api.nvim_create_namespace('bookmarks_highlight')
vim.api.nvim_set_hl(0, 'BookmarkCurrentFile', { link = 'Special', default = true })

local menu = { win = nil, buf = nil }

---------------------------------------------------------------------------
-- Paths & persistence
---------------------------------------------------------------------------

-- Store paths relative to cwd when inside the project; keep absolute otherwise.
local function normalize_path(path)
  if path == '' then
    return nil
  end
  local abs = vim.fn.fnamemodify(path, ':p')
  return vim.fs.relpath(vim.fn.getcwd(), abs) or abs
end

local function resolve_path(entry)
  if entry:sub(1, 1) == '/' then
    return entry
  end
  return vim.fn.getcwd() .. '/' .. entry
end

-- The file is read on every use so that other Neovim instances' changes are kept.
-- Shape: { [project_cwd] = { "relative/path", ... } }
-- Returns nil if the file exists but cannot be parsed.
local function read_store()
  if vim.fn.filereadable(data_file) == 0 then
    return {}
  end
  local ok, decoded = pcall(function()
    return vim.json.decode(table.concat(vim.fn.readfile(data_file), '\n'))
  end)
  if ok and type(decoded) == 'table' then
    return decoded
  end
  vim.notify('Cannot parse ' .. data_file, vim.log.levels.WARN)
  return nil
end

local function get_list()
  local store = read_store()
  return store and store[vim.fn.getcwd()] or {}
end

-- Returns false rather than overwriting a file that cannot be parsed.
local function set_list(list)
  local store = read_store()
  if not store then
    return false
  end
  store[vim.fn.getcwd()] = list
  vim.fn.mkdir(vim.fn.fnamemodify(data_file, ':h'), 'p')
  vim.fn.writefile({ vim.json.encode(store) }, data_file)
  return true
end

-- Uses :buffer rather than :edit, which fails on a modified current file.
local function open_entry(entry)
  local buf = vim.fn.bufadd(resolve_path(entry))
  vim.bo[buf].buflisted = true
  vim.cmd.buffer(buf)
end

---------------------------------------------------------------------------
-- Floating menu
---------------------------------------------------------------------------

-- Only writes when the menu has been edited.
local function save_menu(buf)
  if not vim.bo[buf].modified then
    return
  end
  local list = {}
  for _, line in ipairs(vim.api.nvim_buf_get_lines(buf, 0, -1, false)) do
    local trimmed = vim.trim(line)
    if trimmed ~= '' then
      table.insert(list, trimmed)
    end
  end
  if set_list(list) then
    vim.bo[buf].modified = false
  end
end

local function close_menu()
  local win, buf = menu.win, menu.buf
  menu.win, menu.buf = nil, nil

  if buf and vim.api.nvim_buf_is_valid(buf) then
    save_menu(buf)
  end
  if win and vim.api.nvim_win_is_valid(win) then
    vim.api.nvim_win_close(win, true)
  end
end

local function open_menu()
  local current_file = normalize_path(vim.api.nvim_buf_get_name(0))
  local lines = get_list()

  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_name(buf, 'bookmarks://menu')
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].buftype = 'acwrite' -- lets :w save the list
  vim.bo[buf].bufhidden = 'wipe'
  vim.bo[buf].filetype = 'bookmarks'
  vim.bo[buf].modified = false

  for i, line in ipairs(lines) do
    if line == current_file then
      vim.api.nvim_buf_set_extmark(buf, highlight_ns, i - 1, 0, {
        end_col = #line,
        hl_group = 'BookmarkCurrentFile',
      })
    end
  end

  local width = math.min(60, vim.o.columns - 4)
  local height = math.min(12, vim.o.lines - 4)
  local win = vim.api.nvim_open_win(buf, true, {
    relative = 'editor',
    row = math.max(0, math.floor((vim.o.lines - height) / 2 - 1)),
    col = math.max(0, math.floor((vim.o.columns - width) / 2)),
    width = width,
    height = height,
    style = 'minimal',
    border = 'rounded',
    title = ' Bookmarks ',
    title_pos = 'center',
  })
  vim.wo[win].number = true
  vim.wo[win].cursorline = true
  menu.buf, menu.win = buf, win

  local opts = { buffer = buf, silent = true, nowait = true }
  vim.keymap.set('n', 'q', close_menu, opts)
  vim.keymap.set('n', '<Esc>', close_menu, opts)
  vim.keymap.set('n', '<CR>', function()
    -- Read the text, not the line number: blank lines are dropped on save.
    local entry = vim.trim(vim.api.nvim_get_current_line())
    close_menu()
    if entry ~= '' then
      open_entry(entry)
    end
  end, opts)

  -- QuitPre saves before :q would otherwise refuse to close an edited menu.
  vim.api.nvim_create_autocmd({ 'BufWriteCmd', 'QuitPre' }, {
    buffer = buf,
    callback = function()
      save_menu(buf)
    end,
  })
  vim.api.nvim_create_autocmd('BufLeave', {
    buffer = buf,
    once = true,
    callback = function()
      if menu.buf == buf then
        close_menu()
      end
    end,
  })
end

---------------------------------------------------------------------------
-- Public API
---------------------------------------------------------------------------

function MarkFile()
  if vim.bo.buftype ~= '' then
    vim.notify('Cannot bookmark non-file buffer', vim.log.levels.WARN)
    return
  end

  local entry = normalize_path(vim.api.nvim_buf_get_name(0))
  if not entry then
    vim.notify('Cannot bookmark unnamed buffer', vim.log.levels.WARN)
    return
  end

  local list = get_list()
  if vim.tbl_contains(list, entry) then
    vim.notify('Already bookmarked: ' .. entry, vim.log.levels.INFO)
    return
  end

  table.insert(list, entry)
  if set_list(list) then
    vim.notify('Bookmarked: ' .. entry, vim.log.levels.INFO)
  end
end

function ListFileMarks()
  if menu.win and vim.api.nvim_win_is_valid(menu.win) then
    close_menu()
    return
  end
  open_menu()
end

-- Returns a function, so it can be passed straight to a keymap.
function GoToBookmark(index)
  return function()
    local entry = get_list()[index]
    if not entry then
      vim.notify('No bookmark at slot ' .. index, vim.log.levels.INFO)
      return
    end
    open_entry(entry)
  end
end
