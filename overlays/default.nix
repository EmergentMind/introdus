{ inputs, ... }:
let
  # Adds my custom packages
  # FIXME: Add per-system packages
  additions =
    # NOTE: off for now to avoid build failure on empty dirs
    # final: prev:
    # (prev.lib.packagesFromDirectoryRecursive {
    #   callPackage = prev.lib.callPackageWith final;
    #   directory = ../pkgs/common;
    # }
    #   # Any nixpkgs PRs that aren't upstream yet
    #   # https://github.com/NixOS/nixpkgs/pull/355232
    # )
    # # Other external inputs
    # // {
    {
      #foo = inputs.foo-flake.packages.${final.system}.default;
    };

  linuxModifications =
    final: prev:
    if prev.stdenv.isLinux then
      prev.lib.packagesFromDirectoryRecursive {
        # We pass self so that we can do some relative path computation for binary
        # blobs not tracked in our repo config
        callPackage = prev.lib.callPackageWith final;
        directory = ../pkgs/nixos;
      }
   else
      { };

  # Modifies existing packages
  modifications = final: prev: {

  };

  unstable-packages = final: _prev: {
    unstable = import inputs.nixpkgs-unstable {
      inherit (final) system;
      config.allowUnfree = true;
      overlays = [
     ];
    };
  };
in
{
  default =
    final: prev:
    (additions final prev)
    // (modifications final prev)
    // (linuxModifications final prev)
    // (unstable-packages final prev);
}
