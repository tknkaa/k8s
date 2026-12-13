{
  description = "k8s playground";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
  };

  outputs = inputs: {
    devShells = builtins.mapAttrs (system: pkgs: {
      default = pkgs.mkShell {
        buildInputs = [
          pkgs.minikube
          pkgs.kubectl
          pkgs.go
          pkgs.yamlfmt
          (pkgs.writeShellScriptBin "docker" ''exec podman "$@"'')
        ];

        MINIKUBE_ROOTLESS = "true";
        MINIKUBE_DRIVER = "podman";
        MINIKUBE_CONTAINER_RUNTIME = "containerd";
      };
    }) inputs.nixpkgs.legacyPackages;

    formatter = builtins.mapAttrs (system: pkgs: pkgs.nixfmt) inputs.nixpkgs.legacyPackages;
  };
}
