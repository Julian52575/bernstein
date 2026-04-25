#!/bin/bash

kubectl delete -f cadvisor.daemonset.yaml
kubectl delete -f postgres.secret.yaml \
	-f postgres.configmap.yaml \
	-f postgres.volume.yaml \
	-f postgres.deployment.yaml \
	-f postgres.service.yaml

kubectl delete -f redis.configmap.yaml \
	-f redis.deployment.yaml \
	-f redis.service.yaml

kubectl delete -f poll.deployment.yaml \
	-f worker.deployment.yaml \
	-f result.deployment.yaml \
	-f poll.service.yaml \
	-f result.service.yaml \
	-f poll.ingress.yaml \
	-f result.ingress.yaml

kubectl delete -f traefik.rbac.yaml \
	-f traefik.deployment.yaml \
	-f traefik.service.yaml
