require("neodev").setup {}
require("mason").setup({ ui = { check_outdated_packages_on_open = false } })

local conform = require("conform")
conform.setup {
  formatters_by_ft = {
    -- c = {},

    go = { "goimports" },

    templ = { "prettierd", "templ" },

    javascript = { "prettierd" },
    typescript = { "prettierd" },
    javascriptreact = { "prettierd" },
    typescriptreact = { "prettierd" },

    markdown = { "prettierd" },

    python = { "isort", "autopep8", timeout_ms = 2000 },
  }
}

vim.diagnostic.config {
  float = {
    focusable = true,
    style = "minimal",
    border = "rounded",
    source = "always",
    header = "",
    prefix = "",
  },
}

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("LspGroup", {}),
  callback = function(args)
    local client = assert(vim.lsp.get_client_by_id(args.data.client_id), "must have valid client")
    client.server_capabilities.semanticTokensProvider = nil

    vim.opt_local.omnifunc = "v:lua.vim.lsp.omnifunc"

    local set = vim.keymap.set

    set("n", "gd", vim.lsp.buf.definition)
    set("n", "gr", vim.lsp.buf.references)
    set("n", "gD", vim.lsp.buf.declaration)
    set("n", "gT", vim.lsp.buf.type_definition)
    set("n", "K", vim.lsp.buf.hover)
    set("i", "<C-s>", vim.lsp.buf.signature_help)

    set("n", "[d", vim.diagnostic.goto_next)
    set("n", "]d", vim.diagnostic.goto_prev)
    set("n", "<leader>dq", vim.diagnostic.setqflist)

    set("n", "<space>rn", vim.lsp.buf.rename)
    set("n", "<space>ca", vim.lsp.buf.code_action)
    set("n", "<leader>f", function()
      conform.format {
        lsp_format = "first",
        quiet = true,
      }
    end)
  end,
})

vim.api.nvim_create_autocmd("BufWritePre", {
  group = vim.api.nvim_create_augroup("FormatOnSaveGroup", {}),
  callback = function()
    conform.format {
      lsp_format = "first",
      quiet = true,
    }
  end,
})

require("mason-tool-installer").setup {
  ensure_installed = {
    { "lua-language-server",         version = "3.13.0" },

    { "gopls",                       version = "v0.24.0" },
    { "goimports",                   version = "v0.27.0" },

    -- { "templ",                       version = "v0.2.793" },

    -- { "html-lsp",                    version = "4.10.0" },
    { "emmet-language-server",       version = "2.6.0" },
    { "tailwindcss-language-server", version = "0.0.27" },
    -- { "htmx-lsp",                    version = "0.1.0" },

    { "typescript-language-server",  version = "4.3.3" },
    { "prettierd",                   version = "0.25.4" },

    { "basedpyright",                version = "1.12.3" },
    { "isort",                       version = "5.13.2" },
    { "autopep8",                    version = "2.3.1" },

    { "jsonls",                      version = "4.10.0" },

    { "clangd",                      version = "19.1.2" },

    { "ols",                         version = "dev-2025-11" },

    { "arduino-language-server",     version = "0.7.7" },
  },
  auto_update = false,
}

local lspconfig = require("lspconfig")
local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities.textDocument.completion.completionItem.snippetSupport = true
capabilities.textDocument.semanticTokens = nil
capabilities.workspace.semanticTokens = nil

lspconfig.lua_ls.setup {
  capabilities = capabilities,
}

lspconfig.gopls.setup {
  capabilities = capabilities,
}

lspconfig.templ.setup {
  capabilities = capabilities,
}

lspconfig.html.setup {
  capabilities = capabilities,
}

lspconfig.emmet_language_server.setup {
  capabilities = capabilities,
  filetypes = vim.list_extend(require("lspconfig.server_configurations.emmet_language_server").default_config.filetypes, { "templ" }),
  init_options = {
    includeLanguages = {
      javascriptreact = "html",
      typescriptreact = "html",
    },
  },
}
lspconfig.tailwindcss.setup {
  capabilities = capabilities,
}
-- lspconfig.htmx.setup {
--   capabilities = capabilities,
-- }

lspconfig.ts_ls.setup {
  capabilities = capabilities,
  settings = {
    diagnostics = {
      ignoredCodes = { 80006, },
    },
  },
}

lspconfig.basedpyright.setup {
  capabilities = capabilities,
  settings = {
    basedpyright = {
      analysis = {
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        diagnosticMode = "workspace",
      },
    },
  },
}

lspconfig.jsonls.setup {
  capabilities = capabilities,
  settings = {
    json = {
      schemas = require("schemastore").json.schemas(),
      validate = { enable = true },
    },
  },
}

-- lspconfig.clangd.setup {
--   capabilities = capabilities,
--   filetypes = { "c", "cpp", "objc", "objcpp", "cuda" },
-- }

lspconfig.ols.setup {
  capabilities = capabilities,
}

lspconfig.arduino_language_server.setup {
  capabilities = capabilities,
  cmd = {
    "arduino-language-server",
    -- "-cli", "/opt/homebrew/bin/arduino-cli",
    "-fqbn", "arduino:renesas_uno:unor4wifi",
    "-cli-config", vim.fn.expand "~/Library/Arduino15/arduino-cli.yaml",
  },
  filetypes = { "arduino" },
}


-- local configs = require("lspconfig.configs")
-- local util = require("lspconfig.util")
-- configs.protobuf_language_server = {
--   default_config = {
--     cmd = { "protobuf-language-server" },
--     filetypes = { "proto", "cpp" },
--     root_dir = util.root_pattern(".git"),
--     single_file_support = true,
--     settings = {
--       -- ["additional-proto-dirs"] = [
--       --     -- path to additional protobuf directories
--       --     -- "vendor",
--       --     -- "third_party",
--       -- ]
--     },
--   }
-- }
-- lspconfig.protobuf_language_server.setup {
--   capabilities = capabilities,
-- }
