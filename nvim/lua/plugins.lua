local map = vim.api.nvim_set_keymap
local opts = { noremap = true, silent = true }
local sep = vim.fn.execute('echo has("unix")') and '/' or '\\'
local VimPluginsPath = vim.env.HOME..sep..'vimplugins'
local VimPlugins = {}

local function plug(plugin)
	table.insert(VimPlugins, plugin)
end

local function IsEnable(plugin)
	for k, v in pairs(VimPlugins) do
		if v == plugin then return true end
	end
	return false
end

----------------------------------------
-- vim original plugin
----------------------------------------
vim.cmd('packadd cfilter')

----------------------------------------
-- Define load plugin
----------------------------------------
plug('iceberg.vim')
plug('glog.vim')
plug('gr.vim')
plug('unmemorable.vim')
plug('popupmarks.vim')
plug('nexusfile.vim')
plug('stline.vim')
plug('winbuf.vim')
plug('niftybox.vim')

----------------------------------------
-- Define plugin loading configuration
----------------------------------------
local function load_config()
	-- jonathanfilip/vim-lucius
	if IsEnable('vim-lucius') then
		vim.cmd('colorscheme lucius')
		vim.cmd('highlight Search ctermbg=222 ctermfg=0 guibg=moccasin guifg=#484848')
	end

	-- cocoon/iceberg.vim
	if IsEnable('iceberg.vim') then
		vim.cmd('colorscheme iceberg')
		vim.opt.background = "dark"
	end

	-- atsumori123/stline.vim
	if IsEnable('stline.vim') then
--		vim.g.stline_theme = 'monochrome'
		vim.g.stline_theme = 'iceberg'
		map('n', '<leader>1', '<Plug>STLine.Go(1)', opts)
		map('n', '<leader>2', '<Plug>STLine.Go(2)', opts)
		map('n', '<leader>3', '<Plug>STLine.Go(3)', opts)
		map('n', '<leader>4', '<Plug>STLine.Go(4)', opts)
		map('n', '<leader>5', '<Plug>STLine.Go(5)', opts)
		map('n', '<leader>6', '<Plug>STLine.Go(6)', opts)
		map('n', '<leader>7', '<Plug>STLine.Go(7)', opts)
		map('n', '<leader>8', '<Plug>STLine.Go(8)', opts)
		map('n', '<leader>9', '<Plug>STLine.Go(9)', opts)
		map('n', '<leader>0', '<Plug>STLine.Go(10)', opts)
	end

	-- atsumori123/gr.vim
	if IsEnable('gr.vim') then
		map('n', '<leader>g', ':Gr<CR>', opts)
		map('v', '<leader>g', ':Gr<CR>', opts)
	end

	-- atsumori123/unmemorable.vim
	if IsEnable('unmemorable.vim') then
		map('n', '<leader>t', ':Unmemorable<CR>', opts)
		map('v', '<leader>t', ':Unmemorable<CR>', opts)
	end

	-- atsumori123/winbuf.vim
	if IsEnable('winbuf.vim') then
		vim.g.winbuf_switch_all_window = 1
		vim.g.winbuf_shell_type = vim.o.shell
		map('n', '<leader>b', ':<C-u>call buffer#list()<CR>', opts)
		map('n', 'q',         ':<C-u>call buffer#close(0)<CR>', opts)
		map('n', '<C-q>',     ':<C-u>call buffer#close(1)<CR>', opts)
		map('n', '<C-l>',     ':<C-u>call switch_buffer#switch_buffer(1)<CR>', opts)
		map('n', '<C-h>',     ':<C-u>call switch_buffer#switch_buffer(-1)<CR>', opts)
		map('n', '<TAB>',     ':<C-u>call switch_window#switch_window(1)<CR>', opts)
		map('n', '<S-TAB>',   ':<C-u>call switch_window#switch_window(-1)<CR>', opts)
		map('n', '@',         ':<C-u>call switch_window#switch_special_window()<CR>', opts)
		map('n', '<C-w>s',    ':<C-u>call resize_window#resize_window()<CR>', opts)
		map('n', '<C-t>',     ':<C-u>call terminal#toggle_terminal()<CR>', opts)
		map('t', '<C-t>',     [[<C-\><C-n><Cmd>call terminal#toggle_terminal()<CR>]], opts)
		map('n', '<C-p>',     ':<C-u>call quickfix#toggle_preview()<CR>', opts)
		map('n', '<leader>q', ':<C-u>call quickfix#toggle_quickfix()<CR>', opts)
	end

	-- atsumori123/niftybox.vim
	if IsEnable('niftybox.vim') then
		vim.g.niftybox_easymotion_enable = 1
		vim.g.niftybox_taglist_enable = 1
		map('n', 'f',         ':<C-u>call easymotion#start()<CR>', opts)
		map('n', '<F3>',      ':<C-u>call taglist#open()<CR>', opts)
	end

	-- atsumori123/nexusfile.vim
	if IsEnable('nexusfile.vim') then
		map('n', '\\',        ':execute "NXExplorer ".expand("%:p:h")<CR>', opts)
		map('n', '<C-e>',  	  ':execute "NXFinder /home/u26/vimplugins"<CR>', opts)
		map('n', '<leader>l', ':NXMru<CR>', opts)
	end

	-- atsumori123/popupmarks.vim
	if IsEnable('popupmarks.vim') then
		map('n', '<leader>m', ':OpenMarks<CR>', opts)
		map('n', '<leader>M', ':EditMarks Add<CR>', opts)
	end

	-- atsumori123/glog.vim
	if IsEnable('glog.vim') then
		vim.g.gsign_disable = 0
	end

	-- replace
	map('n', '<leader>r', ':<C-u>source ~/vimplugins/scripts.vim/replace.vim<CR>:call Replace("n")<CR>', opts)
	map('x', '<leader>r', ':<C-u>source ~/vimplugins/scripts.vim/replace.vim<CR>:call Replace("v")<CR>', opts)
end

----------------------------------------
-- Define plugin lazy setup
----------------------------------------
local lazy_setup = function()
end

----------------------------------------
-- Plugin add to runtimepath
----------------------------------------
for k, plugin in pairs(VimPlugins) do
	local path = VimPluginsPath .. sep .. plugin
	if vim.fn.isdirectory(path) then
		vim.fn.execute('set runtimepath+=' .. path)
	end
end
load_config()

----------------------------------------
-- Autocmd for plugin lazy setup
----------------------------------------
vim.api.nvim_create_augroup('LazySetup', { clear = true })
vim.api.nvim_create_autocmd({ 'vimenter' }, {
	pattern = {'*'},
	group = 'LazySetup',
	callback = lazy_setup,
})
