{
  description = "WineForLine: Wine Staging with fixes for Windows LINE";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
      wine = pkgs.wineWow64Packages.stagingFull;
    in
    {
      # The patches are written against this Wine release only.
      packages.x86_64-linux.default =
        assert wine.version == "11.23";
        wine.overrideAttrs (old: {
          patches = (old.patches or [ ]) ++ map (name: ./patches + "/${name}") (builtins.attrNames (builtins.readDir ./patches));
        });
    };
}
