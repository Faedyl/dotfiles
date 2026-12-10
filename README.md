# Welcome to my dotfiles

Here’s an overview of my current setup:
# macOS
<img src="https://github.com/faedyl/dotfiles/blob/main/assets/desktop.png?raw=true" alt="Desktop" align="right" width="400px">

- **Operating System**: [macOS Tahoe](https://www.apple.com/os/macos/)
- **Window Manager**: [yabai](https://github.com/koekeishiya/yabai)
- **App Borders**: [JankyBorders](https://github.com/FelixKratz/JankyBorders)
- **Hotkeys**: [skhd](https://github.com/koekeishiya/skhd)
- **Status Bar**: [Sketchybar](https://github.com/FelixKratz/SketchyBar)
- **Terminal**: [ghostty](https://github.com/mitchellh/ghostty)
- **Editor**: [Neovim](https://neovim.io/)
- **Shell**: [zsh](https://www.zsh.org/)
- **Resource Monitor**: [btop](https://github.com/aristocratos/btop)
- **Packages**: [Brewfile](./Brewfile)

I’ve been using Arch Linux for a long time, but now transitioning to a macOS environment. Its feel limited in my current setup, so I’m aiming to increase my productivity on this machine with setup from [Glocean](https://github.com/gloceansh/) and making some changes to it.

* somechange has adapted to fit the work environment, much like Adobe apps that require a taskbar to boost productivity..

## Details

### Color Scheme

The main color scheme of my setup is [Catppuccin Frappé](https://catppuccin.com/palette/), a soft, warm dark palette that is easy on the eyes.

### Quick Setup

```bash
git clone git@github.com:Faedyl/dotfiles.git ~/.config
brew bundle --file=~/.config/Brewfile
ln -sf ~/.config/zsh/.zshrc ~/.zshrc
ln -sf ~/.config/zsh/.zshenv ~/.zshenv
```

### Karabiner

```json
{
    "description": "Caps lock key -> hyper key without shift (⌘⌥⌃), Escape when tapped",
    "manipulators": [
        {
            "from": {
                "key_code": "caps_lock",
                "modifiers": { "optional": ["any"] }
            },
            "to": [
                {
                    "key_code": "left_command",
                    "modifiers": ["left_option", "left_control"]
                }
            ],
            "to_if_alone": [{ "key_code": "escape" }],
            "type": "basic"
        }
    ]
}
```
