# Episode 9: 3 Real-World Bugs & Fixes (Commercial PFX on Windows IIS)
1. **OpenSSL 3 PFX Rejected by Windows Server:** Add `-legacy` when exporting with OpenSSL 3 (`openssl pkcs12 -export -legacy ...`).
2. **Missing Private Key After `.crt` Import:** Repair association via `certutil -repairstore my "<Thumbprint>"`.
3. **Intermediate Cert in Wrong Store:** Import CA bundle into `Cert:\LocalMachine\CA` (Intermediate Certification Authorities), not `My`.
