{ pkgs, ... }:

{
  virtualisation.docker.enable = true;
  virtualisation.docker.rootless = {
    enable = true;
    setSocketVariable = true;
  };

  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;

  environment.systemPackages = with pkgs; [
    docker-compose

    kubectl
    kubecolor
    k9s
    kubelogin
    stern
    kubernetes-helm
    kustomize
    grafana-loki

    virt-manager
    qemu
  ];

  nixpkgs.config.permittedInsecurePackages = [
    "cloud-hypervisor-53.1"
  ];
}
