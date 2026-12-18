#!/bin/sh

set -euxo pipefail

docker build . -t my_image:latest --build-arg MY_LOCAL_VAR=first
kubectl delete job my-job || true
kubectl create job my-job --image=my_image:latest 
kubectl wait --for=condition=complete job/my-job --timeout=60s
kubectl logs jobs/my-job
kubectl delete job my-job

docker build . -t my_image:latest --build-arg MY_LOCAL_VAR=second
kubectl delete job my-job || true
kubectl create job my-job --image=my_image:latest 
kubectl wait --for=condition=complete job/my-job --timeout=60s
kubectl logs jobs/my-job
kubectl delete job my-job
