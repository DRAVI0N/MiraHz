# Fix196 SPAKE2 w scalar
Root cause: w reduced only first 32 bytes of SHA-512(password); BoringSSL/adbd sc_reduce reduces full 64 bytes mod L. Exporter, names with NUL (sizeof), HKDF salt/info, nonce counter 0, PeerInfo audited correct.
Fix: leToBig(passwordHash).mod(L) Java+smali. Simulation: full-w Alice/Bob agree, truncated-vs-full mismatch.
