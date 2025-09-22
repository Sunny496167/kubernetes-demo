set -e

NAME="kubernetes-demo-api"
USERNAME="sunnykr453"

IMAGE="$USERNAME/$NAME:latest"

echo "Building image $IMAGE"
docker build -t $IMAGE .

echo "Pushing image $IMAGE"
docker push $IMAGE

echo "Deploying to kubernetes"
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "Getting pods"
kubectl get pods

echo "Getting services"
kubectl get services

echo "Fetching the main service"
kubectl get service $NAME-service
