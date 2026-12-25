return {
	{
		"ray-x/lsp_signature.nvim",
		event = "InsertEnter",
		opts = {
			bind = true,
			handler_opts = { border = "rounded" },
			hint_enable = false,
			doc_lines = 4,
			hi_parameter = "LspSignatureActiveParameter",
			toggle_key = "<M-s>",
		},
	},
}
