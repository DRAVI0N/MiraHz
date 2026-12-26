# Fix197 client certificate (STLS connect)
Phone: pairing success (Fix196), connect failed
TLSV1_ALERT_CERTIFICATE_REQUIRED = client sent no certificate.
Root cause: sslContext used platform KeyManagerFactory default
KeyManager, which filters client aliases by the acceptable-issuer
list/auth types in adbd CertificateRequest; self-signed CN=MiraHz
issuer is not in that list, so no alias -> no cert -> alert.
Pairing TLS does not require client cert, hence pairing worked.
Fix (original code, DravionWireless only):
- Custom X509KeyManager: chooseClientAlias always returns "adb",
  getCertificateChain/getPrivateKey = paired key/cert; logs
  "Wireless TLS: presenting client certificate".
- Cert extensions: BasicConstraints CA:false, KeyUsage
  digitalSignature+keyEncipherment, EKU clientAuth. Cert
  regenerated from same key in sslContext (deterministic RSA
  PKCS#1 v1.5) so existing installs get extensions, paired
  public key unchanged. JVM test: KU/EKU/BC parse, verify ok.
- ALPN set failure now logged; handshake log protocol+ALPN.
Checker cert197_issues FAIL Fix196 (5) PASS Fix197.

## Engine options + developer settings button
Detection card relabelled with descriptions/battery; new Writing
engine card (programmatic, no resource change) + sheet: Modify
(recommended, best battery), Wireless, Shizuku, each with how it
works + permission state. No permission -> not selected, guide to
setup (Modify settings / Wireless dialog / Shizuku request).
Dispatch: chosen Wireless first in runNow+capture, chosen
Wireless/Shizuku skips direct Modify, failures fall back to other
ready writers with log. First-open text already: one detection +
one writing permission enough.
Wireless dialog Open developer settings button: arms notification
code entry, opens Developer options. Accessibility-off easy
pairing does same instead of Accessibility guide.
