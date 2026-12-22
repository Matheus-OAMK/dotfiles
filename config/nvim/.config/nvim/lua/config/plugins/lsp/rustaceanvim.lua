-- rustaceanvim manages rust-analyzer itself (rust_analyzer is excluded from
-- mason-lspconfig's automatic_enable so there is only one client).
-- The binary is still installed through mason (see mason.lua).
return {
	"mrcjkb/rustaceanvim",
	version = "^9",
	lazy = false, -- the plugin lazy-loads itself on rust filetypes

	init = function()
		vim.g.rustaceanvim = {
			server = {
				on_attach = function(_, bufnr)
					local function map(lhs, cmd, desc)
						vim.keymap.set("n", lhs, function()
							vim.cmd.RustLsp(cmd)
						end, { buffer = bufnr, desc = "Rust: " .. desc })
					end
					-- Override the generic <leader>ca from core/lsp.lua to get
					-- rust-analyzer's grouped actions. core/lsp.lua re-maps it on every
					-- LspAttach (e.g. when Copilot attaches after rust-analyzer), so
					-- re-apply ours after each attach to this buffer.
					local function map_code_action()
						if vim.api.nvim_buf_is_valid(bufnr) then
							map("<leader>ca", "codeAction", "[C]ode [A]ction")
						end
					end
					map_code_action()
					vim.api.nvim_create_autocmd("LspAttach", {
						group = vim.api.nvim_create_augroup("rustaceanvim-keymaps-" .. bufnr, { clear = true }),
						buffer = bufnr,
						callback = function()
							vim.schedule(map_code_action)
						end,
					})
					map("<leader>rr", "runnables", "Runnables")
					map("<leader>rt", "testables", "Testables")
					map("<leader>re", "expandMacro", "Expand macro")
					map("<leader>rx", "explainError", "Explain error")
					-- not <leader>rc: iron.nvim owns it (send motion) and <leader>rcl (clear)
					map("<leader>rC", "openCargo", "Open Cargo.toml")
					map("<leader>rp", "parentModule", "Parent module")
				end,
				default_settings = {
					["rust-analyzer"] = {
						cargo = {
							-- Own target dir: avoids blocking on terminal `cargo` locks
							targetDir = true,
							-- Deliberately NOT allFeatures: some crates have mutually exclusive
							-- / hardware-specific (cuda, onnx...) features.
							buildScripts = { enable = true },
						},
						-- plain `cargo check` on save; clippy is much heavier
						check = { command = "check" },
						procMacro = {
							enable = true,
							ignored = {
								["async-trait"] = { "async_trait" },
								["napi-derive"] = { "napi" },
								["async-recursion"] = { "async_recursion" },
							},
						},
						files = {
							exclude = {
								".direnv",
								".git",
								".jj",
								"node_modules",
								"target",
								"website",
								".venv",
								"venv",
							},
							-- avoids "Roots Scanned" hanging on large workspaces
							watcher = "client",
						},
					},
				},
			},
		}
	end,
}
