# Configuração Personalizada do AstroNvim

**Nota:** Esta configuração é baseada no **AstroNvim v5+**.  

Este repositório contém **minhas personalizações para o Neovim**, incluindo mapeamentos de teclado, gerenciamento de sessões, integração com Neovide e funcionalidades extras inspiradas em VS Code.

---

## 🛠️ Funcionalidades principais

### 1️⃣ Numpad inteligente

- Teclas do teclado numérico (`0–9`) movem o cursor para baixo:  
  - `1–9` → movimentos relativos (`j`)  
  - números maiores → movimentos absolutos (`G`)  
- Ctrl+Numpad (`1–9`) → movimentos para cima (`k`)  

### 2️⃣ Sessões automáticas

- Cada projeto tem sua própria sessão salva em `~/.local/share/nvim/sessions/`  
- Ao abrir o Neovim sem arquivo, a última sessão do diretório atual é carregada automaticamente  
- Sessões são salvas ao sair (`:wq`)  

### 3️⃣ Integração com Neovide

- **Colar seguro** com `Ctrl+V` em todos os modos:
  - Insert mode, Command mode (`:`), Normal e Visual  
- Copiar (`Ctrl+C`) e cortar (`Ctrl+X`) no modo visual usando o clipboard do sistema  

### 4️⃣ Atalhos inspirados no VS Code

- `Ctrl+P` → abrir seletor de arquivos (`snacks.picker.files`)  
- `Ctrl+F` → buscar texto nos arquivos (`snacks.picker.grep`)  
- `Ctrl+B` → listar buffers abertos (`snacks.picker.buffers`)  

### 5️⃣ Minimap

- `<leader>m` → alterna o Minimap  

---

## 📦 Instalação

1. Faça backup da sua configuração atual:

```bash
mv ~/.config/nvim ~/.config/nvim.bak
mv ~/.local/share/nvim ~/.local/share/nvim.bak
mv ~/.local/state/nvim ~/.local/state/nvim.bak
mv ~/.cache/nvim ~/.cache/nvim.bak
```

## 2️⃣ Clonar o repositório

Clone este repositório para a pasta de configuração do Neovim:

```bash
git clone https://github.com/zeezme/neovim-config.git ~/.config/nvim
```

## 3️⃣ Abrir o Neovim

Abra o Neovim para que os plugins sejam instalados e a configuração carregada:

```bash
nvim
```
