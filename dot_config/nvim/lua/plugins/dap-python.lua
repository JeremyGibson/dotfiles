return {
  -- DAP core
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
      "theHamsta/nvim-dap-virtual-text",
    },
    keys = {
      { "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "Toggle Breakpoint" },
      { "<leader>dc", function() require("dap").continue() end, desc = "Continue" },
      { "<leader>dC", function() require("dap").run_to_cursor() end, desc = "Run to Cursor" },
      { "<leader>di", function() require("dap").step_into() end, desc = "Step Into" },
      { "<leader>do", function() require("dap").step_over() end, desc = "Step Over" },
      { "<leader>dO", function() require("dap").step_out() end, desc = "Step Out" },
      { "<leader>dr", function() require("dap").repl.toggle() end, desc = "Toggle REPL" },
      { "<leader>ds", function() require("dap").session() end, desc = "Session" },
      { "<leader>dt", function() require("dap").terminate() end, desc = "Terminate" },
      { "<leader>du", function() require("dapui").toggle() end, desc = "Toggle UI" },
    },
    config = function()
      local dap = require("dap")
      local dapui = require("dapui")

      -- DAP UI setup
      dapui.setup()

      -- Virtual text setup
      require("nvim-dap-virtual-text").setup()

      -- Auto open/close UI
      dap.listeners.after.event_initialized["dapui_config"] = function()
        dapui.open()
      end
      dap.listeners.before.event_terminated["dapui_config"] = function()
        dapui.close()
      end
      dap.listeners.before.event_exited["dapui_config"] = function()
        dapui.close()
      end

      -- Icons
      vim.fn.sign_define("DapBreakpoint", { text = "🔴", texthl = "", linehl = "", numhl = "" })
      vim.fn.sign_define("DapStopped", { text = "▶️", texthl = "", linehl = "", numhl = "" })
    end,
  },

  -- Python DAP
  {
    "mfussenegger/nvim-dap-python",
    dependencies = { "mfussenegger/nvim-dap" },
    ft = "python",
    config = function()
      local dap_python = require("dap-python")

      -- Use the Python from your virtual environment
      -- This will work for local Python projects
      local venv_path = vim.fn.getcwd() .. "/.venv/bin/python"
      if vim.fn.filereadable(venv_path) == 1 then
        dap_python.setup(venv_path)
      else
        -- Fallback to system python with debugpy
        dap_python.setup("python")
      end

      -- Add custom configuration for Django in Docker
      local dap = require("dap")

      -- Django Docker remote debugging configuration
      table.insert(dap.configurations.python, {
        type = "python",
        request = "attach",
        name = "Docker: Attach to Django",
        connect = {
          host = "localhost",
          port = 5678,
        },
        pathMappings = {
          {
            localRoot = vim.fn.getcwd(),
            remoteRoot = "/app",
          },
        },
        justMyCode = false,
      })

      -- Django Docker remote debugging for Celery Worker
      table.insert(dap.configurations.python, {
        type = "python",
        request = "attach",
        name = "Docker: Attach to Celery Worker",
        connect = {
          host = "localhost",
          port = 5679,
        },
        pathMappings = {
          {
            localRoot = vim.fn.getcwd(),
            remoteRoot = "/app",
          },
        },
        justMyCode = false,
      })

      -- Local Django development server
      table.insert(dap.configurations.python, {
        type = "python",
        request = "launch",
        name = "Django: Local runserver",
        program = vim.fn.getcwd() .. "/manage.py",
        args = { "runserver", "0.0.0.0:8000" },
        django = true,
        justMyCode = false,
      })

      -- Generic Python file
      table.insert(dap.configurations.python, {
        type = "python",
        request = "launch",
        name = "Python: Current File",
        program = "${file}",
        console = "integratedTerminal",
        justMyCode = false,
      })

      -- Keymaps for Python-specific debugging
      vim.keymap.set("n", "<leader>dpt", function()
        require("dap-python").test_method()
      end, { desc = "Debug Python Test Method" })

      vim.keymap.set("n", "<leader>dpc", function()
        require("dap-python").test_class()
      end, { desc = "Debug Python Test Class" })
    end,
  },
}
