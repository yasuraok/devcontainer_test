FROM node:lts-bullseye

ARG USERNAME
ARG UID
ARG GID

RUN apt update && apt install -y \
    vim \
 && apt-get clean \
 && rm -rf /var/lib/apt/lists/*

RUN groupmod --gid $GID node \
 && usermod --uid $UID --gid $GID node \
 && chown -R $UID:$GID /home/node

USER node