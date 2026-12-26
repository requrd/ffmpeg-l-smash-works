# ffmpeg-l-smash-works
- https://github.com/tobitti0/Docker-AviSynthplus と https://www.thun-techblog.com/index.php/blog/linux_amd64_join_logo_scp_env_setup/ を参考に作成した。
- ベースは、https://github.com/jrottenberg/ffmpeg を利用している。

## build
```
$ git submodule update --init --recursive
$ docker build . -t requrd/ffmpeg-l-smash-works:vaapi-8.1
```

手元で確かめるときのビルド。配るイメージは、GitHub Actions がビルドして GHCR に送る。

## 配布

`.github/workflows/image.yml` が `ghcr.io/requrd/ffmpeg-l-smash-works:vaapi-<ffmpeg の版>` をビルドし、スキャンと動作の確認をしてから送る。

| きっかけ | 動き |
|---|---|
| PR | ビルド・スキャン・動作の確認 |
| main へのマージ、手動 (Run workflow) | 上に加えて、GHCR に送る |

毎月 1 日に、Renovate が `ubuntu:24.04` の更新の PR を作り、CI が通ると自動でマージする。そのビルドで、Ubuntu のパッケージの修正も取り込む。
急ぐときは手動で動かす。
送ると、cmcut の Renovate が更新に気づき、cmcut のビルドと反映まで自動で進む。反映のとき、EPGStation が再起動する。
