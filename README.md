<div align="center">

# ⚡ Termux Pro Banner v2

### Your name in big animated gradient letters, every time you open Termux

![Platform](https://img.shields.io/badge/platform-Android%20%7C%20Windows%20%7C%20Linux-blue?style=for-the-badge)
![Shell](https://img.shields.io/badge/shell-Bash-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white)
![License](https://img.shields.io/badge/license-MIT-green?style=for-the-badge)
![Root](https://img.shields.io/badge/root-not%20required-orange?style=for-the-badge)

**8 Banner Styles · 8 Prompt Styles · 4 Color Themes · Setup Wizard**

</div>

---

A beautiful, professional, animated startup banner for **Termux** and Linux terminals — your own name in big gradient letters, 8 banner styles, 8 prompt styles, 4 color themes, loading spinner and typewriter welcome.


## 📸 Screenshots

### Block style (neon)
![Block style](screenshots/style-block.svg)

### Royal style
![Royal style](screenshots/style-royal.svg)

### Hacker style
![Hacker style](screenshots/style-hacker.svg)

### Cyber style
![Cyber style](screenshots/style-cyber.svg)

### 8 Prompt styles
![Prompt styles](screenshots/prompt-styles.svg)

### Themes: neon · ocean · sunset · matrix
![Neon](screenshots/preview-neon.svg)
![Ocean](screenshots/preview-ocean.svg)
![Sunset](screenshots/preview-sunset.svg)
![Matrix](screenshots/preview-matrix.svg)


## ✨ Features

- 👤 **Custom name** — your name in big ASCII letters (A–Z, 0–9)
- 🎨 **8 banner styles:** `block` `outline` `digital` `hacker` `royal` `cyber` `minimal` `frame`
- 💲 **8 prompt styles** for the `$` area: `classic` `hacker` `arrow` `powerline` `minimal` `neon` `matrix` `royal`
- 🌈 **4 themes:** `neon` `ocean` `sunset` `matrix` (256-color gradient)
- ⏳ Loading spinner + typewriter welcome message
- 🧙 Interactive setup wizard — pick name/style/theme/prompt, saved automatically
- 🖥️ Live info: user, host, date & time, style, theme, prompt
- 🪶 Zero dependencies — pure Bash, works offline, no root needed


## 🚀 One-Click Install

### 📱 Android (Termux) — one click

```bash
pkg update && pkg install git -y && git clone https://github.com/morsalinvai21313-del/termux-pro-banner.git && cd termux-pro-banner && bash install.sh
```

### 🪟 Windows

**WSL (recommended)** or **Git Bash**: open the terminal and run:

```bash
git clone https://github.com/morsalinvai21313-del/termux-pro-banner.git && cd termux-pro-banner && bash install.sh
```

### 🐧 Linux

```bash
git clone https://github.com/morsalinvai21313-del/termux-pro-banner.git && cd termux-pro-banner && bash install.sh
```

The setup wizard will ask your name, banner style, theme and prompt style.

Quick install without wizard:
```bash
bash install.sh KHAN neon royal neon
#                name theme style prompt
```

Then restart Termux, or run: `source ~/.bashrc`


## 🎛️ Usage

```bash
bash banner.sh                                  # your saved setup
bash banner.sh --name RAHIM --style hacker      # try a name/style
bash banner.sh --theme matrix --prompt royal    # try theme/prompt
bash banner.sh --no-animation                   # instant
bash banner.sh --list                           # all styles/themes/prompts
bash setup.sh                                   # change your setup anytime
```

Your choices are saved in `~/.termux-pro-banner/config.sh`:
```bash
BANNER_NAME="KHAN"
BANNER_STYLE="royal"
BANNER_THEME="neon"
BANNER_PROMPT="neon"
BANNER_ANIMATION="1"
```

## 💲 Prompt styles preview

```text
classic    khan@localhost:~$
hacker     root@khan:~#
arrow      ~/projects ❯
powerline  khan ▶ ~/projects ▶
minimal    $
neon       ⚡KHAN@termux ~ $
matrix     [khan@matrix ~]$
royal      ♛ KHAN ~ ❯
```


## 🗑️ Uninstall

```bash
bash uninstall.sh
```

## 📁 Files

| File | Description |
|---|---|
| `banner.sh` | Main animated banner (custom name + 8 styles) |
| `prompt.sh` | 8 prompt styles for the `$` area |
| `setup.sh` | Interactive setup wizard |
| `install.sh` | Installer (wizard or quick mode) |
| `uninstall.sh` | Clean removal |
| `screenshots/` | Style, prompt and theme previews |

## ❓ FAQ

**Banner not showing?** Run `source ~/.bashrc` or restart Termux. Use the F-Droid version of Termux.

**Name too long?** Big letters show up to 10 characters — short names look best on phone screens.

**Does it need root?** No. Works on any unrooted phone.

## 📄 License

MIT — free for everyone to use, modify and share.

Made with ❤️ by [morsalinvai21313-del](https://github.com/morsalinvai21313-del)

<div align="center">

**⭐ Star this repo if you like it!**

</div>
