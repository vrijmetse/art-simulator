# Store data-safety worksheet — DRAFT

This worksheet maps the current Godot implementation to the questions commonly asked by Google Play Data Safety and the Apple App Privacy questionnaire. It is an internal drafting aid, not a submitted declaration. The operator must verify every answer against the final production build and hosting configuration.

## Data types

| Data type | Collected? | Optional? | Example data | Purpose | Shared with third parties? |
|---|---|---|---|---|---|
| Name | Yes, if an account is created | Yes — offline play works without an account | Chosen display name | Account features; public leaderboard | No; public display name is visible to other players by design |
| Email address | Yes, if an account is created | Yes | Account email | Authentication; account management; service notices | No |
| User IDs | Yes, for accounts and analytics | Analytics only with consent | Account UUID; random installation ID | Authentication, account deletion, analytics | No |
| Purchase history | Not in the current build; planned if real IAP is enabled | Purchases would be optional | Store product ID, purchase token/verification result, entitlement | Fulfilment and restore of purchases | Platform store; service host |
| App interactions | Only with analytics consent | Yes — analytics is off by default | Shift start/complete/abort, practice completion, cloud save upload/download and related game properties | Product analytics | No third-party analytics SDK in the current build |
| Files and documents / other user content | Only when the player uploads a cloud save | Yes — manual upload | Serialized game-save JSON containing progress and player name | Cross-device backup | Service host |
| Location, contacts, photos, videos, audio, health, messages | No | Not applicable | None requested by the current Godot Android manifest | None | No |
| Device or advertising identifiers | No advertising ID. A random installation ID is used for analytics and deletion cleanup | Analytics only with consent | Random 128-bit installation ID | Analytics grouping / deletion cleanup | No |
| App diagnostics / crash logs | No dedicated crash-reporting service in the current build | Not applicable | Production logs may include request metadata | Security and reliability | Hosting provider, if logs are enabled |
| IP address and request metadata | Yes when the online service is contacted | Online features are optional | IP address, endpoint, timestamp, HTTP status | Security, rate limiting, abuse prevention, service reliability | Hosting provider |

## Security and deletion answers to prepare

- **Encryption in transit:** the production service must use HTTPS/TLS before launch. The local reference server is plain HTTP and must not receive real player credentials. Do not submit an "encrypted in transit" declaration until the production endpoint is verified.
- **Account deletion:** in-app deletion is implemented with password confirmation and removes the online account, cloud save, analytics and purchase records in the reference service. The reference service now also serves a public bilingual **`/delete-account`** page: sign-in, optional JSON export, second password entry, irreversible-deletion confirmation and the same `POST /v1/account/delete` flow. It was browser-tested locally through export and deletion (post-delete login returned 401) and has two Python tests (21 total). It is **not published at production HTTPS**, so the public web deletion route required for the store listing remains to be deployed.
- **Data export:** in-game account export writes `akun_art_export.json` in the game save folder. It includes account metadata, cloud save, purchases, entitlements and analytics event count.
- **Retention:** the production operator must define and implement retention for analytics, server logs and backups. No production retention schedule is finalized.
- **Children:** the age rating and children's-data position are not finalized. Resolve them before publishing the privacy policy and store forms.
- **Sale/share:** the current build does not sell data or include third-party ads/analytics SDKs. Reassess if those providers are added.
- **Independent security review:** none has been completed. Do not claim one in the store console.

## Store-form blockers

1. Deploy and verify the production HTTPS endpoint and select the final hosting/data regions.
2. Publish the reference `/delete-account` page at production HTTPS with a real `ART_SUPPORT_CONTACT`, and publish the privacy policy URL.
3. Finalize retention, backup and incident-response policies.
4. Decide whether real purchases and ads are in the launch build and update the mapping if they are.
5. Have the final answers reviewed against the production manifest, network traffic and service configuration.
