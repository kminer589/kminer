# Security

## Official download location

Kminer is published only at **https://github.com/kminer589/kminer/releases**. Binaries from any other site, fork
or re-upload are not official and may mine to someone else's wallet.

## Verify your download

Every release has a `SHA256SUMS` file. Compare the hash of the file you downloaded with its line in that file:

```
Windows (PowerShell):  Get-FileHash .\kminer-0.1.0-win64.zip -Algorithm SHA256
Windows (cmd):         certutil -hashfile kminer-0.1.0-win64.zip SHA256
Linux:                 sha256sum -c SHA256SUMS --ignore-missing
```

If the hash does not match, delete the file and download it again from the official release page.

## Code signature (Windows)

`kminer.exe` is signed with Kminer's self-signed code-signing certificate (`CN=Kminer`, SHA-256 fingerprint
`65A7C65D1E45F0E6FDDA997484AAFB560A24408D983675C5108E7C42B4540B3D`), timestamped by DigiCert. The certificate and
step-by-step checks are in [`Certificates/`](Certificates/readme.md). Quick check in PowerShell:

```
Get-AuthenticodeSignature .\kminer.exe | Format-List Status, SignerCertificate, TimeStamperCertificate
```

The signer must be `CN=Kminer` with thumbprint `AFB428DF9C11A83B10AFCE294A8A981F73D2F624`. A self-signed
signature proves the file is unchanged; it does **not** stop SmartScreen or antivirus warnings, and you do not
need to install the certificate to mine. Windows SmartScreen may warn the first time you run it ("Windows
protected your PC"): check the SHA256 first, then choose "More info" and "Run anyway".

The Linux binary is not signed; verify it by its SHA256.

## What Kminer does on your system

* It connects only to the pools you configure: your own connection, and the dev fee connection to the same pool.
  There is no telemetry.
* The API (`--api-enable`) is off by default, read-only, and listens on 127.0.0.1 only.
* Clocks and power limits are changed only when you pass the OC options, and are restored on exit.

## Reporting a problem

Please open an issue on the GitHub repository. For a security problem, do not post details publicly: open an issue
asking for a private contact and we will reply there. Never post your full wallet, pool password or logs that
contain them.
