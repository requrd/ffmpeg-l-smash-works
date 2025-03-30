FROM debian:bookworm-slim as build
RUN apt-get install build-essential cmake ninja-build libmp3lame-dev libopus-dev libvorbis-dev libvpx-dev libx265-dev libx264-dev libavcodec-dev libavformat-dev libswscale-dev libatomic-ops-dev libdevil-dev automake libtool autoconf nodejs &&\
    apt-get install meson npm