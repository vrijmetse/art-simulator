# ART Live Ops Reference Service

This is an original, standard-library Python service for the live-operations features required by the ART Simulator parity plan. It uses SQLite for local development and automated tests. It is intentionally provider-neutral and contains no vendor credentials.

## Run locally

```bash
ART_SUPPORT_CONTACT=privacy@example.test python3 services/live_ops/server.py --host 127.0.0.1 --port 8787 \
  --db services/live_ops/data/art_live_ops.sqlite3
```

The service needs no third-party Python packages. `GET /v1/health` is a liveness check.

## API surface

| Method | Path | Purpose |
|---|---|---|
| GET | `/v1/health` | Liveness and database health |
| GET | `/v1/config` | Public remote configuration (ad limits, leaderboard cap) |
| POST | `/v1/auth/register` | Create account, return bearer token |
| POST | `/v1/auth/login` | Authenticate and return bearer token |
| POST | `/v1/auth/logout` | Revoke the current bearer token |
| GET | `/v1/me` | Current account |
| POST | `/v1/consent` | Set account analytics consent |
| GET | `/v1/cloud-save` | Fetch the user's cloud save and revision |
| POST/PUT | `/v1/cloud-save` | Upload a save with optimistic-concurrency `base_revision` |
| GET | `/v1/leaderboard` | Server-derived top-XP leaderboard |
| POST | `/v1/analytics/batch` | Consent-gated analytics events, max 60 per batch |
| POST | `/v1/purchase/verify` | Platform verification adapter; sandbox provider is enabled |
| GET | `/v1/entitlements` | Verified purchases and entitlements |
| GET | `/v1/me/export` | Account data export |
| GET | `/delete-account` | Public bilingual self-service account-deletion and data-export page |
| DELETE | `/v1/account` | Password-confirmed account and analytics deletion |

Cloud save writes use optimistic concurrency. A stale `base_revision` gets `409 conflict` with the server's current revision and payload, so the client can offer upload/download rather than silently overwrite progress. Leaderboard rows are derived on the server from accepted save payloads; they never include email addresses or credentials.

Passwords use PBKDF2-HMAC-SHA256 with per-user salts, and only SHA-256 hashes of bearer tokens are stored. Analytics has separate consent handling: an authenticated account must opt in through `/v1/consent`; anonymous batches need an installation id plus explicit request consent.

## Public account-deletion page

`GET /delete-account` serves a self-contained bilingual (English/Indonesian) page for people who need to delete their online account without opening the game. It uses the same live-ops service and same-origin API calls:

1. sign in with the account email and password;
2. optionally download the account's JSON export from `/v1/me/export`;
3. re-enter the password, tick the irreversible-deletion confirmation and call `POST /v1/account/delete` with the short-lived bearer token.

The page never stores the bearer token in localStorage, clears the login password after sign-in, disables the delete action until the confirmation is ticked, and requires a second password entry. It sets `Cache-Control: no-store`, `X-Content-Type-Options: nosniff`, `Referrer-Policy: no-referrer`, `X-Frame-Options: DENY` and a same-origin Content-Security-Policy. The HTML is served from `services/live_ops/public/delete-account.html`.

Set `ART_SUPPORT_CONTACT` (or `--support-contact`) to the published support/privacy contact before exposing the page. If it is unset, the page displays a clear "not configured" warning instead of a fake placeholder. Screenshots of the reference browser run are in `docs/release/images/public-delete-page.jpg`, `public-delete-step2.jpg` and `public-delete-success.jpg`.

The route is a **reference implementation**, not a deployed public URL. Production still needs HTTPS hosting, a real contact, store-listing/privacy-policy links and the operator's deletion SLA. The Godot Account & Cloud panel remains a separate in-app deletion path.


## Rate limits

The reference server enforces sliding-window limits in memory:

- `300` total requests/minute per client IP;
- `30` registration/login attempts/minute per client IP;
- `120` authenticated requests/minute per account.

Exceeding a limit returns `429 rate_limited` with a `Retry-After` header. Tune the limits at startup with `--requests-per-minute`, `--auth-per-minute` and `--account-per-minute`. The counters are per process and are not shared across replicas; multi-instance production deployment needs a shared limiter (for example Redis) or equivalent enforcement at the edge. When running behind a reverse proxy, configure its client-IP and rate-limit policy rather than trusting arbitrary forwarded headers.

## Production hardening required before release

This reference service is not production-ready by itself. Before shipping the live-service build:

1. Put the API behind TLS at a controlled origin and restrict `--allow-origin` to the shipping web origin.
2. Replace the in-memory rate limiter with shared/distributed enforcement for multi-instance deployment, and add abuse monitoring, backups, migrations and log retention.
3. Implement Google Play / App Store receipt verification behind `/v1/purchase/verify`; only the `sandbox` provider is active here, and `google`/`apple` currently return `501 verifier_not_configured` by design.
4. Add server-side integrity/anti-cheat checks for leaderboard and economy submissions.
5. Publish the `/delete-account` page at the production HTTPS origin with a real `ART_SUPPORT_CONTACT`, store-listing/privacy-policy links and a documented deletion SLA; keep the client-side consent flow authoritative.
6. Use deployment-managed secrets; never embed service keys or shared HMAC material in the client.

The Godot client (`godot/src/core/live_ops_client.gd`), Account & Cloud panel, persisted gameplay analytics queue, remote-config consumer and online leaderboard UI are integrated and exercised by `godot/tests/live_ops_client_smoke.gd` through the QA gate. Rewarded/interstitial ad mediation, real store billing and receipt verification, crash reporting, anti-cheat and production deployment remain separate work.
