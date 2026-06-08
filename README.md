# docker-mirakc-recisdb-miraview

* [recisdb-rs](https://github.com/kazuki0824/recisdb-rs)
* [mirakc](https://github.com/mirakc/mirakc) 
* [miraview](https://github.com/maeda577/miraview)

をdockerで動かす用のスクリプト.

## 依存関係

* linux 64bit
* docker,docker-compose
* 基本的なTS抜き用ハードウェア
  * PLEXなどのISDB-T/Sチューナー
  * B-CASカード/カードリーダー
* [px4_drv](https://github.com/tsukumijima/px4_drv)などのチューナー用ドライバ
* [pcscd](https://linux.die.net/man/8/pcscd)

## 環境構築手順

1. pcscdをインストール.(バージョンはdebian最新と合わせること)
1. このレポジトリをクローン.
   ```sh
   git clone --recursive https://github.com/ozoramore/docker-mirakc-recisdb-miraview
   ```
1. [compose.yml](./compose.yml) を自身の環境に合わせ修正.
1. `docker compose build` 実施,エラーが出たらよしなに
1. `/conf/mirakc/config.yml` を用意(conf/mirakc/config.example.ymlにデモ有り)

以上.

## 起動

```sh
docker compose up -d
```

## 停止

```sh
docker compose down
```
