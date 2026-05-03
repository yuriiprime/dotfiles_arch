# 🚀 Dotfiles Arch

![Arch Linux](https://img.shields.io/badge/Arch%20Linux-1793D1?logo=arch-linux&logoColor=fff)
![Hyprland](https://img.shields.io/badge/Hyprland-58A6FF?logo=linux&logoColor=fff)
![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)

> Nowoczesna konfiguracja systemu Linux z Hyprland WM, zoptymalizowana dla laptopa i desktopu.

![Hyprland Screenshot](./screenshots/hyprland-desktop.png)

## 📋 Spis treści

- [🚀 Dotfiles Arch](#-dotfiles-arch)
  - [📋 Spis treści](#-spis-treści)
  - [✨ Funkcje](#-funkcje)
  - [📁 Struktura projektu](#-struktura-projektu)
  - [🛠️ Instalacja](#️-instalacja)
    - [Wymagania](#wymagania)
    - [Kroki instalacji](#kroki-instalacji)
  - [⚙️ Konfiguracja dla wielu maszyn](#️-konfiguracja-dla-wielu-maszyn)
    - [🖥️ Desktop](#️-desktop)
    - [💻 Laptop](#-laptop)
  - [⌨️ Ważne keybindy](#️-ważne-keybindy)
  - [📱 Aplikacje](#-aplikacje)
  - [🔄 Synchronizacja](#-synchronizacja)
  - [🖼️ Screenshoty](#️-screenshoty)
  - [🔧 Troubleshooting](#-troubleshooting)
    - [Bootstrap fails](#bootstrap-fails)
    - [Symlinki nie działają](#symlinki-nie-działają)
    - [Hyprland nie ładuje konfiguracji](#hyprland-nie-ładuje-konfiguracji)
  - [📄 Licencja](#-licencja)
  - [👤 Autor](#-autor)

## ✨ Funkcje

- 🎨 **Nowoczesny wygląd**: Hyprland z motywem Everforest
- 🖥️ **Wielomaszynowa konfiguracja**: Automatyczne wykrywanie hosta (desktop/laptop)
- ⚡ **Optymalizacja**: Skrypty instalacyjne i konfiguracyjne
- 🔗 **Symlinki**: Łatwe zarządzanie konfiguracjami
- 📡 **Synchronizacja**: Syncthing dla wielu urządzeń
- 🐧 **Arch Linux**: Zoptymalizowane dla Arch i pochodnych

## 📁 Struktura projektu

```
.
├── bootstrap.sh          # Główny skrypt instalacyjny
├── link.sh              # Tworzenie symlinków konfiguracji
├── packages.sh          # Lista pakietów do instalacji
├── alacritty/           # Konfiguracja terminala Alacritty
├── apps/                # Skrypty i .desktop dla aplikacji
│   ├── discord/
│   ├── obsidian/
│   ├── spotify/
│   ├── steam/
│   └── zen/
├── hypr/                # Konfiguracja Hyprland
│   ├── hyprland.conf    # Główna konfiguracja
│   ├── theme.conf       # Kolory i wygląd (Everforest)
│   ├── binds.conf       # Keybindy
│   ├── exec.conf        # Automaty uruchamiające na start
│   ├── keys.txt         # Dokumentacja keybindów
│   ├── load-host.sh     # Ładowanie konfiguracji host-specific
│   └── monitors/        # Konfiguracja monitorów
├── hosts/               # Konfiguracja host-specific
│   ├── desktop/
│   │   ├── env
│   │   └── hypr.conf
│   └── laptop/
│       ├── env
│       └── hypr.conf
├── waybar/              # Topbar - konfiguracja
├── zsh/                 # Konfiguracja powłoki
├── syncthing/           # Konfiguracja Syncthing
│   ├── hooks/           # Skrypty wywoływane po synchronizacji
│   └── ignore/          # Reguły ignorowania plików
└── system/              # Skrypty instalacji pakietów systemowych
```

## 🛠️ Instalacja

### Wymagania

- 🐧 Arch Linux (lub pochodna)
- 📦 Git

### Kroki instalacji

1. **Sklonuj repozytorium**:
   ```bash
   git clone https://github.com/yuriiprime/dotfiles_arch ~/dotfiles
   cd ~/dotfiles
   ```

2. **Uruchom bootstrap script**:
   ```bash
   chmod +x bootstrap.sh
   ./bootstrap.sh
   ```

   Script automatycznie:
   - 📦 Instaluje pakiety (z `packages.sh`)
   - 🐳 Konfiguruje Docker, Syncthing, Tailscale itp.
   - 🔗 Tworzy symlinki konfiguracji
   - ⚙️ Ładuje konfigurację host-specific

3. **Wyloguj się i zaloguj z Hyprland WM**

## ⚙️ Konfiguracja dla wielu maszyn

Projekt obsługuje różne konfiguracje na podstawie `hostname`:

### 🖥️ Desktop

- 📺 3 monitory (DP-1, DP-2, HDMI-A-1)
- 🎮 GPU Intel Arc A750
- 🤖 Automatyczne uruchamianie Ollama

### 💻 Laptop

- 📱 1 monitor (eDP-1)
- 🔍 Scaling UI (GDK_SCALE=1.2, QT_SCALE_FACTOR=1.2)

Konfiguracja host-specific jest ładowana automatycznie przez `hypr/load-host.sh`.

## ⌨️ Ważne keybindy

| Klawisz | Akcja |
|---------|-------|
| `SUPER + RETURN` | 🚀 Terminal |
| `SUPER + SPACE` | 🔍 Application launcher |
| `SUPER + Q` | ❌ Kill window |
| `SUPER + 1-9` | 🔄 Switch workspace |
| `SUPER + H/J/K/L` | 🎯 Focus window |
| `SUPER + S` | 📝 Scratchpad |

Pełna lista keybindów: [hypr/keys.txt](hypr/keys.txt)

## 📱 Aplikacje

- 🪟 **WM**: Hyprland
- 💻 **Terminal**: Alacritty
- 🐚 **Shell**: Zsh
- ✏️ **Editor**: Neovim
- 🚀 **Launcher**: Rofi
- 📊 **Panel**: Waybar
- 🎨 **Theme**: Everforest

## 🔄 Synchronizacja

Konfiguracja jest synchronizowana między maszynami przy pomocy Syncthing. Po synchronizacji automatycznie uruchamia się `syncthing/hooks/post-sync.sh`, który aktualizuje konfigurację Hyprland.

## 🖼️ Screenshoty

Dodaj swoje screenshoty w folderze `screenshots/` i odwołaj się do nich tutaj.

![Desktop Setup](./screenshots/desktop.png)
![Laptop Setup](./screenshots/laptop.png)

## 🔧 Troubleshooting

### Bootstrap fails

```bash
# Powinieneś być w katalogu ~/dotfiles
cd ~/dotfiles
./bootstrap.sh
```

### Symlinki nie działają

```bash
# Ręczne stworzenie symlinków
./link.sh
```

### Hyprland nie ładuje konfiguracji

```bash
# Sprawdź czy load-host.sh jest executable
chmod +x ~/.config/hypr/load-host.sh

# Przeładuj konfigurację
hyprctl reload
```

## 📄 Licencja

Ten projekt jest na licencji MIT. Zobacz plik [LICENSE](LICENSE) dla szczegółów.

## 👤 Autor

Konfiguracja stworzona przez [Rick0](https://github.com/yuriiprime)

---

⭐ Jeśli podoba Ci się ten projekt, daj gwiazdkę na GitHub!
