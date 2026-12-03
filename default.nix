{ pkgs ? import <nixpkgs> {}}: 
let
  electron-castlabs = pkgs.callPackage ./castlabs.nix {};
in
{
  vieb = pkgs.callPackage ./package.nix { electron = pkgs.electron_45 or pkgs.electron; };
  vieb-drm = pkgs.callPackage ./package.nix { electron = electron-castlabs; };
}
