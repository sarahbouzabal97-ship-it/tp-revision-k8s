#!/bin/sh

set -e

if [ -z "$REGISTRY" ] || [ -z "$TAG" ]; then
    echo "Usage : REGISTRY=sarahbouza TAG=2.0.0 ./script.sh"
    exit 1
fi

for dir in backend-read backend-write frontend; do
    IMAGE="$REGISTRY/$dir:$TAG"

    echo "Build : $IMAGE"
    docker build -t "$IMAGE" "apps/$dir"

    echo "Push : $IMAGE"
    docker push "$IMAGE"

    echo "Terminé : $dir"
done
