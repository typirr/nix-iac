# Profiles

Profiles are the atomic, reusable selection layer of the repository. They mirror the structure of `modules/nixos/`.

## Rules

1. One profile exposes one capability or one alternative.
2. Never hardcode a choice in a shared profile. Hyprland, Sway, i3, Niri, Awesome, Plasma, and COSMIC each get their own profile.
3. Alternatives are selected in the host, not by editing a shared profile.
4. A profile may compose multiple modules only when the capability is indivisible.
5. New domains are welcome: create `modules/nixos/<domain>/...` and matching `profiles/<domain>/...` for servers, routers, hardware, Raspberry Pis, IoT, etc.
6. Machine-specific settings stay in `hosts/<hostname>/`.

## How a host composes profiles

```nix
let
  lib = import ../../lib;
in
{
  imports = [
    ./hardware.nix
    ./system.nix
  ] ++ lib.profilePaths [
    "core/services/dbus"
    "desktop/window-managers/sway"
    "desktop/display-managers/ly"
    "desktop/audio/pipewire"
  ];
}
```

## Examples

- Hyprland desktop: `desktop/window-managers/hyprland` + `desktop/display-managers/ly`
- Sway desktop: `desktop/window-managers/sway` + `desktop/tools/swaybg` + `desktop/tools/swaync`
- i3 desktop: `desktop/window-managers/i3` + `desktop/tools/rofi` + `desktop/tools/feh`
- Plasma desktop: `desktop/environments/kde-plasma` + `desktop/display-managers/sddm`
- COSMIC desktop: `desktop/environments/cosmic` + `desktop/display-managers/cosmic-greeter`

A server, router, Raspberry Pi, or IoT host uses the same mechanism: compose only the `core/...`, networking, hardware, and service profiles it needs in its own `hosts/<hostname>/` directory.
