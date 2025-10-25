local Terminal = require('toggleterm.terminal').Terminal

local M = {}

M.terminals = {
  float = Terminal:new {
    direction = 'float',
    on_open = function(_)
      vim.cmd 'startinsert!'
    end,
  },
  horizontal = Terminal:new {
    direction = 'horizontal',
    size = 15,
    on_open = function(_)
      vim.cmd 'startinsert!'
    end,
  },
  vertical = Terminal:new {
    direction = 'vertical',
    size = 60,
    on_open = function(_)
      vim.cmd 'startinsert!'
    end,
  },
  -- Specialized terminals
  lazygit = Terminal:new {
    cmd = 'lazygit',
    direction = 'float',
    float_opts = {
      border = 'double',
      width = 120,
      height = 40,
    },
    on_open = function(_)
      vim.cmd 'startinsert!'
    end,
  },
  node = Terminal:new {
    cmd = 'node',
    direction = 'float',
    on_open = function(_)
      vim.cmd 'startinsert!'
    end,
  },
  python = Terminal:new {
    cmd = 'python',
    direction = 'float',
    on_open = function(_)
      vim.cmd 'startinsert!'
    end,
  },
}

-- Toggle functions
function M.toggle_terminal(name)
  if M.terminals[name] then
    M.terminals[name]:toggle()
  else
    print("Terminal '" .. name .. "' not found")
  end
end

-- Send command to specific terminal
function M.send_command(name, cmd)
  if M.terminals[name] then
    local term = M.terminals[name]
    if term:is_open() then
      term:send(cmd)
    else
      term:open()
      term:send(cmd)
    end
  end
end

-- Get or create terminal by ID
function M.get_terminal(id, opts)
  opts = opts or {}
  return Terminal:new(vim.tbl_extend('force', {
    id = id,
    direction = 'float',
  }, opts))
end

return M
