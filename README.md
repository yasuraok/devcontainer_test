devcontainerの癖が強いので色々調べる。
https://containers.dev/implementors/json_reference/ 

# 基本
- non-rootなuserがイメージ内に既にあるようにbuildする。run時に/etc/passwdをbind mountするような仕掛けだとdevcontainerの起動自体に失敗する
- ↑で作ったnon-rootなuserをdevcontainer.jsonのremoteUserで指定してやると、updateRemoteUserUIDの機能により、uidとgidがhostと同じものにマップされるので、VSCode内でファイルの編集が普通にできる

# Dockerfileを指定する場合
- devcontainer.jsonの記述はdockerfileの場所と上記remoteUserの指定だけでよい。
- 作業ディレクトリのbind mountは勝手に実行される模様。

# docker-compose.ymlを使う場合
- devcontainer.jsonでdockerComposeFileとserviceの指定が必要になる。
- 加えて作業ディレクトリのbind mountは自分で指定する必要がある。つまり、devcontainer.jsonでworkspaceFolderの指定をして、さらにdocker-compose.yml側で`volumes: - ${PWD}:${PWD}`などのbind mount指定が必要になる