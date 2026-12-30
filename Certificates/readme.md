# Kminer code-signing certificate

`kminer.exe` is signed with Kminer's own **self-signed** code-signing certificate, `kminer.cer` in this folder.
The signature is timestamped by DigiCert, so it stays valid after the certificate expires.

| | |
| --- | --- |
| Subject / issuer | `CN=Kminer` (self-signed) |
| Use | Code signing only |
| Valid | 2026-12-30 to 2031-12-30 |
| SHA-256 fingerprint | `65A7C65D1E45F0E6FDDA997484AAFB560A24408D983675C5108E7C42B4540B3D` |
| SHA-1 thumbprint (shown by Windows) | `AFB428DF9C11A83B10AFCE294A8A981F73D2F624` |

**What it does and does not do.** The signature proves that `kminer.exe` is the unchanged original file built by
Kminer. A self-signed certificate does **not** remove Windows SmartScreen or antivirus warnings, because Windows
does not know it. You do not need to install it to mine; checking the SHA256 of the download (see `SECURITY.md`)
is enough.

## Check the certificate file

```
certutil -hashfile kminer.cer SHA256
```

The result must equal the SHA-256 fingerprint above.

## Check the signature of kminer.exe

Without installing anything (PowerShell, in the Kminer folder):

```
Get-AuthenticodeSignature .\kminer.exe | Format-List Status, SignerCertificate, TimeStamperCertificate
```

The signer must be `CN=Kminer` with thumbprint `AFB428DF9C11A83B10AFCE294A8A981F73D2F624`, and the timestamp from
DigiCert. Until you install the certificate, the status reads `UnknownError` ("...root certificate which is not
trusted"); that is expected for a self-signed certificate. Any other signer, a different thumbprint, or
`HashMismatch` means the file was changed: delete it.

Optional: trust the certificate for your Windows user, so Windows shows the signature as valid:

```
certutil -user -addstore Root kminer.cer
```

Then right-click `kminer.exe` > Properties > Digital Signatures > Details shows "This digital signature is OK", and
`Get-AuthenticodeSignature .\kminer.exe` shows `Valid`. To remove it again:

```
certutil -user -delstore Root 3a88c5972ab00056921d6588ac46b84e3535fc90
```

Only add certificates you have checked against the fingerprint above.
