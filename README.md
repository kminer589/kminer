<p align="center"><img src="assets/kminer-logo-128.png" width="128" height="128" alt="Kminer logo"></p>

# Kminer

Kminer is a GPU miner for **PearlHash** (Pearl, PRL), built and tuned for **NVIDIA RTX 50 series** (Blackwell)
graphics cards, for Windows 10/11 and Linux. Other NVIDIA GPUs of compute capability 8.0 or newer (RTX 30, RTX 40,
data-centre cards) run a generic kernel path. Kminer connects to any Pearl Stratum pool, checks every share with the
official Pearl verifier before it is sent, and shows hashrate, shares, power, temperature and efficiency in a clear
console.

* Algorithm: `pearlhash`
* Dev fee: **0.5 %**, a launch promotional rate until further notice (see [Dev fee](#dev-fee))
* Gapless fee switching: the fee runs on a separate, already connected session, so your mining never pauses for it
* No telemetry: Kminer talks only to the pools you configure
* Download only from the official release page: **https://github.com/kminer589/kminer/releases** (see [Download and verify](#download-and-verify))

## Contents

* [Download and verify](#download-and-verify)
* [Supported GPUs](#supported-gpus)
* [Dev fee](#dev-fee)
* [Quick start](#quick-start)
* [Files in the release](#files-in-the-release)
* [Options](#options)
* [Batch file examples (Windows)](#batch-file-examples-windows)
* [Console and hotkeys](#console-and-hotkeys)
* [API](#api)
* [FAQ and troubleshooting](#faq-and-troubleshooting)
* [Roadmap](#roadmap)
* [Licences](#licences)

## Download and verify

Kminer is published only on its GitHub release page, **https://github.com/kminer589/kminer/releases**. Other sites, forks and re-uploads are not
official; closed-source miners are often re-uploaded with a different dev wallet.

Every release lists a `SHA256SUMS` file. Check the file you downloaded before you unpack it:

```
Windows (PowerShell):  Get-FileHash .\kminer-0.1.2-win64.zip -Algorithm SHA256
Windows (cmd):         certutil -hashfile kminer-0.1.2-win64.zip SHA256
Linux:                 sha256sum -c SHA256SUMS --ignore-missing
```

The hash must match the line for that file in `SHA256SUMS` on the release page. If it does not, delete the file.

**Signature:** `kminer.exe` is signed with Kminer's self-signed code-signing certificate (`CN=Kminer`), timestamped
by DigiCert. The certificate and how to check the signature are in the repository's `Certificates/` folder. The
signature proves the file is the unchanged original; it does **not** remove SmartScreen or antivirus warnings, and
you do not need to install the certificate to mine. The Linux binary is not signed: verify it by its SHA256.

**Windows SmartScreen / antivirus:** because the certificate is self-signed, Windows may still show "Windows
protected your PC" the first time. After checking the SHA256, click "More info", then "Run anyway". Many antivirus
programs flag every crypto miner; you may need to add an exclusion for the Kminer folder.

## Supported GPUs

| GPU family | Architecture | Status |
| --- | --- | --- |
| GeForce RTX 5070 | Blackwell, compute capability 12.0 | Supported (tested, tuned) |
| Other GeForce RTX 50 series (RTX 5050 / 5060 / 5060 Ti / 5070 Ti / 5080 / 5090, desktop and laptop), RTX PRO Blackwell | Blackwell, compute capability 12.0 | Supported: same kernels as the RTX 5070, expected to work |
| GeForce RTX 40 series, L4, L40, RTX 6000 Ada | Ada, compute capability 8.9 | Experimental (untested) |
| GeForce RTX 30 series, A10, A40, RTX A-series | Ampere, compute capability 8.6 | Experimental (untested) |
| A100, A30 | Ampere, compute capability 8.0 | Experimental (untested) |
| H100, H200, GH200 | Hopper, compute capability 9.0 | Experimental (untested; not tuned for Hopper) |
| B200, B300, GB200 | Blackwell data centre, compute capability 10.x | Experimental (untested; not tuned) |
| RTX 20 / GTX 16 / GTX 10 series, V100, T4, AMD, Intel | compute capability below 8.0, or not NVIDIA | Not supported |

Measured so far: **RTX 5070, about 128 TH/s at about 117 W board power** (pearlhash). Every other
GPU in the table is **not yet measured**; reports are welcome.

Kminer reads the real SM count and memory size of each card and sizes its work from them, so cards larger or
smaller than the RTX 5070 need no settings. "Experimental (untested)" means Kminer ships kernels for that GPU family,
built from the same source as the RTX 50 kernel, but they have not run on such a card yet: please report whether they
work. On those GPUs Kminer mines with kernel 128 only, and on small cards it splits each round into short launches by
itself. GPUs older than RTX 30 lack the INT8 tensor-core instruction PearlHash needs and are refused at start with
`unsupported GPU`. Run `kminer --list-devices` to see how Kminer rates each GPU in your system (`supported`,
`experimental (untested)` or `unsupported`).

Requirements:

* NVIDIA driver (Game Ready or Studio): tested on driver 621.47; requires a CUDA 13 capable driver (R580+)
* Windows 10/11 x86_64, or Linux x86_64 (also WSL2 with the Windows NVIDIA driver)
* About 2 GiB of free GPU memory

## Dev fee

Kminer has a **0.5 % dev fee**. It is part of every release build and cannot be turned off.

How it works:

* 0.5 % of your **mining time** is spent on jobs for the developer's wallet. Time is measured on the GPU, so
  paused time (hotkey, temperature limit, priority programs) does not count.
* The fee is taken in short windows spread over mining time. Over a day this averages exactly 0.5 %.
* The fee time already owed carries over when you restart Kminer, so short sessions pay the same 0.5 % as long
  ones. It is kept in a small file per GPU, `fee-gpu0.json`, in `%LOCALAPPDATA%\Kminer` (Linux:
  `~/.local/state/kminer`). It holds only fee timing (no wallet, no hashrate) and is ignored after 7 days.
* The fee uses a second, separate connection to **the same pool you mine on**, with the worker name
  `kminer-fee`. It logs in a few seconds before each window, so the GPU switches over between two rounds without
  reconnecting and without idling. Your own shares that are still being finished when a window starts are sent
  to your connection, never to the fee connection.
* If the fee connection fails (for example the pool refuses the login), the window is skipped and logged, and you
  keep mining for yourself. A missed window is caught up later, by at most one extra window.
* The console shows the fee once, in the startup header (`FEE: 0.5%`). After that it shows only your own
  pool session: fee windows and fee shares are not printed, and they are never added to your accepted / rejected /
  stale counts.
* Every fee window and fee share is recorded in the event log (`logs\*.jsonl`: events `fee_start`, `fee_end`,
  `fee_share`, ...) and, with `--log-file`, in the text log (lines tagged `[FEE]`), so you can check the fee at any
  time. The API reports it too (fields `fee_*`).
* Your wallet and the developer wallet are only ever shown masked (`abcdef...wxyz`) in the console and logs.

## Quick start

1. Install a current NVIDIA driver.
2. Unpack the release zip into a folder (for example `C:\Kminer`).
3. Open `start-mining-pearl.bat` in Notepad. It holds one `kminer.exe` command line: replace `YOUR_WALLET` with
   your Pearl wallet address (or your pool account), `rig1` with any name for this computer, and change the pools
   to ones near you if you like. Save.
4. Double-click `start-mining-pearl.bat`. Kminer opens in its own console window; close the window or press `q`
   to stop.

On Linux: unpack `kminer-0.1.2-linux-x64.tar.gz`, edit the same command line in `start-mining-pearl.sh`, then
run `./start-mining-pearl.sh`. Or directly:

```bash
export KMINER_WALLET=YOUR_WALLET            # keeps the wallet off the command line
./kminer --algorithm pearlhash --pool stratum+ssl://POOL_HOST:PORT --worker rig1
```

Before the first real run you can check the GPU and the kernels offline (about a minute, no pool needed):

```
kminer --list-devices
kminer --self-test
```

Pool addresses look like `stratum+ssl://HOST:PORT` (TLS, recommended) or `stratum+tcp://HOST:PORT` (plain).
Take them from your pool's "Connect" or "Getting started" page, for example
`stratum+ssl://sg.pearl.herominers.com:1200` or `stratum+ssl://prl-eu.kryptex.network:8048`.

### Updating

Kminer does not update itself and never checks for updates. To get a newer version, download it from the
[release page](https://github.com/kminer589/kminer/releases), unpack it into a new folder and copy your
command line from the old `start-mining-pearl.bat` into the new one. A new Kminer never stops or changes a
Kminer that is already running: close the old miner window yourself before you start the new version.

## Files in the release

| File | What it is |
| --- | --- |
| `kminer.exe` (Windows) / `kminer` (Linux) | The miner; the only file needed to mine |
| `start-mining-pearl.bat` (Windows) / `start-mining-pearl.sh` (Linux) | Start file with one `kminer` command line: put your wallet in place of `YOUR_WALLET`, then run it |
| `help.bat` | Shows `kminer --help` (Windows) |
| `list-gpu-devices.bat` | Shows your GPUs and whether Kminer supports them (Windows) |
| `README.md` | This file |
| `EULA.md` | The Kminer binary licence (free to use and to redistribute unmodified) |
| `LICENSE`, `NOTICE.md`, `THIRD_PARTY_NOTICES.md` | Upstream licence and notices |
| `LICENSES-THIRD-PARTY.txt` | Complete licence text of every open-source component in the binaries |
| `CHANGELOG.md`, `SECURITY.md` | Release history; download verification and how to report a problem |
| `Certificates/` (Windows) | Public code-signing certificate and how to check the signature |

At start the kernel library is unpacked to `%TEMP%\kminer` (Linux: kept in memory only). Tuning results are stored
in `%LOCALAPPDATA%\kminer` (Linux: `~/.cache/kminer`). The event log goes to `logs\` next to where you start
Kminer.

## Options

`kminer --help` lists every option, grouped as below. Options take a value with a space (`--pool HOST:PORT`) or
`=` (`--pool=HOST:PORT`).

### Pool

| Option | Description |
| --- | --- |
| `--algorithm pearlhash` | Algorithm. Only `pearlhash`; anything else is refused. Optional. |
| `--pool URL` | Pool address: `HOST:PORT`, `stratum+tcp://HOST:PORT` or `stratum+ssl://HOST:PORT`. Give several (comma separated or by repeating `--pool`) for failover; the first is the main pool. |
| `--wallet WALLET[.WORKER]` | Your Pearl wallet address or pool account. `WALLET.WORKER` also sets the worker name. Instead of this option you can set the environment variable `KMINER_WALLET`, which keeps the wallet out of the command line and process list. |
| `--worker NAME` | Worker (rig) name shown on the pool. Default: the `.WORKER` part of the wallet, else `worker`. |
| `--password X` | Pool password. Most Pearl pools ignore it. Default `x`. |
| `--tls true[,false...]` | TLS on or off per pool, in `--pool` order; the last value repeats for further pools. Overrides the `stratum+ssl://` / `stratum+tcp://` scheme. |
| `--retry-time SECONDS` | Wait between reconnect attempts. Default 5. |
| `--main-pool-reconnect SECONDS` | While on a failover pool, go back to the main pool after this many seconds (0 = stay). Default 600. |
| `--pool-timeout SECONDS` | Reconnect when the pool has sent nothing for this long. Default 300. |

Examples:

```
kminer --pool stratum+ssl://sg.pearl.herominers.com:1200 --wallet YOUR_WALLET.rig1
kminer --pool POOL_A_HOST:PORT,POOL_B_HOST:PORT --tls true --wallet YOUR_WALLET --worker rig1
kminer --pool stratum+ssl://POOL_A:PORT --pool stratum+ssl://POOL_B:PORT --main-pool-reconnect 300 --wallet YOUR_WALLET
```

### Devices

| Option | Description |
| --- | --- |
| `--list-devices` | Lists all NVIDIA GPUs with index, name, compute capability, SMs, memory, PCI bus, kernel image and `supported` / `experimental (untested)` / `unsupported` (with the reason), then exits. With `--json` as JSON. |
| `--gpu-id ID` | GPU to mine on (index from `--list-devices`). Default 0. Kminer mines on one GPU per process: for several GPUs start one Kminer per GPU, each with its own `--gpu-id` and worker name. |
| `--disable-cpu` | Accepted for SRBMiner-style scripts; Kminer has no CPU mining, so it does nothing. |
| `--disable-gpu` | Refused: Kminer mines on GPUs only. |

### Overclocking (off unless you ask for it)

By default Kminer **never changes** clocks or the power limit; use your usual tool (for example MSI Afterburner)
or the options below. The options set values through NVML (the NVIDIA management library that comes with the
driver), need administrator rights (Windows: "Run as administrator") or root (Linux), and are **restored when
Kminer exits** (normal end, `q`, Ctrl+C, closing the console window). A hard kill (Task Manager "End task", power
loss) leaves them until the next reboot.

| Option | Description |
| --- | --- |
| `--gpu-core-offset MHZ` | Core (graphics) clock offset, for example `--gpu-core-offset 150` or `-200`. |
| `--gpu-mem-offset MHZ` | Memory clock offset as NVML counts it. Some OC tools show memory offsets doubled: +1000 here can be +2000 there. |
| `--gpu-power-limit WATTS` | Board power limit, within the range the card allows. |
| `--gpu-oc-dry-run` | With the options above: shows current value, target and allowed range of each, changes nothing, and exits. |
| `--gpu-disable-oc` | Guarantees that Kminer leaves clocks and power alone (the default); refuses the OC options. For scripts that must be sure. |

Examples:

```
kminer --gpu-core-offset 150 --gpu-mem-offset 1000 --gpu-power-limit 200 --gpu-oc-dry-run
kminer --pool stratum+ssl://POOL:PORT --wallet YOUR_WALLET --gpu-power-limit 180
kminer --pool stratum+ssl://POOL:PORT --wallet YOUR_WALLET --gpu-disable-oc
```

### Limits

| Option | Description |
| --- | --- |
| `--temperature-limit CELSIUS` | Pause mining when the GPU reaches this temperature and resume 5 °C below it. Off by default. |
| `--max-temp CELSIUS` | Stop Kminer at this temperature. Default 85. |
| `--power-cap WATTS` | Software power cap: keeps the 30 second average board power at or below this by idling the GPU briefly between rounds. Reads power only; never changes clocks or the power limit. |
| `--power-limit WATTS` | Safety check: stop unless the card's power limit is exactly this value. |
| `--seconds SECONDS` | Stop after this run time (0 = no limit). |
| `--stop-after-shares N` | Stop after N accepted shares. |

### Console, logs and API

| Option | Description |
| --- | --- |
| `--status-interval SECONDS` | Seconds between stats tables. Default 120, minimum 5. |
| `--no-color` | No colours. Colours are also off when the output goes to a file or pipe, or when `NO_COLOR` is set. |
| `--verbose` | Also show every new pool job and routine GPU and pool details on the console (hidden by default; always in the event log). |
| `--json` | Print every event as one JSON line instead of the console display. |
| `--log-file PATH` | Also write the console output, without colours, to this text file (appended), plus the dev fee windows and fee shares (`[FEE]` lines) that the console does not show. |
| `--log PATH` | Event log in JSON lines (one row per event). Default `logs/kminer-<date>-<time>.jsonl`. |
| `--api-enable` | Serve read-only JSON statistics on `http://127.0.0.1:21560/`. |
| `--api-port PORT` | API port; implies `--api-enable`. |

### Kernel and tuning

| Option | Description |
| --- | --- |
| `--self-test` | Offline check: mines a fixed job, verifies proofs with the official verifier and compares kernel variants, then exits. |
| `--variant 128\|780\|448` | Kernel family. Default 128 (the compact tominer kernel, the fastest of Kminer's kernels on the RTX 5070); 780 and 448 are the original kernels and run on RTX 50 only. |
| `--tune` | Kernel 780 only: time its variants on this GPU (about 40 s), mine with the fastest and remember it (without `--variant` it selects kernel 780). |
| `--no-tune` | Ignore a remembered tuning result. |
| `--kernel-variant NAME` | Use this kernel 780 variant without tuning. |
| `--tune-only` | Run (or show) the tuning and exit. |
| `--k N` | Expert: matrix dimension K of the kernel. |

### Sharing the GPU

| Option | Description |
| --- | --- |
| `--background` | Pause mining whenever another process computes on the GPU (games, AI tools), resume when it stops. |
| `--priority PATH` | Pause only for this program (repeatable). Linux only. |
| `--priority-resume-delay SECONDS` | Quiet time before mining resumes. Default 10. |

### Other

| Option | Description |
| --- | --- |
| `--help` | All options, grouped. |
| `--version` | Version. |

## Batch file examples (Windows)

`start-mining-pearl.bat`, as shipped (two HeroMiners pools, Singapore first and Japan as failover):

```bat
@echo off
cd /d "%~dp0"
cls
kminer.exe --algorithm pearlhash --pool stratum+ssl://sg.pearl.herominers.com:1200,stratum+ssl://jp.pearl.herominers.com:1200 --wallet YOUR_WALLET.rig1

pause
```

Add any option from the tables above to that line, for example `--temperature-limit 75` or `--api-enable`.

Restart automatically if Kminer stops with an error:

```bat
@echo off
cd /d "%~dp0"
:loop
kminer.exe --algorithm pearlhash --pool stratum+ssl://POOL:PORT --wallet YOUR_WALLET.rig1
if %ERRORLEVEL% EQU 0 goto end
echo Kminer stopped with an error, restarting in 10 seconds...
timeout /t 10
goto loop
:end
pause
```

Wallet from an environment variable, failover pool, temperature limit and a text log:

```bat
@echo off
cd /d "%~dp0"
set KMINER_WALLET=YOUR_WALLET
kminer.exe --algorithm pearlhash --pool stratum+ssl://POOL_A:PORT,stratum+ssl://POOL_B:PORT --worker rig1 --temperature-limit 75 --log-file kminer.txt
pause
```

Second GPU in its own window:

```bat
start "Kminer GPU1" kminer.exe --pool stratum+ssl://POOL:PORT --wallet YOUR_WALLET --worker rig1-gpu1 --gpu-id 1
```

`help.bat` and `list-gpu-devices.bat` run `kminer.exe --help` and `kminer.exe --list-devices`.

## Console and hotkeys

The console is plain text (ASCII, at most 80 columns), in Kminer's colours when the terminal supports them
(gold title and rules, cyan tags, green accepted, red rejected and errors, yellow warnings):

```
 KMINER 0.1.2  |  PearlHash  |  FEE: 0.5%
 ==========================================================================
 GPU0   NVIDIA RTX 5070   12 GB   sm_120   driver 621.47
 Pool   sg.pearl.herominers.com:1200 (TLS)            Worker  kminer
 Keys   s stats   h help   p pause   q quit
 ==========================================================================
 [16:00:02] pool    connected, difficulty 9.0 P  (279 ms)
 [16:00:05] gpu0    mining started (lane t128)
 [16:00:53] share   accepted   gpu0   #1     31 ms
 [16:02:23] share   accepted   gpu0   #2     29 ms

 [16:03:02] -------------------- stats   up 00:03:00 --------------------
          GPU      TH/s     W   Efficiency   Temp   Accept  Reject  Stale
          gpu0    128.4   121    1.06 TH/J    60C        2       0      0
 [16:03:02] -------------------------------------------------------------
 [16:03:50] share   rejected   gpu0   #3    Stale share

 [16:05:00] ------------------ finished   up 00:04:58 -------------------
          GPU      TH/s     W   Efficiency   Temp   Accept  Reject  Stale
          gpu0    128.2   121    1.06 TH/J      -        2       1      0
 [16:05:00] -------------------------------------------------------------
```

* The header is printed once at start: GPU, pool (and failover pools), worker, then the API address (with
  `--api-enable`), limits and OC settings when you set them, and the keys (in an interactive console). Your
  wallet is never shown.
* Event lines: time, tag (`pool`, `gpu0`, `share`, `warn`, `error`, `oc`, `key`) and message. Shares show
  accepted, rejected with the pool's reason, or stale. Warnings (temperature pause, lost pool connection) and
  errors are always shown. New pool jobs and routine GPU details are hidden; `--verbose` shows them.
* A stats table every `--status-interval` seconds (default 120): hashrate (1-minute average), board power,
  efficiency (TH/J), temperature and your accepted, rejected and stale shares, plus pause information while
  paused. When Kminer stops, the same table titled `finished`
  shows the averages of the whole run.
* Colours are off when the output is not a terminal, with `--no-color`, or with `NO_COLOR` set. The
  `--log-file` text never has colours.

The console shows your own pool session only; the dev fee detail is in the logs (see [Dev fee](#dev-fee)).

Keys (when Kminer runs in an interactive console):

| Key | Action |
| --- | --- |
| `s` | Stats table now |
| `h` | Show the keys |
| `p` | Pause mining (the pool connection stays open) |
| `r` | Resume |
| `q` | Quit cleanly (finishes the rounds in flight, sends their shares) |

Ctrl+C also quits cleanly; a second Ctrl+C exits at once.

## API

With `--api-enable` (or `--api-port PORT`) Kminer serves a read-only JSON document on
`http://127.0.0.1:PORT/` (default port 21560). It listens on the loopback interface only, so it is not reachable
from other computers, and it accepts only `GET` and `HEAD`. To show it on another machine, put your own reverse
proxy in front of it.

Main fields (updated with every stats table):

| Field | Meaning |
| --- | --- |
| `miner`, `version`, `algorithm`, `dev_fee_percent` | Identity |
| `TMAC_wall_s`, `TMAC_s_1m`, `TMAC_s_15m` | Hashrate in TH/s (now, 1 and 15 minute averages; 1 TH/s = 10^12 multiply-accumulates per second, the key names keep the `TMAC` prefix) |
| `accepted`, `rejected`, `stale` | Your shares |
| `fee_accepted`, `fee_rejected`, `fee_stale` | Dev fee shares |
| `fee_active`, `fee_seconds`, `mining_seconds`, `fee_percent_actual` | Fee window now, fee time, total mining time, fee share of it in % |
| `power_w_30s`, `TMAC_per_J`, `temp_c` | Board power (30 s average), efficiency in TH/J, temperature |
| `pool_latency_ms`, `fee_latency_ms` | Average share response time of your pool connection and of the fee connection |
| `paused`, `thermal_pause_c` | Paused (hotkey or temperature); temperature that caused a pause |
| `seconds`, `rounds` | Uptime, mining rounds |

Example:

```
curl http://127.0.0.1:21560/
```

## FAQ and troubleshooting

**`unsupported GPU: ...`** — Kminer needs an NVIDIA GPU of compute capability 8.0 or newer (RTX 30 or later), at
least 2 GiB of memory and 99 KiB of shared memory per block; the message names the missing one. Check with
`kminer --list-devices`. **`kernel 780 runs on RTX 50 ... only`** — on other GPUs drop `--variant 780` / `448`.

**Where can I see the dev fee working?** — Not on the console, which shows only your own shares. Each fee window
and fee share is in the event log (`logs\*.jsonl`), in the `--log-file` text (`[FEE]` lines, with the running fee
percentage after every window) and in the API (`fee_*`). The schedule averages exactly 0.5 % of mining time.

**`[FEE] window skipped` in the log** — The fee connection could not log in to your pool in time (network, or the pool
refused it). You keep mining for yourself; the window is retried later.

**The pool shows a second worker `kminer-fee`.** — That is the dev fee connection; its shares are credited to the
developer's wallet, not yours.

**NVML refused to set ... / OC options fail** — Setting clocks or the power limit needs administrator rights
(right-click the bat file, "Run as administrator") or root. Without OC options Kminer needs no special rights.

**Do the OC options fight with MSI Afterburner?** — They change the same driver settings. Use one tool: either
your OC tool, or Kminer's options (and keep the tool from applying a profile while Kminer runs).

**The screen lags while mining.** — Use `--background` to pause whenever another program needs the GPU, or
`--power-cap` to lower the load.

**`Pool connection lost ... retrying`** — Check the address and port (TLS ports differ from plain ones), your
firewall, and try `--tls true` or `--tls false` to match the port. Add a second pool for failover.

**Shares are rejected** — Make sure the system clock is correct and the driver is current. Run `kminer --self-test`:
it verifies the kernels offline.

**Where are the logs?** — The event log is in `logs\` next to where you started Kminer; `--log-file` adds a plain
text copy of the console, plus the dev fee detail. Neither contains your full wallet.

**Antivirus or SmartScreen warning** — Many antivirus programs flag every crypto miner, and `kminer.exe` is signed
only with Kminer's self-signed certificate, which Windows does not know. Download Kminer only from https://github.com/kminer589/kminer/releases, check its SHA256 (see [Download and verify](#download-and-verify)),
then add an exclusion for the Kminer folder if needed.

**Does Kminer send any data elsewhere?** — No. It connects only to your pools (your connection and the fee
connection to the same pool). The API is off by default and listens on 127.0.0.1 only.

## Roadmap

* FP8: support for Pearl's upcoming FP8 upgrade is planned.
* More algorithms are planned.
* Measurements and tuning for more GPUs, based on user reports.

## Licences

The Kminer binaries are licensed under [`EULA.md`](EULA.md): free to use and to redistribute unmodified, no
reverse engineering, and the dev fee must not be removed or bypassed. The upstream notices are in `LICENSE`,
`NOTICE.md` and `THIRD_PARTY_NOTICES.md`.

Kminer is closed-source software built on open-source components, whose licences require these notices:

* **blackwell_pearl_miner** 0.3.0 by the blackwell_pearl_miner contributors — ISC License (`LICENSE`, kept
  unchanged). Kminer is a fork of it.
* **tominer** compact128 kernel — MIT License (see `THIRD_PARTY_NOTICES.md`).
* **Pearl** (`zk-pow` verifier and kernel headers) — ISC License; **CUTLASS** — BSD-3-Clause; Rust crates under
  MIT, Apache-2.0, BSD, ISC, Zlib and similar permissive licences (see `THIRD_PARTY_NOTICES.md`).
* The NVIDIA CUDA runtime is linked into the kernel library as a redistributable component under the CUDA
  Toolkit End User License Agreement. The NVIDIA driver (CUDA driver and NVML) is not included; Kminer uses the
  one installed on your system.

The full licence texts are in `LICENSE`, `NOTICE.md`, `THIRD_PARTY_NOTICES.md` and `LICENSES-THIRD-PARTY.txt`
(the complete text for every Rust crate and upstream project).
