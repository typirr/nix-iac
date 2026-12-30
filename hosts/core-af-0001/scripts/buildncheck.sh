cd /etc/nixos
git add -A
nix flake check --no-build
nix build --no-link .#nixosConfigurations.core-af-0001.config.system.build.toplevel
