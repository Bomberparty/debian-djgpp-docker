FROM debian:12

ENV ENABLE_LANGUAGES=c

RUN ["apt-get", "update", "-y"]
RUN ["apt-get", "install", "git", "bison", "flex", "curl", "gcc", "g++", "make", "texinfo", "zlib1g-dev", "g++", "unzip", "neovim", "xz-utils", "bzip2", "-y"]

WORKDIR /builddir
RUN ["git", "clone", "https://github.com/andrewwutw/build-djgpp", "."]
RUN ["./build-djgpp.sh", "12.2.0"]
