FROM debian:bookworm-slim AS build
WORKDIR /tmp/workdir
COPY . /tmp/workdir
RUN apt-get update && \
    apt-get install -y build-essential cmake ninja-build checkinstall libmp3lame-dev libopus-dev libvorbis-dev libvpx-dev libx265-dev libx264-dev libavcodec-dev libavformat-dev libswscale-dev libatomic-ops-dev libdevil-dev automake libtool autoconf nodejs &&\
    apt-get install -y meson npm && \
    cd /tmp/workdir/AviSynthPlus && mkdir avisynth-build && cd avisynth-build && \
    cmake ../ -G Ninja && \
    checkinstall --pkgname=avisynth --pkgversion="$(grep -r Version avs_core/avisynth.pc | cut -f2 -d " ")-$(date --rfc-3339=date |sed 's/-//g')-git" --backup=no --deldoc=yes --delspec=yes --deldesc=yes --strip=yes --stripso=yes --addso=yes --fstrans=no --default ninja install