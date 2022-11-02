devcontainerの癖が強いので色々調べる。

- そもそもVSCodeでcontainer内で開発する際の動きは https://code.visualstudio.com/docs/devcontainers/containers を一読しておくとよさそう。
- devcontainer.jonの記載方法などは https://containers.dev/implementors/json_reference/ が良い。

# このプラグインは何をよしなにしてくれるのか
- updateRemoteUserUIDという設定 (defaultがtrue) によって、コンテナ内のユーザーのuidとgidをVSCodeを立ち上げているユーザーのものに自動変換してくれる。これにより、VSCode中のファイル操作でパーミッションの問題を回避できる。これを効果させるには以下の準備が必要。
  - non-rootなuserがイメージ内に既にあるようにbuildする。ちなみにrun時に/etc/passwdをbind mountするような仕掛け[^1]だとうまくいかなかった (devcontainerの起動自体に失敗する)。
  - ↑で作ったnon-rootなuserをdevcontainer.jsonのremoteUserで指定する。
  - (2022年10月時点でdev containerのパーミッション系の日本語記事を探すと、この自動変換を活用せず手動で対処しようとする記事がいくつか見つかるので、当初は無かった機能なのかもしれない)
- git関連の設定がホストから引き継がれる

[^1]: `docker run -v /etc/group:/etc/group:ro -v /etc/passwd:/etc/passwd:ro -u $(id -u $USER):$(id -g $USER)`みたいな方法

# コンテナの指定方法
## [Dockerfileを指定する場合](./use_dockerfile/)
- devcontainer.jsonの記述はdockerfileの場所と上記remoteUserの指定だけでよい。
- 作業ディレクトリのbind mountは勝手に実行される模様。

## [docker-compose.ymlを使う場合](./use_docker_compose/)
- devcontainer.jsonでdockerComposeFileとserviceの指定が必要になる。
- 加えて作業ディレクトリのbind mountは自分で指定する必要がある。つまり、devcontainer.jsonでworkspaceFolderの指定をして、さらにdocker-compose.yml側で`volumes: - ${PWD}:${PWD}`などのbind mount指定が必要になる
- (以前は[updateRemoteUserUIDがdocker compose指定では効かなかったらしい](https://github.com/microsoft/vscode-remote-release/issues/2228)が、今は大丈夫と思う)

## [VSCodeが用意したおススメのコンテナを使う場合](./provided/)
- [こちらのとおり](https://code.visualstudio.com/docs/devcontainers/create-dev-container#_automate-dev-container-creation)、既存のおススメコンテナがあるので、そこからスタートするでも良い。上述のようなnon-root userの設定等は済んでいるはず。

# その他ポイント
- 記載ファイルのパスは.devcontainer/devcontainer.jsonまたは.devcontainer.json。