vim.api.nvim_create_user_command('Create Functional React Component', function()
  local component = 'Component'
  local snippet = {
    "import React from 'react';",
    '',
    'interface ' .. component .. 'Props {}',
    '',
    'const ' .. component .. ': React.FC<' .. component .. 'Props> = (props) => {',
    'return <div>' .. component .. ' content goes here</div>;',
    '}',
    '',
    'export default ' .. component .. ';',
  }
  vim.api.nvim_buf_set_text(0, 0, 0, 0, 0, snippet)
end, { nargs = 0 })

vim.keymap.set('n', '<Leader>rfc', vim.cmd['Create Functional React Component'])

vim.api.nvim_create_user_command('Map React Components', function()
  local args
  vim.ui.input({
    prompt = 'Enter the condition, iterable, and component name separated by whitespace or hit enter for defaults (i.e. buttons.length, buttons, Button): ',
    default = 'condition arr Component',
  }, function(input)
    local t = {}
    if input then
      for substr in string.gmatch(input, '%w+') do
        print(substr)
        table.insert(t, substr)
      end
    end
    args = t
  end)
  local rest = string.sub(args[2], 1, -2)
  local snippet = {
    '{',
    '' .. args[1] .. ' && (',
    '' .. args[2] .. '.map(({ id, ' .. rest .. ' }: ' .. args[3] .. 'Props, i: number) => (<' .. args[3] .. ' key={id} {...' .. rest .. '}/>))',
    '}',
  }
  local current_line = vim.api.nvim_win_get_cursor(0)[1] - 1 -- 0-indexed line
  local current_col = vim.api.nvim_win_get_cursor(0)[2] -- 0-indexed column
  vim.api.nvim_buf_set_text(0, current_line, current_col, current_line, current_col, snippet)
end, { nargs = 0 })

vim.keymap.set('n', '<Leader>mrc', vim.cmd['Map React Components'])
