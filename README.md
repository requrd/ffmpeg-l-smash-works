# ffmpeg-l-smash-works
- https://github.com/tobitti0/Docker-AviSynthplus と https://www.thun-techblog.com/index.php/blog/linux_amd64_join_logo_scp_env_setup/ を参考に作成した。
- ベースは、https://github.com/jrottenberg/ffmpeg を利用している。

## build
```
$ git submodule update --init --recursive
$ docker build . -t requrd/ffmpeg-l-smash-works:vaapi-6.1.2
```

