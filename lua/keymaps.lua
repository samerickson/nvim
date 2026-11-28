local map = vim.keymap.set

-- Quit all
map('n', '<leader>qq', '<cmd>qa<cr>', { desc = 'Quit All', silent = true })

-- Move to window using the <ctrl> hjkl keys
-- map('n', '<C-h>', '<C-w>h', { desc = 'Go to Left Window' })
-- map('n', '<C-j>', '<C-w>j', { desc = 'Go to Lower Window' })
-- map('n', '<C-k>', '<C-w>k', { desc = 'Go to Upper Window' })
-- map('n', '<C-l>', '<C-w>l', { desc = 'Go to Right Window' })

-- Map <A-j>, <A-k>, <A-h>, <A-l> to navigate between windows in any modes
map({ 't', 'i' }, '<A-h>', '<C-\\><C-n><C-w>h')
map({ 't', 'i' }, '<A-j>', '<C-\\><C-n><C-w>j')
map({ 't', 'i' }, '<A-k>', '<C-\\><C-n><C-w>k')
map({ 't', 'i' }, '<A-l>', '<C-\\><C-n><C-w>l')
map({ 'n' }, '<A-h>', '<C-w>h')
map({ 'n' }, '<A-j>', '<C-w>j')
map({ 'n' }, '<A-k>', '<C-w>k')
map({ 'n' }, '<A-l>', '<C-w>l')

-- Resize window using <ctrl> arrow keys
map('n', '<C-Up>', '<cmd>resize +2<cr>', { desc = 'Increase Window Height' })
map('n', '<C-Down>', '<cmd>resize -2<cr>', { desc = 'Decrease Window Height' })
map('n', '<C-Left>', '<cmd>vertical resize -2<cr>', { desc = 'Decrease Window Width' })
map('n', '<C-Right>', '<cmd>vertical resize +2<cr>', { desc = 'Increase Window Width' })

