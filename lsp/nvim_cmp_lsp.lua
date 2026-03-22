-- lsp启用
local capabilities = require("cmp_nvim_lsp").default_capabilities()

local function set_python_path(command)
	local path = command.args
	local clients = vim.lsp.get_clients({
		bufnr = vim.api.nvim_get_current_buf(),
		name = "pyright",
	})
	for _, client in ipairs(clients) do
		if client.settings then
			client.settings.python =
				vim.tbl_deep_extend("force", client.settings.python --[[@as table]], { pythonPath = path })
		else
			client.config.settings =
				vim.tbl_deep_extend("force", client.config.settings, { python = { pythonPath = path } })
		end
		client:notify("workspace/didChangeConfiguration", { settings = nil })
	end
end

vim.lsp.config("clangd", {
	cmd = { "clangd", "--background-index" },
	filetypes = { "c", "h", "cpp", "objc", "objcpp", "cuda" },
	capabilities = capabilities,
	root_markers = {
		".clangd",
		".clang-tidy",
		".clang-format",
		"compile_commands.json",
		"compile_flags.txt",
		"configure.ac",
		".git",
	},
})

vim.lsp.config("lua_ls", {
	capabilities = capabilities,
	filetypes = { "lua" },
	root_markers = {
		{ ".emmyrc.json", ".luarc.json", ".luarc.jsonc" },
		{ ".luacheckrc", ".stylua.toml", "stylua.toml", "selene.toml", "selene.yml" },
		{ ".git" },
	},
	settings = {
		Lua = {
			codeLens = {
				enable = true,
			},
			hint = {
				enable = true,
				semicolon = "Disable",
			},
		},
	},
})

-- css-lsp | cssls
vim.lsp.config("cssls", {
	cmd = { "vscode-css-language-server", "--stdio" },
	filetypes = { "css", "scss", "less" },
	init_options = {
		provideFormatter = true,
	},
	root_markers = { "package.json", ".git" },
	settings = {
		css = {
			validate = true,
		},
		less = {
			validate = true,
		},
		scss = {
			validate = true,
		},
	},
})

-- html-lsp | html
vim.lsp.config("html", {
	cmd = { "vscode-html-language-server", "--stdio" },
	filetypes = { "html" },
	init_options = {
		configurationSection = { "html", "css", "javascript" },
		embeddedLanguages = {
			css = true,
			html = true,
			javascript = true,
		},
		provideFormatter = true,
	},
	root_markers = { "package.json", ".git" },
	settings = {},
})

-- bash-language-server | bashls
vim.lsp.config("bashls", {
	filetypes = { "bash", "zsh", "sh" },
	cmd = { "bash-language-server", "start" },
	root_markers = { ".git" },
	capabilities = capabilities,
})

-- typescript-language-server | ts_ls
vim.lsp.config("ts_ls", {
	filetypes = { "javascript", "javascriptreact", "javascript.jsx", "typescript", "typescriptreact", "typescript.tsx" },
	capabilities = capabilities,
	cmd = { "typescript-language-server", "--stdio" },
	init_options = {
		hostInfo = "neovim",
	},
})

-- json-lsp | jsonls
vim.lsp.config("jsonls", {
	filetypes = { "json", "jsonc" },
	init_options = {
		provideFormatter = true,
	},
	root_markers = { ".git" },
})

vim.lsp.config("pyright", {
	filetypes = { "python" },
	cmd = { "pyright-langserver", "--stdio" },
	capabilities = capabilities,
	root_markers = {
		"pyrightconfig.json",
		"pyproject.toml",
		"setup.py",
		"setup.cfg",
		"requirements.txt",
		"Pipfile",
		".git",
	},
	settings = {
		python = {
			analysis = {
				autoSearchPaths = true,
				diagnosticMode = "openFilesOnly",
				useLibraryCodeForTypes = true,
			},
		},
	},
	on_attach = function(client, bufnr)
		vim.api.nvim_buf_create_user_command(bufnr, "LspPyrightOrganizeImports", function()
			local params = {
				command = "pyright.organizeimports",
				arguments = { vim.uri_from_bufnr(bufnr) },
			}
			-- Using client.request() directly because "pyright.organizeimports" is private
			-- (not advertised via capabilities), which client:exec_cmd() refuses to call.
			-- https://github.com/neovim/neovim/blob/c333d64663d3b6e0dd9aa440e433d346af4a3d81/runtime/lua/vim/lsp/client.lua#L1024-L1030
			---@diagnostic disable-next-line: param-type-mismatch
			client.request("workspace/executeCommand", params, nil, bufnr)
		end, {
			desc = "Organize Imports",
		})
		vim.api.nvim_buf_create_user_command(bufnr, "LspPyrightSetPythonPath", set_python_path, {
			desc = "Reconfigure pyright with the provided python path",
			nargs = 1,
			complete = "file",
		})
	end,
})

vim.lsp.enable("vue_ls", {
	cmd = { "vue-language-server", "--stdio" },
	filetypes = { "vue" },
	root_markers = { "package.json" },
})

vim.lsp.enable("qmlls", {
	filetypes = { "qml" },
})

--vim.lsp.enable("clangd_cmp_nvim_lsp")

-- local lspconfig_status, lspconfig = pcall(require, "lspconfig")
--
-- lspconfig["html"].setup({
--     capabilities = capabilities,
-- })
