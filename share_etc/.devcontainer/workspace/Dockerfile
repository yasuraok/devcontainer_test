FROM ubuntu

# 環境構築中から必要な基本要素をインストールする
# archive.ubuntu.comが日本からは遅いのでmirrorの自動選択に変更
ENV DEBIAN_FRONTEND noninteractive # aptの対話を止める
RUN sed -i.bak -e "s%http://archive.ubuntu.com/ubuntu/%mirror://mirrors.ubuntu.com/mirrors.txt%g" /etc/apt/sources.list
RUN apt-get update \
 && apt install -y sudo ca-certificates software-properties-common curl \
 && apt-get clean && rm -rf /var/lib/apt/lists/*

###############################################################################

ARG USERNAME
ARG UID
ARG GID

# 既にcontainerにいるアカウントを使う
# RUN groupmod --gid $GID node \
#  && usermod --uid $UID --gid $GID node \
#  && chown -R $UID:$GID /home/node

# ホストの普段使いのユーザーアカウントを登録する https://askubuntu.com/questions/94060/run-adduser-non-interactively
RUN groupadd -g ${GID} ${USERNAME}
RUN adduser --disabled-password --gecos "" --uid ${UID} --gid ${GID} --home /home/${USERNAME} ${USERNAME}
RUN echo ${USERNAME} ALL=NOPASSWD: ALL >> /etc/sudoers # コンテナ内ではパスワード入力を一切不要にする
RUN gpasswd -a ${USERNAME} sudo # sudo を許可する

# その他デフォルトで欲しいもの
RUN apt update && apt install -y \
    vim \
    git \
 && apt-get clean \
 && rm -rf /var/lib/apt/lists/*

USER ${USERNAME}