# HOW TO INSTALL? - 7 simple steps

## Philosophy

**Everything is reusable for any purpose, in any way possible. UNIX, but more atomic.**

- Each module does one job.
- Each profile exposes one atomic capability or one explicit alternative.
- Shared profiles never assume a hostname, username, machine class, desktop, or personal preference.
- Alternatives live side by side and hosts choose explicitly:
  - window managers: Hyprland, Sway, i3, Niri, Awesome
  - desktop environments: Plasma, COSMIC
  - display managers: Ly, SDDM, COSMIC Greeter
  - browsers: LibreWolf, Firefox, Tor Browser
  - everything else follows the same pattern
- Hosts are the only opinionated layer: hardware, disks, firewall, users, and the exact profile selection.
- Desktops, laptops, servers, routers, Raspberry Pis, and IoT devices all fit the same model:
  - reusable implementation goes in `modules/nixos/<domain>/`
  - reusable atomic selections go in `profiles/<domain>/`
  - machine details and composition go in `hosts/<hostname>/`
- A profile may bundle multiple modules only when they form one indivisible capability. If there is a choice, create separate profiles instead of hiding a default.
- Layers stay separate:
  - `modules/nixos/` — implementation modules
  - `profiles/` — atomic composition and selection layer
  - `lib/` — path and import helpers
  - `users/` — system accounts and Home Manager profiles
  - `dotfiles/` — configuration file content
  - `hosts/` — composition and machine-specific decisions

If a new machine type needs new primitives, add them under `modules/nixos/<domain>/` and create the matching atomic profiles under `profiles/<domain>/`. Do not reshape desktop profiles into kitchen-sink role profiles.

## Repository layout
- `hosts/<hostname>/` — machine-specific configuration and hardware definitions (desktop, laptop, server, router, Raspberry Pi, IoT)
- `modules/nixos/` — atomic implementation modules, grouped by domain (`core/`, `desktop/`, `applications/`; new domains such as `server/`, `network/`, `hardware/`, `iot/` fit alongside them)
- `profiles/` — atomic composable profiles mirroring `modules/nixos/`; see `profiles/README.md`
- `lib/` — shared Nix helpers for composing modules and profiles
- `users/<username>/` — NixOS user accounts and Home Manager profiles
- `dotfiles/<theme>/` — desktop configuration files and assets

## 1- Be the root user
``` sudo -i ```

## 2- Connect to the internet
``` nmtui ```

## 3- Clone config
``` git clone https://github.com/typirr/nix-iac ```
``` cd nix-iac ```

## 4- Check available hosts
``` tree hosts/ ```

## 5- Verify disko configuration
``` cat hosts/<hostname>/disko.nix ```

## 6- Partition
``` disko --mode destroy,format,mount hosts/<hostname>/disko.nix ```

## 7- Install
``` nixos-install --flake .#<hostname> ```

## Congrats, you now have a fully functional rock solid system exactly like mine!
