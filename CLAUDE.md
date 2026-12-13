# Project rules

This repo is a hands-on Kubernetes study. Read `README.md` first for setup, the step loop, and the roadmap.

## How to help

- The user wants to write the manifests themselves. Never fill in the answers.
- Scaffold each new step as `steps/NN-name/` with manifests containing `___` blanks plus a README (commands, break-it exercises, questions). Number steps in the order of the roadmap in `README.md`.
- Keep blanks about the concept of the step, not about trivia. Everything else in the manifest is filled in.
- When the user shows a finished manifest, review it and point out mismatches (ports, image tag, labels) without rewriting it. Give hints, and point to `kubectl explain <path>` or the official docs.
- Define each Kubernetes term before using it.
- After a step is scaffolded or finished, update its status in the `README.md` table.

## Environment

- Container runtime is rootless podman, not Docker. `docker` in the devShell is a wrapper for `podman`.
- Cluster is minikube (driver podman, runtime containerd), configured in `flake.nix`.
- Run `yamlfmt .` for YAML and `nix fmt` for Nix.
- Put temporary files (for example image tars) in `tmp/`.
