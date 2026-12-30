# Changelog

## v0.1.1 (2026-12-30)

First public release.

* PearlHash (`pearlhash`) miner for NVIDIA GPUs, built and tuned for RTX 50 series (Blackwell, compute
  capability 12.0). Measured on RTX 5070: about 128 TH/s at about 117 W board power.
* Generic kernel path for other NVIDIA GPUs of compute capability 8.0 or newer (RTX 30, RTX 40, A100, H100,
  B200 and similar): included, not yet measured on such cards (experimental).
* Native Windows `kminer.exe` with the Kminer icon and version information (signed with Kminer's self-signed certificate, timestamped by DigiCert; see
  `Certificates/`) and a Linux x86_64 binary (unsigned; verify by SHA256).
* 0.5 % dev fee, a launch promotional rate until further notice. Gapless fee switching on a separate, already
  connected session to the same pool (worker `kminer-fee`).
* The fee time already owed carries over restarts (small per-GPU timing file, ignored after 7 days), so short
  sessions pay the same 0.5 %.
* Clean console (plain ASCII, at most 80 columns): a startup header with the fee rate (`FEE: 0.5%`), tagged event
  lines (`POOL`, `SHARE`, `GPU`, `WARN`, `ERROR`, `OC`, `KEY`; new pool jobs with `--verbose`) and a status block
  per interval. At runtime the console shows only your own pool session and your own share counts. Every fee window and fee share is recorded in the
  event log (`logs\*.jsonl`) and in the `--log-file` text (`[FEE]` lines), and reported by the API (`fee_*` fields).
* Hashrate and efficiency shown in TH/s and TH/J (API and log keys use the `TMAC_*` names).
* Every share is checked with the official Pearl verifier before it is sent.
* SRBMiner-style options and console: failover pools, TLS, `--gpu-id`, `--list-devices`, `--disable-cpu`,
  status line, hotkeys (h, s, p, r, q), `--log-file`, `--json`, read-only JSON API on 127.0.0.1.
* Optional NVML overclocking (`--gpu-core-offset`, `--gpu-mem-offset`, `--gpu-power-limit`) with
  `--gpu-oc-dry-run`, `--gpu-disable-oc`, and restore of the original values on exit.
* Limits: `--temperature-limit` (pause/resume), `--max-temp`, `--power-cap`, `--seconds`, `--stop-after-shares`.
* `--self-test`: offline kernel and proof check.
* Example start scripts with a `YOUR_WALLET` placeholder that refuse to start until it is replaced.
* Licensed under `EULA.md` (proprietary freeware: free to use and to redistribute unmodified). Complete
  third-party licence texts in `LICENSES-THIRD-PARTY.txt`.
