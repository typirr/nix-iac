# HOW TO INSTALL? - 7 simple steps

## Repository layout
- `hosts/<hostname>/` — machine-specific configuration and hardware definitions
- `modules/nixos/core/` — networking, security, services, and virtualisation
- `modules/nixos/desktop/` — desktop stack, audio, fonts, and interface tools
- `modules/nixos/applications/` — user-facing applications grouped by purpose
- `modules/profiles/` — reusable module bundles composed for each host
- `modules/lib/` — shared Nix helpers for composing module sets
- `users/<username>/` — NixOS user accounts and home-manager profiles
- `dotfiles/<theme>/` — desktop configuration files and assets

## Full documentation
See [`modules/documentation.md`](modules/documentation.md) for complete repository documentation covering the flake, host, users, profiles, every module, dotfiles, operational commands, and caveats.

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
