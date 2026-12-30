#!/bin/sh
# Kminer - PearlHash miner for NVIDIA GPUs (Linux). Edit the three lines below (your wallet, a name for this PC,
# a pool near you), save, then run:  ./start-mining-pearl.sh
# Pools (TLS), examples: stratum+ssl://sg.pearl.herominers.com:1200 (HeroMiners Singapore; other regions on herominers.com),
#             stratum+ssl://prl-eu.kryptex.network:8048 (Kryptex: use your Kryptex account ID as wallet). See README.md.
# Dev fee: 0.5 % of mining time (worker kminer-fee on the same pool), see README.md.
WALLET=YOUR_WALLET
WORKER=rig1
POOL=stratum+ssl://sg.pearl.herominers.com:1200

cd "$(dirname "$0")" || exit 1
if [ "$WALLET" = "YOUR_WALLET" ]; then
  echo "Please edit start-mining-pearl.sh and replace YOUR_WALLET with your Pearl wallet address first."
  exit 1
fi
# The wallet goes through the environment, so it does not appear in the process list.
export KMINER_WALLET="$WALLET"
while true; do
  ./kminer --algorithm pearlhash --pool "$POOL" --worker "$WORKER" "$@" && break
  echo "Kminer stopped with an error, restarting in 10 seconds (Ctrl+C to stop)..."
  sleep 10 || break
done
