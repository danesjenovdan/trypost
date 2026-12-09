#!/bin/bash

docker login rg.fr-par.scw.cloud/djnd -u nologin -p $SCW_SECRET_TOKEN
GIT_HASH=$(git rev-parse HEAD)

docker build \
  --build-arg VITE_REVERB_HOST=trypost.danesjenovdan.si \
  --build-arg VITE_REVERB_PORT=443 \
  --build-arg VITE_REVERB_SCHEME=https \
  --build-arg VITE_REVERB_APP_KEY=trypost-reverb-key \
  --build-arg BUILD_COMMIT=${GIT_HASH} \
  -f docker/Dockerfile \
  -t trypost-djnd:latest \
  --target production \
  .

docker tag trypost-djnd:latest rg.fr-par.scw.cloud/djnd/trypost-djnd:latest
docker tag trypost-djnd:latest rg.fr-par.scw.cloud/djnd/trypost-djnd:${GIT_HASH}
docker push rg.fr-par.scw.cloud/djnd/trypost-djnd:latest
docker push rg.fr-par.scw.cloud/djnd/trypost-djnd:${GIT_HASH}
