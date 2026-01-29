# devcontainer 学習リポジトリ（2022年作成）

このリポジトリは、VS CodeのDev Containers拡張機能を初めて使う際に、様々なパターンを試して動作を理解するために作成したものです。

## 参考リンク
- VSCodeでcontainer内で開発する際の基本動作: https://code.visualstudio.com/docs/devcontainers/containers
- devcontainer.jsonの記載方法: https://containers.dev/implementors/json_reference/

## Dev Containers拡張機能が提供する機能
### パーミッション問題の自動解決
- `updateRemoteUserUID`という設定（デフォルトでtrue）によって、コンテナ内のユーザーのUID/GIDをホスト側のユーザーと自動的に一致させてくれる。
- これにより、コンテナ内で作成したファイルがホスト側で正しい所有者になり、パーミッションエラーを回避できる。
- この機能を有効にするには以下の準備が必要：
  - Dockerfile内でnon-rootユーザーを作成しておく
  - devcontainer.jsonの`remoteUser`で上記ユーザーを指定する
  - 注：run時に/etc/passwdをbind mountする方法[^1]は、devcontainerの起動に失敗するため使えない
  - （補足）2022年10月時点では、この自動変換機能を知らずに手動でUID/GIDを合わせる記事が多かった

### その他の便利機能
- Git設定（user.name、user.email等）がホストから自動的に引き継がれる
- SSHキーなどの認証情報も適切に転送される

[^1]: `docker run -v /etc/group:/etc/group:ro -v /etc/passwd:/etc/passwd:ro -u $(id -u $USER):$(id -g $USER)`みたいな方法

---

## 各種実装パターンのサンプル

### [手動でUID/GIDを合わせる方法](./adduser/)
- `updateRemoteUserUID`に頼らず、`initializeCommand`でホストのUID/GIDを取得してDockerfileのbuild argsで渡し、手動でユーザーを作成する方法
- 2022年当初に試した手法だが、`updateRemoteUserUID`機能の発見により不要になった
- 歴史的な経緯を示すために残してある

### [Dockerfileを直接指定する方法](./use_dockerfile/)
- 最もシンプルな構成
- devcontainer.jsonには`dockerfile`のパスと`remoteUser`を指定するだけでよい
- 作業ディレクトリのbind mountは自動的に行われる

### [docker-compose.ymlを使う方法](./use_docker_compose/)
- 複数コンテナを使う場合や、より複雑な構成に対応
- devcontainer.jsonで`dockerComposeFile`と`service`を指定
- 作業ディレクトリのbind mountは明示的にdocker-compose.ymlに記述する必要がある
  - devcontainer.json: `workspaceFolder`を指定
  - docker-compose.yml: `volumes`で実際のマウント設定（例: `${PWD}:${PWD}`）
- 注：以前は`updateRemoteUserUID`がdocker-composeで効かない問題があったが、2022年時点では解決済み

### [VS Code公式テンプレートを使う方法](./provided/)
- VS Codeが[公式に提供するテンプレート](https://code.visualstudio.com/docs/devcontainers/create-dev-container#_automate-dev-container-creation)から始める方法
- non-rootユーザー設定などは最初から組み込まれている
- 主要な言語やフレームワーク向けのテンプレートが用意されている

### [devcontainerを使わない従来の方法](./without_devcontainer/)
- devcontainer以前の、`docker run`を直接使う方法
- `/etc/passwd`をbind mountしてホストユーザーをそのまま利用するアプローチ
- devcontainerの利便性を比較するための参考として残してある

---

## その他のポイント
- devcontainer設定ファイルの配置場所は `.devcontainer/devcontainer.json` または `.devcontainer.json`

## 2026年時点での注意事項
- このリポジトリは2022年の情報に基づいており、現在のdevcontainer仕様とは異なる可能性がある
- 特にNode.jsのバージョン（16-bullseye等）やDebianのコードネームは古い
- `updateRemoteUserUID`機能は現在も有効だが、最新の仕様は[公式ドキュメント](https://code.visualstudio.com/docs/devcontainers/containers)を参照のこと
- 2024年以降はDev Containers仕様が標準化され、VS Code以外のエディタでも対応が進んでいる