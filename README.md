
<div align="center">

# ✦ Satydev DOTFILES

### A personalized Caelestia experience for Arch Linux

**Minimal. Transparent. Smooth. Personal.**

A custom desktop configuration built on top of **Caelestia Shell + Hyprland**, featuring a refined interface, glass-like transparency, custom keybindings, and a cohesive desktop experience.

[![Arch Linux](https://img.shields.io/badge/Arch_Linux-1793D1?style=for-the-badge&logo=archlinux&logoColor=white)](https://archlinux.org/)
[![Hyprland](https://img.shields.io/badge/Hyprland-58E1FF?style=for-the-badge)](https://hypr.land/)
[![Caelestia](https://img.shields.io/badge/Caelestia-Shell-black?style=for-the-badge)](https://github.com/caelestia-dots/shell)

</div>

---

## ✨ About

**SXYX Dotfiles** is my personal customization of the Caelestia desktop environment.

Instead of installing and configuring everything manually, you can start with a compatible Caelestia installation and apply my configurations to customize your desktop.

The goal is simple:

> Install Caelestia → Apply SXYX Dotfiles → Enjoy your customized desktop.

---

## 🖥️ Features

- 🎨 Customized Caelestia desktop interface
- 🪟 Glass-like window transparency
- 🌊 Smooth Hyprland animations
- 📁 Nautilus file manager integration
- ⌨️ Custom keyboard shortcuts
- 🖥️ Personalized terminal appearance
- 🎛️ Customized Quickshell dashboard
- 🔒 Lock-screen styling through compatible Caelestia configuration
- 🌙 Cohesive desktop aesthetics

**Note:** Some features depend on the installed Caelestia version and the configuration files included in this repository.

---

## 📸 Screenshots

Desktop screenshots coming soon.

<!-- Add screenshots here:

![Desktop](screenshots/desktop.png)
![Dashboard](screenshots/dashboard.png)
![Lock Screen](screenshots/lockscreen.png)

-->

---

## 📦 Requirements

Before installing these dotfiles, you should have:

- Arch Linux, CachyOS, or a compatible Arch-based distribution
- Hyprland
- Caelestia Shell / Quickshell
- Git
- Bash
- A working Caelestia desktop installation

### ⚠️ Important

**You must install Caelestia first.**

These dotfiles are a customization layer, not a replacement for the official Caelestia installation.

The configuration was developed on an Arch-based Hyprland setup. Compatibility with every Caelestia update is not guaranteed.

---

## 🚀 Installation

### Step 1 — Install Caelestia

Install the official Caelestia setup first.

Official project:

https://github.com/caelestia-dots

Follow the official installation instructions and verify that Caelestia launches successfully.

If you already have a compatible Caelestia installation, skip this step.

### Step 2 — Clone SXYX Dotfiles

Open your terminal and run:

```bash
git clone https://github.com/sxtyx-bugs/dotfiles.git
```

Enter the repository:

```bash
cd dotfiles
```

### Step 3 — Install the Configuration

Run:

```bash
bash install.sh
```

The installer copies the included configuration directories into your `~/.config` directory.

Existing configuration directories managed by the installer are backed up before replacement.

### Step 4 — Apply Changes

Log out and log back in to apply the configuration changes.

For a full refresh, you can reboot:

```bash
reboot
```

### Step 5 — Enjoy!

Your desktop should now use the SXYX configurations included in this repository.

The exact appearance depends on your installed Caelestia version, fonts, assets, and dependencies.

---

## 📂 Repository Structure

```text
dotfiles/
├── config/
│   ├── hypr/
│   ├── quickshell/
│   ├── kitty/
│   └── fish/
├── install.sh
└── README.md
```

The actual contents may vary as the project develops.

| Directory | Purpose |
|---|---|
| `hypr/` | Window rules, animations, transparency, keybindings |
| `quickshell/` | Caelestia shell and dashboard configuration |
| `kitty/` | Terminal configuration |
| `fish/` | Fish shell configuration |
| `install.sh` | Configuration installer |

---

## ⌨️ Keyboard Shortcuts

Some shortcuts may vary depending on the installed configuration.

| Shortcut | Action |
|---|---|
| `SUPER + E` | Open Nautilus |
| `SUPER + Q` | Depends on the active Hyprland keybindings |
| `SUPER + R` | Depends on the active Hyprland keybindings |

Check the included Hyprland configuration for the complete shortcut list.

---

## 🔄 Updating

To download the latest repository changes:

```bash
cd ~/dotfiles
git pull origin main
```

To reapply the configuration:

```bash
bash install.sh
```

**Warning:** Re-running the installer may replace your current configurations. Back up any changes you want to keep.

---

## 🛟 Backups and Recovery

The installer creates a timestamped backup directory before replacing existing managed configuration directories.

Example:

```text
~/.config-backup-YYYYMMDD-HHMMSS/
```

To restore a previous configuration, copy the relevant directories from your backup into `~/.config`.

Example:

```bash
cp -a ~/.config-backup-YYYYMMDD-HHMMSS/hypr ~/.config/
```

Replace the timestamp with the actual backup directory name.

You may need to move the current configuration out of the way before restoring a backup.

---

## ⚙️ Customization

Want to personalize the setup further?

Explore:

```text
~/.config/hypr/
~/.config/quickshell/
~/.config/kitty/
~/.config/fish/
```

You can modify animations, window opacity, keyboard shortcuts, terminal settings, and supported Caelestia components.

Some settings may be managed by Caelestia or its own configuration system.

---

## 🐛 Troubleshooting

### Caelestia doesn't start

Make sure Caelestia and Quickshell are correctly installed and compatible with the supplied configuration.

### Some visual elements are missing

Check that the necessary fonts, wallpapers, icons, scripts, and other assets are installed.

### Lock screen looks different

Lock-screen appearance depends on the installed Caelestia version and whether all required configuration files and assets are present.

### Configuration doesn't apply

Try logging out and back in. Also check whether the installer copied the expected directories.

### Need to restore your previous setup?

Use the timestamped configuration backup created by the installer.

---

## 🤝 Contributing

Contributions, suggestions, and improvements are welcome!

If you find a bug or compatibility issue, feel free to open an issue.

You can also fork this repository and customize it for your own setup.

---

## ❤️ Credits

This project is built on top of incredible open-source software:

- [Caelestia](https://github.com/caelestia-dots) — Desktop shell and configurations
- [Hyprland](https://hypr.land/) — Wayland compositor
- [Quickshell](https://quickshell.org/) — QtQuick-based shell toolkit
- [Arch Linux](https://archlinux.org/) — Linux distribution
- [Kitty](https://sw.kovidgoyal.net/kitty/) — Terminal emulator
- [Fish](https://fishshell.com/) — Command-line shell

All credit for the original projects belongs to their respective creators and contributors.

SXYX Dotfiles provides personal modifications and configurations built around these projects.

---

## 👨‍💻 Maintainer

**SXYX / sxtyx-bugs**

GitHub: https://github.com/sxtyx-bugs

Repository: https://github.com/sxtyx-bugs/dotfiles

---

<div align="center">

### ✦ Make your desktop yours.

**Built with Arch Linux, Hyprland, and Caelestia.**

⭐ If you like this setup, consider starring the repository!

</div>
