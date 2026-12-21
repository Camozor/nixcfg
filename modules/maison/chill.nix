{ pkgs, pkgs-unstable, ... }:

{
  environment.systemPackages = with pkgs; [
    catt
    azure-cli
    pkgs-unstable.opencode
  ];
}
