# Step 2: Run Pods with a Deployment

Fill in every `___` in `deployment.yaml`.

```sh
kubectl delete pod hello
kubectl apply -f steps/02-deployment/deployment.yaml
kubectl get deployment,replicaset,pods
```

Try it:
- Delete one Pod with `kubectl delete pod <name>`. What happens?
- Scale with `kubectl scale deployment hello --replicas=5`, then back to 3.
- Run `kubectl port-forward deployment/hello 8000:8000` and curl it several times. The same Pod always answers, because port-forward picks one Pod. Step 3 fixes this with a Service.

Questions to answer with `kubectl explain` and the official docs:
- Why does `selector.matchLabels` have to match `template.metadata.labels`?
- What is the ReplicaSet between the Deployment and the Pods?
