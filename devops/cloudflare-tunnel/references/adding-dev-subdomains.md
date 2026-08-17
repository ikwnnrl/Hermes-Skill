# Adding dev subdomains to existing tunnel

When a tunnel is already running with production domains, add dev subdomains (e.g. `dev-api`, `dev-docs`) using the same tunnel ID.

## 1. Route DNS (idempotent)

```bash
cloudflared tunnel route dns <TUNNEL_ID> dev-api.example.com
cloudflared tunnel route dns <TUNNEL_ID> dev-docs.example.com
```

If already routed: `already configured to route to your tunnel` — safe to ignore.

## 2. Add ingress rules

Edit `/root/.cloudflared/config.yml` — add new hostname entries **before** the catch-all `http_status:404`:

```yaml
ingress:
  - hostname: api.example.com
    service: http://127.0.0.1:8080
  - hostname: docs.example.com
    service: http://127.0.0.1:8081
  - hostname: dev-api.example.com
    service: http://127.0.0.1:8082
  - hostname: dev-docs.example.com
    service: http://127.0.0.1:8084
  - service: http_status:404
```

## 3. Validate + restart

```bash
cloudflared tunnel ingress validate    # → OK
pm2 restart cloudflared-tunnel
```

## 4. DNS propagation check

`cloudflared tunnel route dns` returns "already configured" but DNS may not resolve locally yet. Verify via DoH (DNS-over-HTTPS) which bypasses local resolver cache:

```bash
curl -sS -H 'accept: application/dns-json' \
  'https://cloudflare-dns.com/dns-query?name=dev-api.example.com&type=CNAME'
```

- `"Status": 0` → DNS exists (may need local resolver flush)
- `"Status": 3` → NXDOMAIN, record not created

## 5. Test with --resolve (bypass local DNS)

```bash
curl -sS --resolve dev-api.example.com:443:104.16.0.1 \
  -o /dev/null -w '%{http_code}\n' \
  https://dev-api.example.com/
```

## 6. Client-side DNS flush

Windows: `ipconfig /flushdns`
Or temporarily switch DNS to `1.1.1.1` / `1.0.0.1`.

## Security note

Dev admin dashboards exposed publicly should be protected with Cloudflare Access, not just `DEV_SAFE_MODE`. `DEV_SAFE_MODE` blocks mutations but does not replace access control.
