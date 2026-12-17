# 已核实的问题

- 2026-12-14：本机 Windows Terminal 的 `settings.json` 中，`keybindings` 显式把 `ctrl+v` 绑定到 `Terminal.PasteFromClipboard`，因此通过该终端运行 Neovim 时，终端会优先处理为粘贴。用 `nvim --headless -i NONE -n` 加载实际配置并注入按键，实测 `Ctrl+V` 与 `Ctrl+Q` 均进入 `VISUAL BLOCK`。要把 `Ctrl+V` 交给 Neovim，可将该终端绑定的 `id` 改为 `unbound`，粘贴使用 `Ctrl+Shift+V`。
