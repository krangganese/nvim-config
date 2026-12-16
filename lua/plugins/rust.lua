return {
  -- Rust IDE features; rustaceanvim manages rust-analyzer itself (like flutter-tools does for dartls)
  {
    "mrcjkb/rustaceanvim",
    version = "^9",
    -- the plugin already loads per filetype on its own; lazy-loading it is unsupported upstream
    lazy = false,
    dependencies = {
      -- shared debugger setup lives in debug.lua; codelldb (via mason) is auto-detected
      "mfussenegger/nvim-dap",
      "saghen/blink.cmp",
    },
    keys = {
      -- rust-analyzer powered workflow
      { "<leader>Rr", "<cmd>RustLsp runnables<CR>", desc = "Rust runnables" },
      { "<leader>Rt", "<cmd>RustLsp testables<CR>", desc = "Rust testables" },
      { "<leader>Rd", "<cmd>RustLsp debuggables<CR>", desc = "Rust debuggables" },
      { "<leader>Rm", "<cmd>RustLsp expandMacro<CR>", desc = "Expand macro" },
      { "<leader>Re", "<cmd>RustLsp explainError<CR>", desc = "Explain error" },
      { "<leader>RD", "<cmd>RustLsp renderDiagnostic<CR>", desc = "Render diagnostic" },
      { "<leader>Rc", "<cmd>RustLsp openCargo<CR>", desc = "Open Cargo.toml" },
      { "<leader>Rp", "<cmd>RustLsp parentModule<CR>", desc = "Parent module" },

      -- cargo terminal runners
      {
        "<leader>Rb",
        "<cmd>w<CR><cmd>botright 12split | term cargo build<CR>",
        desc = "Cargo build",
      },
      {
        "<leader>Rl",
        "<cmd>w<CR><cmd>botright 12split | term cargo clippy<CR>",
        desc = "Cargo clippy",
      },
    },
    init = function()
      -- a function so blink.cmp is only required when the first Rust buffer opens
      vim.g.rustaceanvim = function()
        local client_capabilities = vim.lsp.protocol.make_client_capabilities()
        local capabilities = require("blink.cmp").get_lsp_capabilities(client_capabilities)

        return {
          server = {
            capabilities = capabilities,
            default_settings = {
              ["rust-analyzer"] = {
                cargo = { allFeatures = true },
                -- report clippy lints as diagnostics on save
                check = { command = "clippy" },
              },
            },
          },
        }
      end
    end,
  },

  -- crate versions, updates & completion inside Cargo.toml (served as an in-process LSP for blink.cmp)
  {
    "saecki/crates.nvim",
    tag = "stable",
    event = { "BufRead Cargo.toml" },
    opts = {
      lsp = {
        enabled = true,
        actions = true,
        completion = true,
        hover = true,
      },
    },
  },
}
