# Third-party notices

Kminer is distributed as binaries. It is a fork of blackwell_pearl_miner 0.3.0 (ISC License, see `LICENSE`) and
includes the following components, which keep their own licenses.

## Pearl

https://github.com/pearl-research-labs/pearl, pinned commit 82e6eee7076aafe10123e08db78f100d270c0582.
Used: the `zk-pow` verifier and `pearl-blake3` crates (Rust dependencies) and CUDA headers from
`miner/pearl-gemm/csrc` (BLAKE3, noise generation, commitment hash, proof-of-work utilities) that the
kernels include. Its `plonky2` dependency is licensed MIT OR Apache-2.0.

```
ISC License

Copyright (c) 2025-2026 Pearl Research Labs
Copyright (c) 2015-2016 The Decred developers

Permission to use, copy, modify, and distribute this software for any
purpose with or without fee is hereby granted, provided that the above
copyright notice and this permission notice appear in all copies.

THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES
WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF
MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR
ANY SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES
WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN
ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF
OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.

---

This monorepo contains multiple sub-projects, each with its own LICENSE
file. See the LICENSE in each sub-directory for details:

  node/             ISC                (Pearl Research Labs)
  wallet/           ISC                (Pearl Research Labs)
  spv/              MIT                (Lightning Labs)
  plonky2/          MIT OR Apache-2.0  (The Plonky2 Authors, Pearl Research Labs)
  xmss/external/    CC0-1.0
  miner/pearl-gemm/third_party/cutlass/  BSD-3-Clause (NVIDIA)
```

## CUTLASS (used by the Pearl CUDA headers)

https://github.com/NVIDIA/cutlass, header-only, used by the Pearl CUDA headers.

```
Copyright (c) 2017 - 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
SPDX-License-Identifier: BSD-3-Clause

Redistribution and use in source and binary forms, with or without
modification, are permitted provided that the following conditions are met:

1. Redistributions of source code must retain the above copyright notice, this
list of conditions and the following disclaimer.

2. Redistributions in binary form must reproduce the above copyright notice,
this list of conditions and the following disclaimer in the documentation
and/or other materials provided with the distribution.

3. Neither the name of the copyright holder nor the names of its
contributors may be used to endorse or promote products derived from
this software without specific prior written permission.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE
FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.

Certain files within this repository are subject to separate licensing terms:

- The files located in the `python/CuTeDSL` directory are licensed under the
  NVIDIA End User License Agreement (EULA). Please refer to
  https://docs.nvidia.com/cutlass/media/docs/pythonDSL/license.html
  for the full terms.
```

## tominer

https://github.com/tomprl/tominer, version 1.1.3 (commit 16a9932). Used: the `compact128` CUDA kernels and their
helper headers (job preparation kernels and the sm_120a PearlHash mining kernel), which drive Kminer's default
kernel (`--variant 128`). Kminer modified them (signal byte, an optional XOR after the operand rebuild, and the IMMA
operand types are build options).

