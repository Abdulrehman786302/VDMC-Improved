# VDMC-Improved: MPEG V-DMC test model v14.0 with parallel encoder stages, for Linux.
# Binaries are on the PATH (encode, decode), the model's cfg/ folder is in the working directory /vdmc,
# so configs can keep relative cfg/... paths. Mount your own files under /data.
#
# Build:  docker build -t vdmc-improved:1.0 .        (needs network access: CMake fetches HM, VTM, VVenC, UVAtlas, ...)
# Run:    docker run --rm -v "/path/to/data:/data" vdmc-improved:1.0 encode --config=/data/encoder.cfg

# ---------- build stage ----------
FROM ubuntu:22.04 AS build
ARG DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
        build-essential cmake ninja-build git ca-certificates \
        libx11-dev libxrandr-dev libxinerama-dev libxcursor-dev libxi-dev libxext-dev libxvmc-dev
# CMake applies the dependency patches with "git am", which needs a committer identity
RUN git config --global user.email "build@localhost" && git config --global user.name "build"

WORKDIR /src
COPY . .
RUN cmake -S . -B build/Release -G Ninja \
        -DCMAKE_BUILD_TYPE=Release \
        -DUSE_HM_VIDEO_CODEC=ON -DUSE_VTM_VIDEO_CODEC=ON -DUSE_VV_VIDEO_CODEC=ON \
        -DCMAKE_RUNTIME_OUTPUT_DIRECTORY=/src/build/Release/bin \
        -DCMAKE_ARCHIVE_OUTPUT_DIRECTORY=/src/build/Release/lib \
        -DCMAKE_LIBRARY_OUTPUT_DIRECTORY=/src/build/Release/lib \
    && cmake --build build/Release --parallel 12 --target encode decode

# ---------- runtime stage ----------
FROM ubuntu:22.04
# libgomp1: OpenMP (parallel stages); libx11-6: linked through the metrics library, no window is opened
RUN apt-get update && apt-get install -y --no-install-recommends libgomp1 libx11-6 && find /var/lib/apt/lists -type f -delete
WORKDIR /vdmc
COPY --from=build /src/build/Release/bin/encode /src/build/Release/bin/decode /vdmc/bin/
COPY cfg/ /vdmc/cfg/
COPY LICENSE COPYING THIRD_PARTY.md licenses/ /vdmc/licenses/
ENV PATH="/vdmc/bin:${PATH}"
CMD ["encode", "--help"]
