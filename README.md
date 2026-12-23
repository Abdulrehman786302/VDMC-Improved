# VDMC-Improved

A faster version of the MPEG V-DMC test model encoder (ISO/IEC 23090-29, video-based dynamic mesh coding).
The slow stages run in parallel. In all our tests the output file is **identical, byte for byte**.

Based on [mpeg-vdmc-tm](https://github.com/MPEGGroup/mpeg-vdmc-tm) version 14.0 (commit `ecffe42`).
This is not an official MPEG version and is not endorsed by MPEG or ISO/IEC.

Project page: https://abdulrehman786302.github.io/VDMC-Improved/

## Results

Ten frames of a public recording (CWIPC-SXR, football scene), about 9,600 triangles per frame, 2048 x 2048 texture,
HEVC reference encoder, Intel Core i9-14900HX laptop **on battery**, mean of two runs:

| Stage | Original (s per frame) | Improved (s per frame) | Speed-up |
|---|---|---|---|
| Mesh preparation | 3.7 | 2.3 | 1.6 |
| Colour transfer | 22.3 | 7.7 | 2.9 |
| Texture video | 12.5 | 12.4 | 1.0 |
| Other | 1.3 | 1.7 | - |
| **Total** | **39.8** | **24.1** | **1.7** |

Same output: all four timing runs gave the same file, and 33 of 33 other single-frame files were identical too.

Limits: the speed was measured on one recording, and the two improved runs differ by 13 %. The video encoder itself is not faster.

## What changed

| Change | File |
|---|---|
| Simplification and texture layout of all frames of a group run in parallel | `encoderPreprocess.cpp` |
| Fitting of the base mesh runs in parallel | `geometryParametrization.cpp`, `mesh.hpp` |
| Colour transfer: parallel sampling and search, unused searches skipped | `transferColor.cpp` |
| New option `gofSplitAtIntra`: with `analyzeGof`, start a new group of frames at every intra base mesh (off by default) | `sequenceInfo.cpp`, `encodeApp.cpp` |
| Optional texture smoothing and normal test in the colour transfer (off by default) | `transferColor.cpp` |
| `VDMC_VV_THREADS=<n>`: threads for VVenC (1 by default). Other values can change the file | `vvVideoEncoder.cpp` |
| `VDMC_DUMP_STAGES=<folder>`: the decoder also writes the levels of detail | `decoder.cpp` |
| Fix in the mmetric library: missing texture indices gave a black texture | `dependencies/patches/mmetric` |

All differences to MPEG's version are in [`patches/changes-vs-mpeg-v14.0.patch`](patches/changes-vs-mpeg-v14.0.patch).

**One setting differs from MPEG's default:** `cfg/hm/displacements-ai.cfg` uses QP 28 instead of 8, because QP 8 is very slow.
Set it back to 8 for MPEG's common test conditions. In our comparison, both encoders used 28.

## Use with Docker

Load the ready image (Linux, x86-64):

```bash
docker load -i docker/vdmc-improved-1.0.tar.gz
```

or build it (needs internet, CMake downloads HM, VTM, VVenC, UVAtlas and others):

```bash
docker build -t vdmc-improved:1.0 .
```

Encode and decode. Put your meshes and `encoder.cfg` in one folder and mount it as `/data`:

```bash
docker run --rm -v "/path/to/folder:/data" vdmc-improved:1.0 encode --config=/data/encoder.cfg --compressed=/data/out.vmesh
docker run --rm -v "/path/to/folder:/data" vdmc-improved:1.0 decode --compressed=/data/out.vmesh --decMesh=/data/dec_%04d.obj --decTex=/data/dec_%04d.png --decMat=/data/dec_%04d.mtl --dequantizeUV=1 --textureVideoDecoderConvertConfig=cfg/hdrconvert/yuv420tobgr444.cfg
```

[`docker/encoder_example.cfg`](docker/encoder_example.cfg) holds the settings of our single-frame tests. Change the paths, the frame count
and `minPosition` / `maxPosition` (the bounding box of your meshes). All other options: `encode --help`, and the
[manual of the test model](https://github.com/MPEGGroup/mpeg-vdmc-tm).

## Licence

- The test model is Copyright (c) 2022, ISO/IEC, under a BSD 3-Clause licence: [`COPYING`](COPYING). It grants **no patent rights**.
- Only the changes made here are Copyright (c) 2026, Abdul Rehman, under BSD 2-Clause: [`LICENSE`](LICENSE).
- Libraries in the Docker image and in the build: [`THIRD_PARTY.md`](THIRD_PARTY.md).
