# UClip

**UClip** is a CapCut-style AI video editor for macOS and Windows — trim, reframe, caption, auto-cut highlight clips, make memes, and edit by voice or chat. This repo hosts the **downloads and installers only**; the source code is private.

> You bring your own OpenAI API key (entered on first launch) — your video never leaves your machine except to your own OpenAI account.

## Download

### macOS
**Double-click:** grab the latest **[`UClip-macos-<arch>.dmg`](../../releases/latest)**, open it, and drag **UClip** to **Applications**.
- Apple Silicon (M1–M4) → `arm64` · Intel → `x86_64`

**One command** (Terminal):
```bash
curl -fsSL https://raw.githubusercontent.com/sankethks25/uclip-releases/main/install.sh | bash
```

### Windows
**Double-click:** download the latest **[`UClip-Setup.exe`](../../releases/latest)** and run it (per-user, no admin prompt).

**One command** (PowerShell):
```powershell
irm https://raw.githubusercontent.com/sankethks25/uclip-releases/main/install.ps1 | iex
```

## First launch

The app isn't code-signed yet, so the OS shows a one-time warning:

- **macOS** — right-click **UClip** → **Open** → **Open**. (Or run `xattr -dr com.apple.quarantine /Applications/UClip.app` once.)
- **Windows** — on the SmartScreen prompt, click **More info** → **Run anyway**.

Then open **Settings** and paste your **OpenAI API key** to enable the AI features.

## Requirements

- **macOS 12+** (Apple Silicon or Intel) or **Windows 10/11 (64-bit)**
- An **OpenAI API key** for AI features (clips, meme, captions, voice)
