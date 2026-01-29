#!/bin/bash
WORK_DIR=$(cd $(dirname "$FILE") && pwd)
DOCKER_IMAGE_NAME=$(basename $(cd $(dirname "$FILE") && pwd))

docker build --build-arg http_proxy=${http_proxy} --build-arg https_proxy=${https_proxy} -t ${DOCKER_IMAGE_NAME} - << EOF
  FROM node:lts-slim
EOF

docker run -it --rm \
  -v /etc/group:/etc/group:ro -v /etc/passwd:/etc/passwd:ro -u $(id -u $USER):$(id -g $USER) \
  -v ${WORK_DIR}:/work -w /work \
  ${DOCKER_IMAGE_NAME} bash