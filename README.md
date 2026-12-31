# Copilot Key to Gemini (Windows 11)

[![Platform](https://img.shields.io/badge/platform-Windows%2011-0078D6?logo=windows11&logoColor=white)](https://github.com/sputtx/copilot-key-to-gemini)
[![Dependencies](https://img.shields.io/badge/dependencies-none-brightgreen)](https://github.com/sputtx/copilot-key-to-gemini)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)


> [!TIP]
> **Want a Windows 11 System Tray menu to switch between AI apps anytime?**  
> Check out **[Copilot Key → AI (`copilot-key-to-ai`)](https://github.com/sputtx/copilot-key-to-ai)** (~60 KB, zero dependencies) — switch between **Gemini, Claude, ChatGPT, Antigravity, Cursor, Perplexity, LM Studio, Grok**, or any custom `.exe` / URL with one click!

Remap the dedicated **Copilot key** on Windows 11 laptops (usually next to `Alt Gr` / `Right Alt`) into an instant toggle for the **Google Gemini desktop app**.

- **Gemini closed, in the system tray, or behind another window** → Opens and focuses Gemini immediately (ready to type).
- **Gemini already in the foreground** → Closes the window cleanly to the system tray (the same as clicking `X`), keeping Gemini warm in the background while keeping your taskbar clean.

---

## Why This Tool?

- **Snappy & native feel:** Launches or focuses Gemini instantly without Windows Copilot or Windows Search popping up.
- **No annoying orange taskbar flashing:** By closing Gemini cleanly to the system tray (`WM_CLOSE`) instead of minimizing it, Gemini stays running in the *"Show hidden icons"* tray without flashing orange in your taskbar every ~50 minutes during background session/cookie refreshes.
- **Zero dependencies & tiny footprint:** Compiles directly from a single ~260-line C# file using Windows' built-in `.NET Framework` compiler (`csc.exe`) into a **~9 KB** native executable. No AutoHotkey, no PowerToys, no background frameworks required.
- **No Administrator privileges needed:** Installs cleanly to `%LOCALAPPDATA%\Programs\CopilotToGemini` with per-user autostart (`HKCU\...\Run`).
- **100% transparent & auditable:** You compile the source code yourself locally — no unsigned `.exe` downloads or SmartScreen warnings.

---

## Requirements

- **Windows 11** laptop or keyboard with a hardware **Copilot key** (sends `LWin + LShift + F23`).
- **[Google Gemini desktop app](https://gemini.google.com)** installed (default path: `%LOCALAPPDATA%\Google\Gemini\Gemini.exe`).

---

## Quick Install

### Option 1: Clone with Git
```powershell
git clone https://github.com/sputtx/copilot-key-to-gemini.git
cd copilot-key-to-gemini
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

### Option 2: Download ZIP (no Git needed)
1. Click **Code → Download ZIP** on this page and extract the folder.
2. Right-click inside the extracted folder → **Open in Terminal**.
3. Run:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\install.ps1
   ```

Press your **Copilot key** right away — Gemini will open and toggle cleanly!

### Optional: Minimize Instead of Close-to-Tray
If you prefer minimizing Gemini to the taskbar instead of hiding it to the system tray:
```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1 -Minimize
```

---

## Uninstall

Run the included uninstall script:
```powershell
powershell -ExecutionPolicy Bypass -File .\uninstall.ps1
```
Or manually:
1. End `CopilotToGemini` in Task Manager.
2. Delete `CopilotToGemini` from `HKCU\Software\Microsoft\Windows\CurrentVersion\Run` (or disable it in *Task Manager → Startup apps*).
3. Delete `%LOCALAPPDATA%\Programs\CopilotToGemini`.

---

## How It Works (Security & Privacy)

- Uses a lightweight Win32 low-level keyboard hook (`WH_KEYBOARD_LL`) that **only** checks for virtual key `VK_F23` (`0x86`), the standard hardware keycode sent by Windows 11 Copilot keys (`LWin + LShift + F23`).
- Every other keystroke is passed through untouched immediately — **nothing is logged, stored, or sent over the network**.
- Uses a single-instance mutex so it never accidentally spawns duplicates.
- Supports a one-shot CLI flag (`CopilotToGemini.exe --toggle`) if you also want to bind the toggle to a Stream Deck, mouse button, or custom macro.

---

## Compatibility

Tested on **Lenovo Yoga Pro 7 Gen 11 (Windows 11)**, and works on any Windows 11 laptop or keyboard whose Copilot key follows Microsoft's standard `LWin + LShift + F23` specification (Lenovo, ASUS, Dell, HP, Acer, Surface, etc.).

---

## Also in This Series

| Target App | Repository |
| --- | --- |
| **All-in-One Tray Switcher** | **[copilot-key-to-ai](https://github.com/sputtx/copilot-key-to-ai)** |
| **Google Gemini** | [copilot-key-to-gemini](https://github.com/sputtx/copilot-key-to-gemini) |
| **Google Antigravity** | [copilot-key-to-antigravity](https://github.com/sputtx/copilot-key-to-antigravity) |
| **Anthropic Claude** | [copilot-key-to-claude](https://github.com/sputtx/copilot-key-to-claude) |
| **OpenAI ChatGPT** | [copilot-key-to-chatgpt](https://github.com/sputtx/copilot-key-to-chatgpt) |

*(Tip: Run only one Copilot-key remapper at a time.)*

---

## License

[MIT](LICENSE) — free to use, modify, and share.
