local map = vim.api.nvim_set_keymap
local opts = { noremap = true, silent = true }

-- Variável global para acumular dígitos
_G.numpad_buffer = ""
_G.numpad_timer = nil

function _G.handle_numpad_input(digit)
  -- Cancela o timer anterior se existir
  if _G.numpad_timer then
    vim.fn.timer_stop(_G.numpad_timer)
  end
  
  -- Adiciona o dígito ao buffer
  _G.numpad_buffer = _G.numpad_buffer .. digit
  
  -- Define um timer de 500ms para executar o movimento
  _G.numpad_timer = vim.fn.timer_start(500, function()
    local num = tonumber(_G.numpad_buffer)
    
    if num <= 9 then
      -- Movimento relativo para baixo
      vim.cmd('normal! ' .. num .. 'j')
    else
      -- Movimento absoluto
      vim.cmd('normal! ' .. num .. 'G')
    end
    
    -- Limpa o buffer
    _G.numpad_buffer = ""
    _G.numpad_timer = nil
  end)
end

-- Mapear teclado numérico 0–9
for i = 0, 9 do
  map('n', '<k' .. i .. '>', string.format('<cmd>lua _G.handle_numpad_input(%d)<CR>', i), opts)
end

-- Mapear teclado numérico 1–9 para CIMA (com Ctrl)
for i = 1, 9 do
  map('n', '<C-k' .. i .. '>', i .. 'k', opts)
end

-- Mapear minimap
map('n', '<leader>m', ':MinimapToggle<CR>', opts)

-- Sessões automáticas por projeto
local session_dir = vim.fn.stdpath("data") .. "/sessions/"
vim.fn.mkdir(session_dir, "p")

function _G.get_session_file()
  -- Usa o caminho do diretório atual como nome da sessão
  local cwd = vim.fn.getcwd()
  -- Remove / e substitui por _ para criar nome de arquivo válido
  local session_name = cwd:gsub("/", "_"):gsub("^_", "")
  return session_dir .. session_name .. ".vim"
end

function _G.save_session()
  -- Só salva se houver buffers abertos
  if #vim.fn.getbufinfo({buflisted = 1}) > 0 then
    local session_file = _G.get_session_file()
    vim.cmd("mksession! " .. session_file)
  end
end

function _G.load_session()
  local session_file = _G.get_session_file()
  if vim.fn.filereadable(session_file) == 1 and vim.fn.argc() == 0 then
    vim.cmd("silent! source " .. session_file)
  end
end

-- Carrega a última sessão ao iniciar o Neovim (só se não abrir com arquivo)
vim.defer_fn(function()
  _G.load_session()
end, 100)

-- Salva a sessão automaticamente ao sair do Neovim
vim.api.nvim_create_autocmd("VimLeavePre", {
  pattern = "*",
  callback = _G.save_session,
})

if vim.g.neovide then
  -- Função para colar com segurança
  local function safe_paste()
    local content = vim.fn.getreg('+')
    if content and content ~= '' then
      return content
    end
    return ''
  end
  
  -- Modo insert - colar diretamente
  vim.keymap.set('i', '<C-v>', function()
    local content = safe_paste()
    if content ~= '' then
      vim.api.nvim_put({content}, 'c', true, true)
    end
  end, { noremap = true, silent = true })
  
  -- Modo comando - usar <C-R>+
  vim.keymap.set('c', '<C-v>', '<C-R>+', { noremap = true })
  
  -- Modo normal - colar
  vim.keymap.set('n', '<C-v>', function()
    local content = safe_paste()
    if content ~= '' then
      vim.api.nvim_put(vim.split(content, '\n'), 'c', true, true)
    end
  end, { noremap = true, silent = true })
  
  -- Modo visual - substituir seleção
  vim.keymap.set('v', '<C-v>', function()
    vim.cmd('normal! "_d')
    local content = safe_paste()
    if content ~= '' then
      vim.api.nvim_put(vim.split(content, '\n'), 'c', false, true)
    end
  end, { noremap = true, silent = true })
  
  -- Copiar com Ctrl+C no modo visual
  vim.keymap.set('v', '<C-c>', '"+y', { noremap = true })
  
  -- Cortar com Ctrl+X no modo visual
  vim.keymap.set('v', '<C-x>', '"+d', { noremap = true })
end

-- Equivalente ao Ctrl+P do VS Code
vim.keymap.set('n', '<C-p>', function()
  require("snacks").picker.files()
end, { desc = "Find Files" })

-- Bônus: buscar texto nos arquivos (Ctrl+F)
vim.keymap.set('n', '<C-f>', function()
  require("snacks").picker.grep()
end, { desc = "Search in Files" })

-- Buffers abertos (Ctrl+B)
vim.keymap.set('n', '<C-b>', function()
  require("snacks").picker.buffers()
end, { desc = "Open Buffers" })