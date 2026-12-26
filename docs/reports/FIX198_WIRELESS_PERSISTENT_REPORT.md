# Fix198 wireless persistent connection
User: Wi-Fi off/disconnect pe wireless kaam band; once connected
Wi-Fi band ke baad bhi off nahi hona chahiye.
Probable bugs found in Fix197 DravionWireless:
1. runCommands/capture retry cleared cached port (PREF_PORT=0),
   forcing mDNS rediscovery; mDNS/multicast needs Wi-Fi, so with
   Wi-Fi off reconnect always failed even if adbd still listened
   on 127.0.0.1.
2. No keepalive: idle socket death only found on next write.
3. Socket SoTimeout 10000 left on connected socket.
Fix (original code, DravionWireless only):
- KeepAliveRunnable daemon thread (started on connect, only while
  paired): every 45s, ping shell echo when idle >40s; on loss
  reconnect immediately.
- connectLocked order: cached port -> mDNS -> cached port again;
  cached port saved on every success, never cleared except forget().
- TCP setKeepAlive(true); SoTimeout 0 when idle, 15000 during shell.
- Honest limit: if Android turns Wireless debugging/adbd off
  (restart, Wi-Fi change rules), no app can restart it. Guide
  notification (max 1/hour) opens Developer options; after turning
  it on MiraHz reconnects itself, no re-pairing.
- Named inner classes ClientKeyManager/DevSettingsClick/
  KeepAliveRunnable so anonymous numbering/all-options preserved.
Checker keepalive198_issues FAIL Fix197 (7) PASS Fix198.
Phone test pending: pair/connect, Wi-Fi OFF, wait 1-2 min, use
Wireless writer (rate change) + Test connection; Diagnostics
keepalive/reconnect lines. Also restart/Wi-Fi-change adbd-off
guide notification.
