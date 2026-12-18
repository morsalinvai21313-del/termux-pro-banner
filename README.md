# ⚡ Termux Pro Banner

A beautiful, professional, animated startup banner for **Termux** and Linux terminals — gradient ASCII art, loading spinner, typewriter welcome message, live system info, and 4 color themes.

**বাংলা:** Termux খুললেই সুন্দর অ্যানিমেটেড প্রফেশনাল ব্যানার দেখাবে — গ্রেডিয়েন্ট রঙ, লোডিং অ্যানিমেশন, তোমার নামসহ স্বাগত বার্তা, আর ৪টি কালার থিম। যে কেউ ফ্রিতে ব্যবহার করতে পারবে।

## 📸 Screenshots / স্ক্রিনশট

### Neon theme
![Neon theme](screenshots/preview-neon.svg)

### Ocean theme
![Ocean theme](screenshots/preview-ocean.svg)

### Sunset theme
![Sunset theme](screenshots/preview-sunset.svg)

### Matrix theme
![Matrix theme](screenshots/preview-matrix.svg)

## ✨ Features / ফিচার

- 🌈 Animated gradient ASCII banner (256-color)
- ⏳ Loading spinner + typewriter welcome message
- 👤 Your own name in the greeting
- 🖥️ Live info: user, host, date & time, shell, theme
- 🎨 4 themes: `neon`, `ocean`, `sunset`, `matrix`
- 🪶 Zero dependencies — pure Bash, works offline
- 🔁 Shows automatically every time Termux opens

## 🚀 Install / ইনস্টল (Termux)

```bash
pkg update && pkg install git -y
git clone https://github.com/morsalinvai21313-del/termux-pro-banner.git
cd termux-pro-banner
bash install.sh KHAN neon
```

Replace `KHAN` with your name and `neon` with your favorite theme.
`KHAN`-এর জায়গায় নিজের নাম আর `neon`-এর জায়গায় পছন্দের থিম দাও।

Then restart Termux, or run: `source ~/.bashrc`

## 🎛️ Usage / ব্যবহার

```bash
bash banner.sh                        # default
bash banner.sh --name RAHIM           # your name
bash banner.sh --theme ocean          # ocean / sunset / matrix / neon
bash banner.sh --no-animation         # instant, no spinner/typewriter
bash banner.sh --help
```

Change name/theme permanently:
```bash
export BANNER_NAME="RAHIM"
export BANNER_THEME="matrix"
```

## 🗑️ Uninstall / মুছে ফেলা

```bash
bash uninstall.sh
```

## 📁 Files

| File | কাজ |
|---|---|
| `banner.sh` | Main animated banner script |
| `install.sh` | One-command installer (adds banner to `~/.bashrc`) |
| `uninstall.sh` | Clean removal |
| `screenshots/` | Theme preview images |

## ❓ FAQ

**Banner not showing?** Run `source ~/.bashrc` or restart Termux. Make sure you use the F-Droid version of Termux.

**Colors look wrong?** Your terminal must support 256 colors — Termux does by default.

**Does it need root?** No. Works on any unrooted phone.

## 📄 License

MIT — free for everyone to use, modify and share.

Made with ❤️ by [morsalinvai21313-del](https://github.com/morsalinvai21313-del)
