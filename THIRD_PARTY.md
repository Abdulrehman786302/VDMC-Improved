# Licences of this repository and its dependencies

This is a modified copy of the MPEG V-DMC test model. Different parts have different licences.

| Part | Licence | Text |
|---|---|---|
| MPEG V-DMC test model (`source/`, `cfg/`, `scripts/`, `dependencies/cmake`, `dependencies/patches`), Copyright (c) 2022, ISO/IEC | BSD 3-Clause, **no patent rights granted** | `COPYING` |
| Changes made in this repository, Copyright (c) 2026, Abdul Rehman | BSD 2-Clause | `LICENSE` |

The ISO/IEC notice stays valid for all files of the test model, also for the modified ones.
The names of ISO/IEC and of the contributors may not be used to promote this version.

## Fetched by CMake during the build and linked into the binaries of the Docker image

| Component | Version | Licence | Text in `licenses/` |
|---|---|---|---|
| HM (HEVC reference software) | HM-16.21+SCM-8.8 | BSD 3-Clause, no patent rights | `HM.txt` |
| VTM (VVC reference software) | VTM-21.2 | BSD 3-Clause, no patent rights | `VTM.txt` |
| VVenC | 1.7.0 | Clear BSD, no patent rights | `VVenC.txt` |
| VVdeC (compiled, not used by the decoder) | 1.6.0 | Clear BSD, no patent rights | `VVdeC.txt` |
| UVAtlas, DirectXMesh, DirectXMath, DirectX-Headers | pinned commits | MIT | `UVAtlas.txt`, `DirectXMesh.txt`, `DirectXMath.txt`, `DirectX-Headers.txt` |
| mpeg-pcc-mmetric | 1.1.7 | BSD 3-Clause, no patent rights | `mpeg-pcc-mmetric.md`, which also lists its own dependencies (Eigen, PCQM: MPL 2.0; GLFW: zlib; GLM, glad, stb, cxxopts: MIT) |
| tinyply | 2.3.4 | Unlicense (public domain) | in its repository |

## Copies inside this repository (`dependencies/`)

| Component | Licence |
|---|---|
| nanoflann | BSD 2-Clause (in the file header) |
| schroedinger (arithmetic coder) | MPL / GPL / LGPL / MIT, used here under MIT (`licenses/schroedinger-MIT.txt`) |
| program-options-lite, libmd5, sal | see the file headers |

## Patents

None of these licences clearly grants rights to video or mesh coding patents. V-DMC, HEVC and VVC may be
covered by patents of third parties. Whoever uses this software in a product must clarify this on their own.
