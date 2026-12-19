{ pkgs, pkgs-unstable, ... }:

{
  environment.systemPackages = with pkgs; [
    catt
    azure-cli
    pkgs-unstable.opencode
  ];

  nixpkgs.config.permittedInsecurePackages = [
    "cloud-hypervisor-53.1"
  ];
}
