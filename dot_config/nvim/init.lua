-- Remove unused plugins
local disabled_built_ins = {
	"netrw",
	"netrwPlugin",
	"netrwSettings",
	"netrwFileHandlers",
	"vimball",
	"vimballPlugin"
}

for _, plugin in pairs(disabled_built_ins) do
	vim.g["loaded_" .. plugin] = 1
end

require('common')
require('mappings')

local basedir = 'config'
local fd = vim.loop.fs_scandir(vim.fn.stdpath('config') .. '/lua/' .. basedir )
for name in
  function() return vim.loop.fs_scandir_next(fd) end
  do if string.match( name, '.lua$' ) then
        require( basedir .. '.' .. name:gsub('.lua\z', ''))
     end
  end

