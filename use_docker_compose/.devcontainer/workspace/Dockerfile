FROM ubuntu:latest

ARG USERNAME=vscode
ARG UID=1100 # will be overrided by updateRemoteUserUID=true
ARG GID=1100 # will be overrided by updateRemoteUserUID=true

RUN groupadd -g ${GID} ${USERNAME}
RUN adduser --disabled-password --gecos "" --uid ${UID} --gid ${GID} --home /home/${USERNAME} ${USERNAME}
RUN echo ${USERNAME} ALL=NOPASSWD: ALL >> /etc/sudoers # コンテナ内ではパスワード入力を一切不要にする
RUN gpasswd -a ${USERNAME} sudo # sudo を許可する
