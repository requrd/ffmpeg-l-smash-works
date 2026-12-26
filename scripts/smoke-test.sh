#!/bin/sh
# ffmpeg で作った動画を、AviSynth+ と L-SMASH-Works (cmcut の CM カットが使う組み合わせ) で読めることを確かめる
set -eu
cd "$(mktemp -d)"
ffmpeg -v error -f lavfi -i testsrc=size=320x240:rate=30 -f lavfi -i sine -t 2 -c:v libx264 -c:a aac in.ts
cat > in.avs <<'AVS'
v = LWLibavVideoSource("in.ts")
a = LWLibavAudioSource("in.ts", stream_index=1)
AudioDub(v, a)
AVS
# L-SMASH-Works が ffmpeg のログを止めるので、出力したフレームを数える (0: 映像、1: 音声)
ffmpeg -nostdin -i in.avs -f framecrc out.txt
frames=$(grep -c '^0,' out.txt || true)
audio=$(grep -c '^1,' out.txt || true)
echo "AviSynth+ で読めた映像: $frames フレーム (60 が正しい)、音声: $audio パケット (1 以上が正しい)"
[ "$frames" = 60 ] && [ "$audio" -gt 0 ]
