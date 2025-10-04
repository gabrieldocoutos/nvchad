require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls", "eslint"  }
vim.lsp.enable(servers)

local lspconfig = require("lspconfig")


lspconfig.eslint.setup({ codeAction = { codeActionOnSave = { enabled = true } } })
lspconfig.ts_ls.setup {
  filetypes = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
  cmd = { "typescript-language-server", "--stdio" },
  on_attach = function(client, bufnr)
    -- Disable formatting (if you use prettier/eslint instead)
    client.server_capabilities.documentFormattingProvider = false
  end,
  root_dir = lspconfig.util.root_pattern("package.json", "tsconfig.json", "jsconfig.json", ".git"),
}


-- read :h vim.lsp.config for changing options of lsp servers 
