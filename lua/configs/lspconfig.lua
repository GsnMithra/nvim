local on_attach = require("nvchad.configs.lspconfig").on_attach
local on_init = require("nvchad.configs.lspconfig").on_init
local capabilities = require("nvchad.configs.lspconfig").capabilities

local lspconfig = require "lspconfig"
local servers = { "html", "cssls", "rust_analyzer", "tailwindcss", "pyright", "biome", "emmet_ls", "gopls" }

for _, lsp in ipairs(servers) do
    lspconfig[lsp].setup {
        on_attach = on_attach,
        on_init = on_init,
        capabilities = capabilities,
    }
end

lspconfig.gopls.setup {
    on_attach = on_attach,
    on_init = on_init,
    capabilities = capabilities,
}

lspconfig.emmet_ls.setup {
    on_attach = on_attach,
    on_init = on_init,
    capabilities = capabilities,
}

lspconfig.pyright.setup {
    on_attach = on_attach,
    on_init = on_init,
    capabilities = capabilities,
}

lspconfig.rust_analyzer.setup {
    on_attach = on_attach,
    on_init = on_init,
    capabilities = capabilities,
}

lspconfig.tailwindcss.setup {
    on_attach = on_attach,
    on_init = on_init,
    capabilities = capabilities,
}

lspconfig.biome.setup {
    on_attach = on_attach,
    on_init = on_init,
    capabilities = capabilities,
}
