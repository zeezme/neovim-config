return {
  {
    "jay-babu/mason-nvim-dap.nvim",
    dependencies = { "mfussenegger/nvim-dap" },
    config = function()
      require("mason-nvim-dap").setup({
        ensure_installed = { "js" },
        automatic_setup = false, -- Desativa as configs automáticas
        handlers = {},
      })
    end,
  },
  {
    "mfussenegger/nvim-dap",
    config = function()
      local dap = require("dap")
      
      -- Adapter Node.js
      dap.adapters.node2 = {
        type = "executable",
        command = "node",
        args = { os.getenv("HOME") .. "/.local/share/nvim/mason/packages/node-debug2-adapter/out/src/nodeDebug.js" },
      }
      
      -- Suas configs personalizadas
      dap.configurations.javascript = {
        {
          name = "Debug Batata",
          type = "node2",
          request = "launch",
          program = "${workspaceFolder}/node_modules/.bin/nest",
          args = { "start", "--watch", "--debug" },
          cwd = vim.fn.getcwd(),
          skipFiles = { "<node_internals>/**" },
          autoAttachChildProcesses = true,
          console = "integratedTerminal",
          sourceMaps = true,
        },
        {
          name = "Jest Tests",
          type = "node2",
          request = "launch",
          program = "${workspaceFolder}/node_modules/.bin/jest",
          args = {
            "--runInBand",
            "--watchAll=false",
            "--testNamePattern", "${jest.testNamePattern}",
            "--runTestsByPath", "${jest.testFile}",
          },
          cwd = "${workspaceFolder}",
          console = "integratedTerminal",
          internalConsoleOptions = "neverOpen",
        }
      }
      
      -- Copia para outras linguagens
      dap.configurations.typescript = dap.configurations.javascript
      dap.configurations.typescriptreact = dap.configurations.javascript
      dap.configurations.javascriptreact = dap.configurations.javascript
      
      -- Atalhos
      vim.keymap.set("n", "<F5>", dap.continue, { desc = "DAP Continue" })
      vim.keymap.set("n", "<F10>", dap.step_over, { desc = "DAP Step Over" })
      vim.keymap.set("n", "<F11>", dap.step_into, { desc = "DAP Step Into" })
      vim.keymap.set("n", "<F12>", dap.step_out, { desc = "DAP Step Out" })
      vim.keymap.set("n", "<Leader>db", dap.toggle_breakpoint, { desc = "Toggle Breakpoint" })
    end,
  },
}