```
MIT License

Copyright (c) 2026 Tom Pearl

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

## Rust crates

The binaries contain these Rust crates, each under its own license (as declared by the crate). The complete
license text of every crate is in `LICENSES-THIRD-PARTY.txt`.

| Crate | License | Targets |
| --- | --- | --- |
| adler2 v2.0.1 | 0BSD OR MIT OR Apache-2.0 | linux, windows |
| ahash v0.8.12 | MIT OR Apache-2.0 | linux, windows |
| aho-corasick v1.1.5 | Unlicense OR MIT | linux, windows |
| ansi_term v0.12.1 | MIT | linux |
| anstream v1.0.0 | MIT OR Apache-2.0 | linux, windows |
| anstyle v1.0.14 | MIT OR Apache-2.0 | linux, windows |
| anstyle-parse v1.0.0 | MIT OR Apache-2.0 | linux, windows |
| anstyle-query v1.1.5 | MIT OR Apache-2.0 | linux, windows |
| anstyle-wincon v3.0.11 | MIT OR Apache-2.0 | windows |
| anyhow v1.0.104 | MIT OR Apache-2.0 | linux, windows |
| arrayvec v0.7.8 | MIT OR Apache-2.0 | linux, windows |
| atty v0.2.14 | MIT | linux, windows |
| base64 v0.21.7 | MIT OR Apache-2.0 | linux, windows |
| bincode v1.3.3 | MIT | linux, windows |
| bitflags v1.3.2 | MIT/Apache-2.0 | linux, windows |
| blake3 v1.8.7 | CC0-1.0 OR Apache-2.0 OR Apache-2.0 WITH LLVM-exception | linux, windows |
| block-buffer v0.10.4 | MIT OR Apache-2.0 | linux, windows |
| byteorder v1.5.0 | Unlicense OR MIT | linux, windows |
| cfg-if v1.0.5 | MIT OR Apache-2.0 | linux, windows |
| clap v2.34.0 | MIT | linux, windows |
| clap v4.6.7 | MIT OR Apache-2.0 | linux, windows |
| clap_builder v4.6.7 | MIT OR Apache-2.0 | linux, windows |
| clap_derive v4.6.7 | MIT OR Apache-2.0 | linux, windows |
| clap_lex v1.1.1 | MIT OR Apache-2.0 | linux, windows |
| colorchoice v1.0.5 | MIT OR Apache-2.0 | linux, windows |
| const-random v0.1.18 | MIT OR Apache-2.0 | linux, windows |
| const-random-macro v0.1.16 | MIT OR Apache-2.0 | linux, windows |
| constant_time_eq v0.4.2 | CC0-1.0 OR MIT-0 OR Apache-2.0 | linux, windows |
| cpufeatures v0.2.17 | MIT OR Apache-2.0 | linux, windows |
| cpufeatures v0.3.1 | MIT OR Apache-2.0 | linux, windows |
| crc32fast v1.5.4 | MIT OR Apache-2.0 | linux, windows |
| crossbeam-channel v0.5.17 | MIT OR Apache-2.0 | linux, windows |
| crossbeam-deque v0.8.8 | MIT OR Apache-2.0 | linux, windows |
| crossbeam-epoch v0.9.21 | MIT OR Apache-2.0 | linux, windows |
| crossbeam-utils v0.8.23 | MIT OR Apache-2.0 | linux, windows |
| crunchy v0.2.4 | MIT | linux, windows |
| crypto-common v0.1.7 | MIT OR Apache-2.0 | linux, windows |
| darling v0.24.1 | MIT | linux, windows |
| darling_core v0.24.1 | MIT | linux, windows |
| darling_macro v0.24.1 | MIT | linux, windows |
| digest v0.10.7 | MIT OR Apache-2.0 | linux, windows |
| either v1.19.0 | MIT OR Apache-2.0 | linux, windows |
| env_logger v0.10.2 | MIT OR Apache-2.0 | linux, windows |
| env_logger v0.9.3 | MIT OR Apache-2.0 | linux, windows |
| fixed-hash v0.7.0 | MIT OR Apache-2.0 | linux, windows |
| fixed-hash v0.8.0 | MIT OR Apache-2.0 | linux, windows |
| flate2 v1.1.11 | MIT OR Apache-2.0 | linux, windows |
| generic-array v0.14.7 | MIT | linux, windows |
| getrandom v0.2.17 | MIT OR Apache-2.0 | linux, windows |
| getrandom v0.3.4 | MIT OR Apache-2.0 | linux, windows |
| hashbrown v0.14.5 | MIT OR Apache-2.0 | linux, windows |
| heck v0.3.3 | MIT OR Apache-2.0 | linux, windows |
| heck v0.5.0 | MIT OR Apache-2.0 | linux, windows |
| hex v0.4.3 | MIT OR Apache-2.0 | linux, windows |
| humantime v2.4.0 | MIT OR Apache-2.0 | linux, windows |
| ident_case v1.0.1 | MIT/Apache-2.0 | linux, windows |
| impl-serde v0.4.0 | MIT OR Apache-2.0 | linux, windows |
| is-terminal v0.4.17 | MIT | linux, windows |
| is_terminal_polyfill v1.70.2 | MIT OR Apache-2.0 | linux, windows |
| itertools v0.11.0 | MIT OR Apache-2.0 | linux, windows |
| itertools v0.14.0 | MIT OR Apache-2.0 | linux, windows |
| itoa v1.0.18 | MIT OR Apache-2.0 | linux, windows |
| keccak-hash v0.8.0 | MIT OR Apache-2.0 | linux, windows |
| layout-macro v0.1.0 | ISC (part of Pearl) | linux, windows |
| lazy_static v1.5.1 | MIT OR Apache-2.0 | linux, windows |
| libc v0.2.191 | MIT OR Apache-2.0 | linux, windows |
| log v0.4.35 | MIT OR Apache-2.0 | linux, windows |
| memchr v2.8.3 | Unlicense OR MIT | linux, windows |
| miniz_oxide v0.9.1 | MIT OR Zlib OR Apache-2.0 | linux, windows |
| num v0.4.3 | MIT OR Apache-2.0 | linux, windows |
| num-bigint v0.4.8 | MIT OR Apache-2.0 | linux, windows |
| num-complex v0.4.6 | MIT OR Apache-2.0 | linux, windows |
| num-integer v0.1.47 | MIT OR Apache-2.0 | linux, windows |
| num-iter v0.1.46 | MIT OR Apache-2.0 | linux, windows |
| num-rational v0.4.2 | MIT OR Apache-2.0 | linux, windows |
| num-traits v0.2.19 | MIT OR Apache-2.0 | linux, windows |
| once_cell v1.21.4 | MIT OR Apache-2.0 | linux, windows |
| once_cell_polyfill v1.70.2 | MIT OR Apache-2.0 | windows |
| pearl-blake3 v0.1.0 | ISC (part of Pearl) | linux, windows |
| plonky2 v1.1.0 | MIT OR Apache-2.0 (part of Pearl) | linux, windows |
| plonky2_field v1.0.0 | MIT OR Apache-2.0 (part of Pearl) | linux, windows |
| plonky2_maybe_rayon v1.0.0 | MIT OR Apache-2.0 (part of Pearl) | linux, windows |
| plonky2_util v1.0.0 | MIT OR Apache-2.0 (part of Pearl) | linux, windows |
| ppv-lite86 v0.2.21 | MIT OR Apache-2.0 | linux, windows |
| primitive-types v0.10.1 | MIT OR Apache-2.0 | linux, windows |
| primitive-types v0.12.2 | MIT OR Apache-2.0 | linux, windows |
| proc-macro-error v1.0.4 | MIT OR Apache-2.0 | linux, windows |
| proc-macro-error-attr v1.0.4 | MIT OR Apache-2.0 | linux, windows |
| proc-macro2 v1.0.107 | MIT OR Apache-2.0 | linux, windows |
| quote v1.0.47 | MIT OR Apache-2.0 | linux, windows |
| rand v0.8.8 | MIT OR Apache-2.0 | linux, windows |
| rand v0.9.5 | MIT OR Apache-2.0 | linux, windows |
| rand_chacha v0.3.1 | MIT OR Apache-2.0 | linux, windows |
| rand_chacha v0.9.0 | MIT OR Apache-2.0 | linux, windows |
| rand_core v0.6.4 | MIT OR Apache-2.0 | linux, windows |
| rand_core v0.9.5 | MIT OR Apache-2.0 | linux, windows |
| rayon v1.12.0 | MIT OR Apache-2.0 | linux, windows |
| rayon-core v1.13.0 | MIT OR Apache-2.0 | linux, windows |
| regex v1.13.1 | MIT OR Apache-2.0 | linux, windows |
| regex-automata v0.4.18 | MIT OR Apache-2.0 | linux, windows |
| regex-syntax v0.8.11 | MIT OR Apache-2.0 | linux, windows |
| ring v0.17.14 | Apache-2.0 AND ISC | linux, windows |
| rustc-hex v2.1.0 | MIT/Apache-2.0 | linux, windows |
| rustls v0.23.46 | Apache-2.0 OR ISC OR MIT | linux, windows |
| rustls-pki-types v1.16.0 | MIT OR Apache-2.0 | linux, windows |
| rustls-webpki v0.103.17 | ISC | linux, windows |
| serde v1.0.229 | MIT OR Apache-2.0 | linux, windows |
| serde_core v1.0.229 | MIT OR Apache-2.0 | linux, windows |
| serde_derive v1.0.229 | MIT OR Apache-2.0 | linux, windows |
| serde_json v1.0.154 | MIT OR Apache-2.0 | linux, windows |
| serde_with v3.24.0 | MIT OR Apache-2.0 | linux, windows |
| serde_with_macros v3.24.0 | MIT OR Apache-2.0 | linux, windows |
| sha2 v0.10.9 | MIT OR Apache-2.0 | linux, windows |
| simd-adler32 v0.3.10 | MIT | linux, windows |
| socket2 v0.5.10 | MIT OR Apache-2.0 | linux, windows |
| sorted-vec v0.8.11 | Apache-2.0 | linux, windows |
| starky v1.1.0 | MIT OR Apache-2.0 (part of Pearl) | linux, windows |
| static_assertions v1.1.0 | MIT OR Apache-2.0 | linux, windows |
| strsim v0.11.1 | MIT | linux, windows |
| strsim v0.8.0 | MIT | linux, windows |
| structopt v0.3.26 | Apache-2.0 OR MIT | linux, windows |
| structopt-derive v0.4.18 | Apache-2.0/MIT | linux, windows |
| subtle v2.6.1 | BSD-3-Clause | linux, windows |
| syn v1.0.109 | MIT OR Apache-2.0 | linux, windows |
| syn v2.0.119 | MIT OR Apache-2.0 | linux, windows |
| syn v3.0.9 | MIT OR Apache-2.0 | linux, windows |
| termcolor v1.4.1 | Unlicense OR MIT | linux, windows |
| textwrap v0.11.0 | MIT | linux, windows |
| thiserror v1.0.69 | MIT OR Apache-2.0 | linux, windows |
| thiserror-impl v1.0.69 | MIT OR Apache-2.0 | linux, windows |
| tikv-jemalloc-sys v0.6.1+5.3.0-1-ge13ca993e8ccb9ba9847cc330696e02839f328f7 | MIT/Apache-2.0 | linux |
| tikv-jemallocator v0.6.1 | MIT/Apache-2.0 | linux |
| tiny-keccak v2.0.2 | CC0-1.0 | linux, windows |
| typenum v1.20.1 | MIT OR Apache-2.0 | linux, windows |
| uint v0.9.5 | MIT OR Apache-2.0 | linux, windows |
| unicode-ident v1.0.27 | (MIT OR Apache-2.0) AND Unicode-3.0 | linux, windows |
| unicode-segmentation v1.13.3 | MIT OR Apache-2.0 | linux, windows |
| unicode-width v0.1.14 | MIT OR Apache-2.0 | linux, windows |
| unroll v0.1.5 | MIT OR Apache-2.0 | linux, windows |
| untrusted v0.9.0 | ISC | linux, windows |
| utf8parse v0.2.2 | Apache-2.0 OR MIT | linux, windows |
| vec_map v0.8.2 | MIT/Apache-2.0 | linux, windows |
| web-time v1.1.0 | MIT OR Apache-2.0 | linux, windows |
| webpki-roots v1.0.12 | CDLA-Permissive-2.0 | linux, windows |
| winapi v0.3.9 | MIT/Apache-2.0 | windows |
| winapi-util v0.1.11 | Unlicense OR MIT | windows |
| windows-link v0.2.1 | MIT OR Apache-2.0 | windows |
| windows-sys v0.52.0 | MIT OR Apache-2.0 | windows |
| windows-sys v0.61.2 | MIT OR Apache-2.0 | windows |
| windows-targets v0.52.6 | MIT OR Apache-2.0 | windows |
| windows_x86_64_msvc v0.52.6 | MIT OR Apache-2.0 | windows |
| zerocopy v0.8.63 | BSD-2-Clause OR Apache-2.0 OR MIT | linux, windows |
| zeroize v1.9.2 | Apache-2.0 OR MIT | linux, windows |
| zk-pow v0.1.0 | ISC (part of Pearl) | linux, windows |
| zmij v1.0.23 | MIT | linux, windows |

TLS uses `rustls` with `ring` (Apache-2.0 AND ISC, plus parts derived from OpenSSL/BoringSSL under their permissive
licenses) and the Mozilla root certificates from `webpki-roots` (CDLA-Permissive-2.0).

## NVIDIA CUDA

The kernel library embedded in the Kminer binaries statically links the CUDA runtime (`libcudart_static` on Linux,
`cudart_static.lib` on Windows), which NVIDIA licenses as a redistributable component under the CUDA Toolkit End
User License Agreement (https://docs.nvidia.com/cuda/eula/). Distributors of binaries must comply with that agreement.
