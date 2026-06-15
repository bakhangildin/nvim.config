local cmd = "MakeTerminals"
pcall(vim.api.nvim_del_user_command, cmd)
vim.api.nvim_create_user_command(cmd, function(args)
  local str = args.args
  if str == "" then
    str = "1"
  end
  local n = tonumber(str)

  vim.cmd(":tabnew +:term")
  for _ = 1, n - 1 do
    vim.cmd(":sp +:term")
  end
end, { nargs = "?" })