-- Move Lines
map('n', '<A-Up>', "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = 'Move Up' })
map('n', '<A-k>', "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = 'Move Up' })
map('i', '<A-Up>', "<cmd>execute 'move .-' . (v:count1 + 1)<cr><C-o>==", { desc = 'Move Up' })
map('i', '<A-k>', "<cmd>execute 'move .-' . (v:count1 + 1)<cr><C-o>==", { desc = 'Move Up' })

map('n', '<A-j>', "<cmd>execute 'move .+' . v:count1<cr>==", { desc = 'Move Down' })
map('n', '<A-Down>', "<cmd>execute 'move .+' . v:count1<cr>==", { desc = 'Move Down' })
map('i', '<A-j>', "<cmd>execute 'move .+' . v:count1<cr><C-o>==", { desc = 'Move Down' })
map('i', '<A-Down>', "<cmd>execute 'move .+' . v:count1<cr><C-o>==", { desc = 'Move Down' })

map('n', '<A-k>', '<cmd>move .-2<CR>==', { silent = true })
map('n', '<A-j>', '<cmd>move .+1<CR>==', { silent = true })

map('i', '<A-k>', '<Esc><cmd>move .-2<CR>==gi', { silent = true })
map('i', '<A-j>', '<Esc><cmd>move .+1<CR>==gi', { silent = true })

map('v', '<A-j>', ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", { desc = 'Move Down' })
map('v', '<A-k>', ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", { desc = 'Move Up' })
map('v', '<A-Down>', ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", { desc = 'Move Down' })
map('v', '<A-Up>', ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", { desc = 'Move Up' })

map('i', '<C-Space>', '<C-x><C-o>', { desc = 'Trigger auto complete' })

map('n', '<C-g>', function()
    local file = vim.fn.fnamemodify(vim.fn.expand '%', ':p:~:.'):gsub('\r', '')
    vim.fn.setreg('+', file)

    vim.notify('Copied file name to clipboard\n: ' .. file, vim.log.levels.INFO)
end, { desc = 'Copy name of file to clipboard' })

map('n', '<C-t>', function()
    local file = vim.fn.fnamemodify(vim.fn.expand '%', ':p:~:.'):gsub('\r', '')

    local test_file = ''

    if file:match '%.test.ts' then
        test_file = file
    elseif file:match '%.ts' then
        test_file = file:gsub('%.ts$', '.test.ts')
    elseif file:match '%.vue' then
        test_file = file:gsub('%.vue$', '.test.ts')
    end
    vim.fn.setreg('+', 'npm run test:unit -- ' .. test_file)
    vim.notify('Copied test file name to clipboard\n: ' .. file, vim.log.levels.INFO)
end)

map('v', '<', '<gv')
map('v', '>', '>gv')

--- Jumps between diagnostics with an optional severity filter.
---@param next boolean when true, jump to next; when false, jump to previous
---@param severity? 'ERROR'|'WARN'|'INFO'|'HINT' optional severity key from `vim.diagnostic.severity`
---@return fun():nil callback to execute the jump
local diagnostic_jump = function(next, severity)
    local sev = severity and vim.diagnostic.severity[severity] or nil
    return function()
        vim.diagnostic.jump { count = next and 1 or -1, severity = sev }
    end
end

map('n', '<leader>cd', vim.diagnostic.open_float, { desc = 'Line Diagnostics' })
map('n', ']d', diagnostic_jump(true), { desc = 'Next Diagnostic' })
map('n', '[d', diagnostic_jump(false), { desc = 'Prev Diagnostic' })
map('n', ']e', diagnostic_jump(true, 'ERROR'), { desc = 'Next Error' })
map('n', '[e', diagnostic_jump(false, 'ERROR'), { desc = 'Prev Error' })
map('n', ']w', diagnostic_jump(true, 'WARN'), { desc = 'Next Warning' })
map('n', '[w', diagnostic_jump(false, 'WARN'), { desc = 'Prev Warning' })

map('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit Terminal Mode' })
map('t', '<c-k>', '<C-\\><C-n><C-w>k', { desc = 'Window up' })

map({ 'v', 'x' }, '<leader>t', function()
    require('samerickson.translate').translate_selection 'fr'
end, { desc = 'Translate selection to French' })

map('n', '<leader>bh', function()
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
        if vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].buflisted and vim.fn.bufwinid(buf) == -1 then
            vim.api.nvim_buf_delete(buf, { force = false })
        end
    end
end, { desc = 'Delete hidden buffers' })

map('n', '<F3>', 'i<C-R>=strftime("%Y-%m-%d %a %I:%M %p")<CR><Esc>')
map('i', '<F3>', '<C-R>=strftime("%Y-%m-%d %a %I:%M %p")<CR>')

map('n', '<F5>', '<cmd>restart<cr>')

local function handle_url()
    local line = vim.api.nvim_get_current_line()
    local uri = line:match '[a-z]*://[^ >,;\'"]*'

    if uri then
        vim.ui.open(uri)
    else
        vim.notify('No URI found in line.', vim.log.levels.INFO)
    end
end

map('n', 'gx', handle_url, { desc = 'Open URL' })
map({ 'n', 'i', 'c' }, '<C-S-Insert>', '<C-R>+')

vim.keymap.set({ 'n', 't', 'v', 'i', 'x' }, '<A-t>', function()
    require('samerickson.terminal').toggle_float_terminal()
end, { desc = 'Toggle terminal' })

vim.keymap.set({ 'n' }, '<leader>gg', function()
    require('samerickson.terminal').toggle_lazygit_float_terminal()
end, { desc = 'Toggle terminal' })

vim.keymap.set({ 'n', 'i', 'v', 'x', 't' }, '<C-/>', function()
    require('samerickson.terminal').toggle_bottom_terminal()
end, { desc = 'Toggle terminal' })
