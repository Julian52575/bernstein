#!/bin/bash

# Apply Kubernetes configurations
kubectl apply -f cadvisor.daemonset.yaml
kubectl apply -f postgres.secret.yaml \
    -f postgres.configmap.yaml \
    -f postgres.volume.yaml \
    -f postgres.deployment.yaml \
    -f postgres.service.yaml

kubectl apply -f redis.configmap.yaml \
    -f redis.deployment.yaml \
    -f redis.service.yaml

kubectl apply -f poll.deployment.yaml \
    -f worker.deployment.yaml \
    -f result.deployment.yaml \
    -f poll.service.yaml \
    -f result.service.yaml \
    -f poll.ingress.yaml \
    -f result.ingress.yaml

kubectl apply -f traefik.rbac.yaml \
    -f traefik.deployment.yaml \
    -f traefik.service.yaml

# Get the name of the PostgreSQL pod
POSTGRES_DEPLOYMENT_ID=$(kubectl get pods -l app=postgres -o jsonpath="{.items[0].metadata.name}")
POSTGRES_CONTAINER_ID="postgres" # Use the name of your container
USERNAME="tmp"
echo "Disabled last steps..."

# Create database manually after first deploy
echo "CREATE TABLE votes (id text PRIMARY KEY, vote text NOT NULL);" | kubectl exec -i $POSTGRES_DEPLOYMENT_ID \
    -c $POSTGRES_CONTAINER_ID -- psql -U $USERNAME

# Adds 2 fake DNS to /etc/hosts
echo "$(kubectl get nodes -o jsonpath='{.items[*].status.addresses[?(@.type=="ExternalIP")].address}')" \
    "poll.dop.io result.dop.io" | sudo tee -a /etc/hosts
