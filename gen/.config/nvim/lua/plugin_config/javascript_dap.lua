local dap = require("dap")
local dapui = require("dapui")

-- JavaScript / TypeScript debug adapter
dap.adapters["pwa-node"] = {
  type = "server",
  host = "127.0.0.1",
  port = "${port}",
  executable = {
    command = "js-debug-adapter",
    args = { "${port}" },
  },
}

-- JavaScript and TypeScript launch configurations
for _, language in ipairs({
  "javascript",
  "typescript",
  "javascriptreact",
  "typescriptreact",
}) do
  dap.configurations[language] = {
    {
      name = "Launch current file",
      type = "pwa-node",
      request = "launch",
      program = "${file}",
      cwd = "${workspaceFolder}",
      runtimeExecutable = "node",
      sourceMaps = true,
      skipFiles = {
        "<node_internals>/**",
        "**/node_modules/**",
      },
    },
    {
      name = "Attach to Node.js",
      type = "pwa-node",
      request = "attach",
      address = "127.0.0.1",
      port = 9229,
      cwd = "${workspaceFolder}",
      sourceMaps = true,
    },
  }
end

-- Automatically open / close debugging UI
dap.listeners.after.event_initialized["dapui_config"] = function()
  dapui.open()
end

dap.listeners.before.event_terminated["dapui_config"] = function()
  dapui.close()
end

dap.listeners.before.event_exited["dapui_config"] = function()
  dapui.close()
end