{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    zig = {
      url = "github:silversquirl/zig-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      nixpkgs,
      zig,
      ...
    }:
    let
      forAllSystems =
        f: builtins.mapAttrs (system: pkgs: f pkgs zig.packages.${system}.default) nixpkgs.legacyPackages;
    in
    {
      devShells = forAllSystems (
        pkgs: zig: {
          default = pkgs.mkShellNoCC {
            buildInputs = pkgs.lib.optionals pkgs.stdenv.hostPlatform.isDarwin [ pkgs.apple-sdk_26 ];
            packages = [
              zig
              zig.zls
            ];
          };
        }
      );
    };
}
