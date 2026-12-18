local M = {}

local U = require("utils")

-- TODO: This is a bit of a hack, but it works for now.
-- vim.hl.priorities.semantic_tokens = 99

local signs = {
	text = {
		[vim.diagnostic.severity.ERROR] = "",
		[vim.diagnostic.severity.WARN] = "",
		[vim.diagnostic.severity.INFO] = "",
		[vim.diagnostic.severity.HINT] = "",
	},
	numhl = {
		[vim.diagnostic.severity.ERROR] = "DiagnosticSignError",
		[vim.diagnostic.severity.WARN] = "DiagnosticSignWarn",
		[vim.diagnostic.severity.INFO] = "DiagnosticSignInfo",
		[vim.diagnostic.severity.HINT] = "DiagnosticSignHint",
	},
}

M.virtual_diagnostics = true
function M.toggle_virtual_diagnostics(opts)
	opts = opts or {}

	M.virtual_diagnostics = not M.virtual_diagnostics
	vim.diagnostic.config({
		signs = signs,
		virtual_lines = M.virtual_diagnostics,
		virtual_text = false,
		update_in_insert = true,
		severity_sort = true,
	})
	U.merge_highlights_table({
		DiagnosticUnderlineError = { underline = not M.virtual_diagnostics },
		DiagnosticUnderlineWarn = { underline = not M.virtual_diagnostics },
		DiagnosticUnderlineHint = { underline = not M.virtual_diagnostics },
		DiagnosticUnderlineOk = { underline = not M.virtual_diagnostics },
		DiagnosticUnderlineInfo = { underline = not M.virtual_diagnostics },
	})
	require("utils").refresh_statusline()
end

function M.is_virtual_diagnostics_active()
	return M.virtual_diagnostics
end

M.toggle_virtual_diagnostics({ notify = false })

-- TODO: For some reason this is still required for telescope stuff.
vim.fn.sign_define("DiagnosticSignError", { text = "", numhl = "DiagnosticSignError" })
vim.fn.sign_define("DiagnosticSignWarn", { text = "", numhl = "DiagnosticSignWarn" })
vim.fn.sign_define("DiagnosticSignInfo", { text = "", numhl = "DiagnosticSignInfo" })
vim.fn.sign_define("DiagnosticSignHint", { text = "", numhl = "DiagnosticSignHint" })

local float_options = {
	border = U.border_chars_round,
	prefix = "  ",
	header = "",
	severity_sort = true,
}

function M.open_diagnostics_float()
	vim.diagnostic.open_float(float_options)
end

local function open_jump_float(diagnostic, bufnr)
	if diagnostic then
		vim.diagnostic.open_float(vim.tbl_extend("force", float_options, {
			bufnr = bufnr,
			scope = "cursor",
			focus = false,
		}))
	end
end

function M.next_error()
	vim.diagnostic.jump({
		count = 1,
		severity = vim.diagnostic.severity.ERROR,
		on_jump = open_jump_float,
	})
end

function M.prev_error()
	vim.diagnostic.jump({
		count = -1,
		severity = vim.diagnostic.severity.ERROR,
		on_jump = open_jump_float,
	})
end

function M.next_diag()
	vim.diagnostic.jump({
		count = 1,
		on_jump = open_jump_float,
	})
end

function M.prev_diag()
	vim.diagnostic.jump({
		count = -1,
		on_jump = open_jump_float,
	})
end

-- Formateo manual: siempre corre, sin importar el toggle de autoformato.
function M.format_buffer()
	require("conform").format({ async = true, lsp_format = "never" })
end

if vim.g.disable_autoformat == nil then
	vim.g.disable_autoformat = false
end

function M.is_format_active()
	return not vim.g.disable_autoformat
end

function M.toggle_format_enabled()
	vim.g.disable_autoformat = not vim.g.disable_autoformat
	require("utils").refresh_statusline()
	vim.notify("Autoformato al guardar " .. (M.is_format_active() and "activado" or "desactivado"))
end

-- El editorconfig nativo recorta espacios finales al guardar (trim_trailing_whitespace),
-- incluso dentro de template strings. Solo se permite con el autoformato activo y si
-- conform no tiene formateador para el buffer (prettier & co. ya lo hacen bien).
local trim_group = vim.api.nvim_create_augroup("EditorconfigTrimWhitespace", { clear = true })
local buffer_option = vim.fn.has("nvim-0.13") == 1 and "buf" or "buffer"
require("editorconfig").properties.trim_trailing_whitespace = function(bufnr, val)
	vim.api.nvim_clear_autocmds({ group = trim_group, [buffer_option] = bufnr })
	if val ~= "true" then
		return
	end

	vim.api.nvim_create_autocmd("BufWritePre", {
		group = trim_group,
		[buffer_option] = bufnr,
		callback = function()
			if vim.g.disable_autoformat or #require("conform").list_formatters(bufnr) > 0 then
				return
			end
			local view = vim.fn.winsaveview()
			vim.cmd("silent! undojoin")
			vim.cmd("silent keepjumps keeppatterns %s/\\s\\+$//e")
			vim.fn.winrestview(view)
		end,
	})
end

return M
