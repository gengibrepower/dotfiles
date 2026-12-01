vim.pack.add({
  "https://github.com/obsidian-nvim/obsidian.nvim",
  -- Só versões publicadas: o branch principal às vezes quebra
  { src = "https://github.com/OXY2DEV/markview.nvim", version = vim.version.range("*") },
})

-- Markdown renderizado no terminal. A nota onde você escreve fica crua (nada pula);
-- <leader>np abre ao lado uma janela com ela renderizada, rolando junto.
local titulos = { enable = true, shift_width = 0 }
for nivel = 1, 6 do
  -- Como no Obsidian: some o #, fica só o texto colorido, sem ícone, sinal ou fundo
  titulos["heading_" .. nivel] = { style = "icon", icon = "", sign = "", hl = "MarkviewPalette" .. nivel .. "Fg" }
end

require("markview").setup({
  preview = { enable = false },
  markdown = { headings = titulos },
})

-- O vault fica em lugares diferentes em cada computador
local vault = vim.fn.isdirectory(vim.fn.expand("~/dev/notas")) == 1 and "~/dev/notas" or "~/Notas"

require("obsidian").setup({
  legacy_commands = false,
  workspaces = { { name = "notas", path = vault } },
  templates = { folder = "Modelos", date_format = "%Y-%m-%d" },
  picker = { name = "snacks.picker" },
  completion = { blink = true },
  note_id_func = require("obsidian.builtin").title_id,
  frontmatter = { enabled = false },
  -- Quem desenha o markdown é o markview
  ui = { enable = false },
})

local map = vim.keymap.set
map("n", "<leader>ns", "<cmd>Obsidian search<cr>", { desc = "Notas: buscar" })
map("n", "<leader>nf", "<cmd>Obsidian quick_switch<cr>", { desc = "Notas: abrir pelo nome" })
map("n", "<leader>nn", "<cmd>Obsidian new_from_template<cr>", { desc = "Notas: nova a partir de modelo" })
map("n", "<leader>nl", "<cmd>Obsidian follow_link<cr>", { desc = "Notas: seguir link" })
map("n", "<leader>nb", "<cmd>Obsidian backlinks<cr>", { desc = "Notas: quem aponta para esta" })
map("n", "<leader>nm", "<cmd>Markview toggle<cr>", { desc = "Notas: renderizar na própria janela" })
map("n", "<leader>np", "<cmd>Markview splitToggle<cr>", { desc = "Notas: pré-visualização ao lado" })
map("n", "<leader>no", "<cmd>Obsidian open<cr>", { desc = "Notas: abrir no app do Obsidian" })

-- Em markdown, linhas longas quebram na tela entre palavras (vale também para a janela da pré-visualização)
vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.breakindent = true
  end,
})
