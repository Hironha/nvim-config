return {
	{
		"saghen/blink.cmp",
		opts = function(_, opts)
			opts.sources = opts.sources or {}
			opts.sources.default = { "lsp", "path", "buffer" }

			-- Prevent LSP from falling back to another source.
			opts.sources.providers = opts.sources.providers or {}
			opts.sources.providers.lsp = opts.sources.providers.lsp or {}
			opts.sources.providers.lsp.fallbacks = {}
		end,
	},
}
