# ffmpeg-l-smash-works
[本家](git@github.com:tobitti0/Docker-AviSynthplus.git) をvaapiを有効にした。
[ここ](https://komone-life.com/2021/03/14/epgstation-v2-vaapi/)によると、intelのドライバが必要らしいので、[大元](https://github.com/jrottenberg/ffmpeg/blob/main/docker-images/8.0/vaapi2404/Dockerfile)を参考に、ドライバをインストールした。

## build
```
$ docker build . -t requrd/ffmpeg-l-smash-works:vaapi-8.0
```

