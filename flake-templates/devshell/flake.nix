{
  description = "A basic flake providing a devShell";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { nixpkgs, ... }: {
    devShells = builtins.mapAttrs (system: pkgs: {
      default = pkgs.mkShell {
        packages = with pkgs; [
          # replace by the packages you need
          hello
        ];
        
        shellHook = ''
          export SHELL=zsh
          exec zsh
        '';
      };
    }) nixpkgs.legacyPackages;
  };
}
