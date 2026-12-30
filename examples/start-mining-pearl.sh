#!/bin/sh
# Kminer start file. Replace YOUR_WALLET with your Pearl wallet (rig1 = a name for this PC), choose pools near
# you, save, then run ./start-mining-pearl.sh   All options: README.md or ./kminer --help
# Dev fee: 0.5 % of mining time (worker kminer-fee on the same pool).
cd "$(dirname "$0")" || exit 1

./kminer --algorithm pearlhash --pool stratum+ssl://sg.pearl.herominers.com:1200,stratum+ssl://jp.pearl.herominers.com:1200 --wallet YOUR_WALLET.rig1 "$@"
