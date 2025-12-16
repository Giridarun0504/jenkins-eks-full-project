TAG=$1
sed -i "s/IMAGE_TAG/$TAG/g" k8s/deployment.yaml
kubectl apply -f k8s/