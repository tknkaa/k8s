# Step 1: Run the app in a Pod

Fill in every `___` in `app/Dockerfile` and `pod.yaml`.

```sh
minikube start
docker build -t hello:v1 app/
minikube image load hello:v1
kubectl apply -f steps/01-pod/pod.yaml
kubectl get pods
kubectl port-forward pod/hello 8000:8000
curl localhost:8000
```

Try breaking it:
- Change the image tag to one that does not exist, then run `kubectl describe pod hello`.
- Delete the Pod with `kubectl delete pod hello`. Does it come back? (This is why step 2 exists.)
