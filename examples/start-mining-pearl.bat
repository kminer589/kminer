@echo off
rem Kminer - PearlHash miner for NVIDIA GPUs (RTX 50; RTX 30/40 experimental). Edit the three lines below
rem (your wallet, a name for this PC, a pool near you), save, then double-click this file.
rem Pools (TLS), examples: stratum+ssl://sg.pearl.herominers.com:1200 (HeroMiners Singapore; other regions on herominers.com),
rem             stratum+ssl://prl-eu.kryptex.network:8048 (Kryptex: use your Kryptex account ID as wallet). See README.md.
rem Dev fee: 0.5 %% of mining time (worker kminer-fee on the same pool), see README.md.
set WALLET=YOUR_WALLET
set WORKER=rig1
set POOL=stratum+ssl://sg.pearl.herominers.com:1200

cd /d "%~dp0"
if /i "%WALLET%"=="YOUR_WALLET" (
  echo Please open start-mining-pearl.bat in Notepad and replace YOUR_WALLET with your Pearl wallet address first.
  pause
  exit /b 1
)
:loop
kminer.exe --algorithm pearlhash --pool %POOL% --wallet %WALLET%.%WORKER%
if %ERRORLEVEL% EQU 0 goto end
echo Kminer stopped with an error, restarting in 10 seconds (close this window to stop)...
timeout /t 10
goto loop
:end
pause
