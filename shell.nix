let
  sources = import ./npins;
in
{
  pkgs ? import sources.nixpkgs { config.allowUnfree = true; },
  wrappers ? import ./wrappers { inherit pkgs; },
}:
let
  inherit (builtins) mapAttrs attrValues;

in
pkgs.mkShellNoCC {
  packages =
    (
      removeAttrs wrappers [ "self" ]
      |> mapAttrs (_name: module: module { }) # the comment is here to make the expr not a single line
      |> attrValues
    )
    ++ [
      pkgs.nixfmt
      pkgs.nixd
    ];
}
