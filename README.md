# k8s study

Learn Kubernetes by deploying one small app (`app/`, a Go HTTP server that returns its hostname) and adding one concept per step.

## Setup

Enter the devShell (`direnv allow` or `nix develop`). It provides `minikube`, `kubectl`, `go`, `yamlfmt`, and a `docker` wrapper that runs `podman`.

```sh
systemctl --user enable --now podman.socket
minikube start
```

The socket lets minikube find local images by name.

## Loop for every step

```sh
docker build -t hello:v1 app/
minikube image load localhost/hello:v1
kubectl apply -f steps/<NN-name>/
yamlfmt .
```

Each step directory has manifests with `___` blanks and a README with commands and break-it exercises.

## Steps

| Step | Concept | Status |
|---|---|---|
| 01-pod | Pod | scaffolded |
| 02-deployment | Deployment, ReplicaSet, self-healing | done |
| 03-service | Service, Ingress | scaffolded |
| 04-config | ConfigMap, Secret | todo |
| 05-database | StatefulSet, PersistentVolumeClaim | todo |
| 06-rollout | Rolling update, rollback | todo |
| 07-probes | Liveness/readiness probes, resource limits | todo |
| 08-package | Helm or Kustomize | todo |

Update the status column as steps are finished.

## Pitfalls found so far

- podman names images `localhost/<name>`, so manifests must use `image: localhost/hello:v1`.
- `minikube image load <name>` needs `podman.socket`. Without it, load a tar: `podman save localhost/hello:v1 -o tmp/hello.tar && minikube image load tmp/hello.tar`.
- The image shows `46 years ago` because the distroless base fixes build timestamps. It is harmless.
