@echo off
cd /d "%~dp0"
cls
rem Kminer start file. Replace YOUR_WALLET with your Pearl wallet (rig1 = a name for this PC), choose
rem pools near you, save, then double-click this file. All options: README.md or help.bat.
rem Dev fee: 0.5 %% of mining time (worker kminer-fee on the same pool).

kminer.exe --algorithm pearlhash --pool stratum+ssl://sg.pearl.herominers.com:1200,stratum+ssl://jp.pearl.herominers.com:1200 --wallet YOUR_WALLET.rig1

pause
