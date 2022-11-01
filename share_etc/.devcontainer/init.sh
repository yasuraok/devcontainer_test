# https://qiita.com/noonworks/items/472008c25a20d0598505

cat << EOF > .devcontainer/.env
UID=$(id -u $USER)
GID=$(id -g $USER)
USERNAME=$USER
EOF