# Episode 10: 3 Real-World Bugs & Fixes (Boomi SSL Automation)
1. **`PKIX path building failed`:** Always bundle the intermediate CA chain (`-certfile chain.pem`) when generating the `.p12` keystore.
2. **Old Cert Still Served After Upload:** Trigger a rolling Molecule restart (or Atom restart) after updating the Shared Web Server SSL certificate.
3. **Alias / Password Mismatch in JVM Keystore:** Verify alias and entry type (`PrivateKeyEntry`) with `keytool -list -v -keystore api.example.com.p12 -storetype PKCS12`.
