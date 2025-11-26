local M = {}

function M.setup(opts)
  opts = opts or {}

  if not opts.keymap then
    vim.notify('keymap configuration is required', vim.log.levels.ERROR)
    return
  end

  if opts.keymap.reload then
    if type(opts.keymap.reload) == 'table' then
      for _, object in ipairs(opts.keymap.reload) do
        assert(object.keymap, 'keymap is required in reload configuration')
        assert(object.plugin_name, 'plugin_name is required in reload configuration')

        vim.keymap.set('n', object.keymap, function()
          vim.cmd('Lazy reload ' .. object.plugin_name)
          print('reloaded the "' .. object.plugin_name .. '" plugin.')
        end, { desc = 'reload the "' .. object.plugin_name .. '" plugin.' })
      end
    else
      error 'keymap.reload must be a table of keybinding objects'
    end
  end
end

return M
