---
name: cloudflare-tunnel
description: Setup Cloudflare Tunnel (cloudflared) to expose local services on STB, Raspberry Pi, or any device behind NAT.
---

# Cloudflare Tunnel Setup

## When to use

Setting up a Cloudflare Tunnel (cloudflared) to expose local services on STB, Raspberry Pi, or any device behind NAT.

## Steps

1. **Create the tunnel** (skip if already exists)
   ```bash
   cloudflared tunnel create <tunnel-name>
   ```

2. **Configure `config.yml`** in `/root/.cloudflared/`
   
   Example structure:
   ```yaml
   tunnel: <tunnel-id>
   credentials-file: /root/.cloudflared/<tunnel-id>.json
   ingress:
     - hostname: api.example.com
       service: http://localhost:8080
     - hostname: docs.example.com
       service: http://localhost:8081
     - service: http_status:404
   ```

3. **Register DNS route** for each hostname
   ```bash
   cloudflared tunnel route dns <tunnel-id> docs.example.com
   ```

4. **Start via PM2** (for persistent background)
   ```bash
   pm2 start cloudflared --name cloudflared-tunnel -- tunnel run
   pm2 save
   pm2 startup
   ```

5. **Verify** — check logs with `pm2 logs cloudflared-tunnel --lines 20`

## Add a hostname to an EXISTING tunnel (verified; prefer over creating a new one)

When you already have a working tunnel (e.g. running via PM2 and serving many
hostnames), the lowest-risk way to expose ONE more service is to **extend that same
tunnel**, not create a new one. Creating a new tunnel needs either an interactive
`cloudflared tunnel login` (browser OAuth) or an API token with `Tunnel:Edit`
account permission — a zone-scoped `dns_records` token does NOT have that.
Extending an existing tunnel reuses the already-authenticated credentials (`.json`
+ `cert.pem`) and needs only DNS permission.

1. **Back up the config**: `cp ~/.cloudflared/config.yml ~/.cloudflared/config.yml.bak-<hostname>`
2. **Insert an ingress line** before the catch-all `- service: http_status:404`
   (which must remain LAST). Use python/sed, never bare `echo >>` (creates dupes):
   ```python
   ins = "  - hostname: your.domain\n    service: http://127.0.0.1:18080\n"
   s = open('/root/.cloudflared/config.yml').read()
   s = s.replace("  - service: http_status:404", ins + "  - service: http_status:404")
   open('/root/.cloudflared/config.yml','w').write(s)
   ```
3. **Create the DNS record** via the Cloudflare API (works with a zone-scoped
   `dns_records:edit` token instead of `cloudflared tunnel route dns`):
   ```bash
   ZONE=<zone-id>; TUNNEL=<tunnel-uuid>
   curl -s -X POST "https://api.cloudflare.com/client/v4/zones/$ZONE/dns_records" \
     -H "Authorization: Bearer $TOKEN" -H 'Content-Type: application/json' \
     --data "{\"type\":\"CNAME\",\"name\":\"your\",\"content\":\"$TUNNEL.cfargotunnel.com\",\"proxied\":true}"
   ```
   `proxied:true` is required so the hostname routes through Cloudflare.
   Find `$ZONE` via `GET /client/v4/zones?name=<domain>`.
4. **Restart** the PM2 tunnel to pick up the new ingress:
   `pm2 restart cloudflared-tunnel && sleep 6 && pm2 list`
5. **Verify end-to-end**: `curl -s -o /dev/null -w '%{http_code}' https://your.domain/<secret>/`
   (expect 200) and confirm the service root returns 404/not-found so nothing is exposed at origin.

**Access caveat:** a DNS-only token CANNOT create Cloudflare Access. Access (Zero
Trust → Access → Apps and Policies) needs a token with `Zero Trust → Access → Apps
and Policies: Edit`. If you only have a DNS token and want login protection: ask for
an Access-scoped token, OR add server-side Basic Auth on the origin as an interim
layer. A secret URL path alone is defense-in-depth, not authentication.

## Pitfalls

- **DNS propagation delay**: After adding routes, wait 1–5 minutes before testing.
- **config.yml vs Cloudflare Dashboard**: Both must agree. Adding a route via `cloudflared tunnel route dns` registers it, but you may also need to add a Public Hostname entry in the Cloudflare dashboard (Tunnels → Public Hostnames → Add).
- **Order matters**: `http_status:404` must be LAST in the ingress list.
- **Duplicate entries**: Using `echo '...' >> config.yml` can create duplicates — always verify with `cat` afterward.
- **Port conflicts**: `EADDRINUSE` means another process is using the port — try a different port or kill the existing process.
- **DNS_PROBE_FINISHED_NXDOMAIN**: Usually means the domain isn't registered in Cloudflare DNS yet, or hasn't propagated. Check both `cloudflared tunnel route dns` output AND the Cloudflare Dashboard.

## Reference

See `references/setup.md` for detailed walkthrough and troubleshooting.
See `references/adding-dev-subdomains.md` for adding dev subdomains to existing tunnel (DNS routing, ingress, DoH propagation check, `--resolve` bypass test, security note on dev admin exposure).