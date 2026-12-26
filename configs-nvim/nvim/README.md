# Neovim Config — Keybindings

Цей README описує всі основні шорткати, які налаштовані nvim config.  
Лідер-клавіша: **Space (`<leader>`)**.

---

## File Management
- `<leader>e` → Toggle **NvimTree** (файловий менеджер)  
- `<leader>r` → Refresh **NvimTree**  

---

## File Saving & Quitting
- `<leader>w` → **Format + Save** (через conform.nvim)  
- `<leader>q` → Quit вікно  

---

## Buffers (barbar.nvim)
- `<leader>c` → Закрити поточний буфер  
- `H` → Перейти до попереднього буфера  
- `L` → Перейти до наступного буфера  
- `<leader>1..5` → Перейти до буфера з номером 1–5  

---

## Telescope (fuzzy finder)
- `<leader>ff` → Find files  
- `<leader>fg` → Live grep  
- `<leader>fb` → List buffers  
- `<leader>fh` → Help tags  
- `<leader>fr` → Resume останній пошук  

---

## LSP (Language Server Protocol)
- `gd` → Перейти до визначення  
- `gr` → Знайти всі посилання (references)  
- `K` → Hover documentation  
- `<leader>rn` → Перейменувати символ  
- `<leader>ca` → Code action  

---

## Formatting & Linting
> За замовчуванням Conform автоформатує файли при збереженні.

---

## Editing
- `jk` (у Insert mode) → Вийти в Normal mode  
- `fd` (у Visual/Select mode) → Вийти в Normal mode  

---

## Clipboard ??? It doesn't work
- `<D-c>` (Cmd+C на Mac) → Копіювати (у Normal, Insert і Visual) у системний буфер обміну  

--

## Custom Commands
- `:Make` → Виконати `make` (або іншу shell-команду) і показати результат у quickfix  

---

## 📦 Plugins
- `:PackerSync` → Синхронізувати плагіни  
- `:Mason` → Відкрити менеджер LSP-серверів, форматерів і лінтерів  

---

## 🔧 Supported Languages
- **C/ASM**: `clangd`, `clang-format`, `clang-tidy` (manual)  
- **Go**: `gopls`, `gofmt`, `goimports`, `golangci-lint`  
- **Rust**: `rust-analyzer`, `rustfmt`, `clippy`  
- **Lua**: `stylua`  
