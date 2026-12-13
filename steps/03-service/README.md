# Step 3: Reach the Pods through a Service

A Service gives the Pods of a Deployment one stable address and spreads requests across them.

Fill in every `___` in `service.yaml`.

```sh
kubectl apply -f steps/03-service/service.yaml
kubectl get service hello
kubectl get endpoints hello
kubectl port-forward service/hello 8080:80
for i in $(seq 10); do curl -s localhost:8080; done
```

Questions:
- Does the output show different Pod names? Compare with `port-forward deployment/hello` from step 2.
- What do `port` and `targetPort` each mean? Check `kubectl explain service.spec.ports`.
- Change the selector to a label no Pod has. What does `kubectl get endpoints hello` show?

Stretch: Ingress.

```sh
minikube addons enable ingress
```

Write `ingress.yaml` yourself using `kubectl explain ingress.spec` and the official Ingress docs, then reach the app through the minikube IP.
