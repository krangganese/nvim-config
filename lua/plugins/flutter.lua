return {
  "akinsho/flutter-tools.nvim",
  -- only load when opening Dart files or running Flutter commands/keymaps
  ft = "dart",
  cmd = {
    "FlutterRun",
    "FlutterDevices",
    "FlutterEmulators",
    "FlutterReload",
    "FlutterRestart",
    "FlutterQuit",
    "FlutterOutlineToggle",
    "FlutterLogToggle",
    "FlutterPubGet",
  },
  keys = {
    -- flutter workflow
    { "<leader>Fr", "<cmd>FlutterRun<CR>", desc = "Flutter run" },
    { "<leader>Fd", "<cmd>FlutterDevices<CR>", desc = "Flutter devices" },
    { "<leader>Fe", "<cmd>FlutterEmulators<CR>", desc = "Flutter emulators" },
    { "<leader>Fh", "<cmd>FlutterReload<CR>", desc = "Flutter hot reload" },
    { "<leader>FR", "<cmd>FlutterRestart<CR>", desc = "Flutter hot restart" },
    { "<leader>Fq", "<cmd>FlutterQuit<CR>", desc = "Flutter quit" },
    { "<leader>Fo", "<cmd>FlutterOutlineToggle<CR>", desc = "Flutter outline" },
    { "<leader>Fl", "<cmd>FlutterLogToggle<CR>", desc = "Flutter logs" },
    { "<leader>Fp", "<cmd>FlutterPubGet<CR>", desc = "Flutter pub get" },
  },
  dependencies = {
    "nvim-lua/plenary.nvim",
    -- shared debugger setup lives in debug.lua
    "mfussenegger/nvim-dap",
    "saghen/blink.cmp",
  },
  config = function()
    local client_capabilities = vim.lsp.protocol.make_client_capabilities()
    local capabilities = require("blink.cmp").get_lsp_capabilities(client_capabilities)

    require("flutter-tools").setup({
      ui = {
        border = "rounded",
        notification_style = "native",
      },
      decorations = {
        statusline = {
          app_version = false,
          device = true,
          project_config = false,
        },
      },
      debugger = {
        enabled = true,
        run_via_dap = true,
        exception_breakpoints = {},
      },
      widget_guides = {
        enabled = true, -- draw vertical guide lines connecting parent/child widgets
      },
      closing_tags = {
        highlight = "Comment",
        prefix = "// ", -- show virtual closing labels on nested widget trees
        enabled = true,
      },
      dev_log = {
        enabled = true,
        notify_errors = true,
        open_cmd = "botright 12split",
        focus_on_open = false,
      },
      outline = {
        open_cmd = "30vnew",
        auto_open = false,
      },
      lsp = {
        capabilities = capabilities,
        settings = {
          showTodos = true,
          completeFunctionCalls = true,
          renameFilesWithClasses = "prompt",
          enableSnippets = true,
          updateImportsOnRename = true,
        },
      },
    })

    -- initialize flutter-tools user commands immediately once lazy.nvim loads this spec
    vim.api.nvim_exec_autocmds("BufEnter", { group = "FlutterToolsGroup", pattern = "*.dart" })
  end,
}
