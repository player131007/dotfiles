{ config, pkgs, ... }:
let
  fetchGuesthouse =
    path:
    builtins.fetchurl "https://raw.githubusercontent.com/ruxnhq/guesthouse/36710685ded9ad6782cc9e38b1b3a6e05d9b68b8/${path}";
in
{
  imports = [ (fetchGuesthouse "packaging/nix/module.nix") ];

  programs.guesthouse = {
    enable = true;
    package = pkgs.callPackage (fetchGuesthouse "packaging/nix/package.nix") { };
  };

  boot.devShmSize = "100%"; # the memory file is created in /dev/shm
  hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
    version = "615.78.08";
    sha256_64bit = "sha256-Pj9t3cLudnoIGFMAr3vjyyhuznZpjS3eNSRZl4LQf/4=";
    openSha256 = "sha256-HBINiOjL0ZJLIAJeNIBYHBnwgUXtNwPPtnFpAI1YwF4=";
    settingsSha256 = "sha256-inDRpG02sdDgHmlqgu/DsgK8OFdOt1fZIYyXdhlGC/c=";
    persistencedSha256 = "sha256-RzeR6Ldct6MUxjnXRyThdh5Y3jjMehTVg85MtwuWNX4=";
  };
}
