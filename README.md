# AI Partner Setup

An AI that lives on your computer, remembers you, and gets better over time. Everything stays on your machine.

## Mac

Open Terminal (press Command+Space, type Terminal, press Enter) and paste:

```
curl -sO https://raw.githubusercontent.com/germpharm/ai-partner-setup/main/setup.sh && bash setup.sh
```

## Windows

Open PowerShell (press Windows key, type PowerShell, press Enter) and paste:

```
Invoke-WebRequest -Uri "https://raw.githubusercontent.com/germpharm/ai-partner-setup/main/setup.bat" -OutFile "$env:TEMP\setup.bat"; Start-Process "$env:TEMP\setup.bat"
```

## What it does

Creates a folder on your computer with an AI partner that remembers you between sessions. Nothing leaves your machine unless you choose to share it.

After your first session, send feedback: what you used it for, what was easy, what was hard.
