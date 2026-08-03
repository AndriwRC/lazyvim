-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.keymap.set("n", "<leader>cx", function()
  -- 1. Get all LSP clients attached to the current buffer
  local clients = vim.lsp.get_clients({ bufnr = 0 })

  if #clients == 0 then
    vim.notify("No active LSP clients in this buffer", vim.log.levels.WARN)
    return
  end

  -- 2. Map clients to a list of names for the UI menu
  local client_names = {}
  local client_map = {}
  for _, client in ipairs(clients) do
    table.insert(client_names, client.name)
    client_map[client.name] = client
  end

  -- 3. Prompt the user to select which client to restart
  vim.ui.select(client_names, {
    prompt = "Select LSP client to restart:",
  }, function(choice)
    if not choice then
      return
    end -- User canceled the menu

    local target_client = client_map[choice]
    if target_client then
      -- 4. Gracefully stop only the selected client
      target_client.stop()
      vim.notify("Restarting " .. choice .. "...", vim.log.levels.INFO)

      -- 5. Refresh the buffer a moment later to force a clean respawn
      vim.defer_fn(function()
        vim.cmd("edit")
      end, 150)
    end
  end)
end, { desc = "Select LSP Client to Restart" })
