#!/bin/bash

set -e
set -x

docker build -t seer-builder -f Dockerfile .

#docker login --username childcareseer
#docker tag seer-analysis-builder childcareseer/seer-analysis-builder
#docker push childcareseer/seer-analysis-builder

aws --profile seer ecr-public get-login-password --region us-east-1 | docker login --username AWS --password-stdin public.ecr.aws/t2h3i4k6
docker tag seer-builder:latest public.ecr.aws/t2h3i4k6/seer-builder:latest
docker push public.ecr.aws/t2h3i4k6/seer-builder:latest
if [[ "$1" != "" ]]; then
    docker tag seer-builder:latest public.ecr.aws/t2h3i4k6/seer-builder:"$1"
    docker push public.ecr.aws/t2h3i4k6/seer-builder:"$1"
else
    docker tag seer-builder:latest public.ecr.aws/t2h3i4k6/seer-builder:dev
    docker push public.ecr.aws/t2h3i4k6/seer-builder:dev
    docker tag seer-builder:latest public.ecr.aws/t2h3i4k6/seer-builder:demo
    docker push public.ecr.aws/t2h3i4k6/seer-builder:demo
    docker tag seer-builder:latest public.ecr.aws/t2h3i4k6/seer-builder:staging
    docker push public.ecr.aws/t2h3i4k6/seer-builder:staging
    docker tag seer-builder:latest public.ecr.aws/t2h3i4k6/seer-builder:prod
    docker push public.ecr.aws/t2h3i4k6/seer-builder:prod
    docker tag seer-builder:latest public.ecr.aws/t2h3i4k6/seer-builder:master
    docker push public.ecr.aws/t2h3i4k6/seer-builder:master
fi


# EOF
