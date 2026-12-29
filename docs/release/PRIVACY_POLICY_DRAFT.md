# Privacy Policy — DRAFT

> **Status: NOT PUBLISHED and not legal advice.** This draft describes the data flows implemented in the Godot build as of 2026-12-28. Before publication, the project owner must replace every bracketed placeholder, have qualified counsel review the text, confirm hosting regions and retention, and publish it at a stable public HTTPS URL. The in-game Privacy & Data Center already gives players a short version of these disclosures.

![In-game Privacy & Data Center (Indonesian build)](images/privacy-center-id.png)

Last updated: **[YYYY-MM-DD]**  
Effective date: **[YYYY-MM-DD]**

## 1. Who we are

ART Simulator is a game published by **[legal entity name]**, **[registered address]**. For the purposes of applicable data-protection law, that entity is the data controller for the online processing described below.

Privacy contact: **[privacy contact email]**  
Support contact: **[support email or web form URL]**

## 2. Summary

- ART Simulator is playable offline. Signing in, using a cloud save, joining the online leaderboard and sending analytics are optional.
- The current build does not process real-money payments and does not include an advertising network or third-party analytics SDK.
- Analytics is off by default and is sent only after you opt in.
- You can export your account data and delete your online account from **Settings → Account & Cloud**. Deleting the online account leaves the local save on your device. If you cannot open the game, the reference service also provides a public web deletion page at `[deletion URL]`.

This summary is for orientation only; the sections below control.

## 3. Personal data and other information we process

### 3.1 Data kept on your device

Game progress, settings, display name, graphics choices, local save slots, daily logs, session tokens, cached remote configuration and any pending analytics queue are stored in the game's private data folder on your device. Local progress stays on the device unless you choose to upload it or export it.

The current Android manifest requests network access so optional online features can work. The app does not request access to contacts, location, microphone, camera or gallery for these features.

### 3.2 Account data

If you register or sign in, the service receives your email address, chosen display name and password for authentication. The reference service stores the password as a PBKDF2-HMAC-SHA256 hash with a per-user salt, not as plaintext, and stores only a SHA-256 hash of the bearer session token. The session token is saved locally so you can remain signed in. The service also records the account creation time and analytics-consent flag.

### 3.3 Cloud saves and online leaderboards

When you choose to upload a cloud save, the serialized game-save JSON is sent to the configured service address. It can contain your player name, game progress, balances, choices and other gameplay state. You choose when to upload or download it, and the game asks for confirmation before replacing an existing save.

When a cloud save is accepted, the service derives a leaderboard record containing your display name, XP, completed shifts, career tier, balance and update time. Other players can see a public display name, XP, completed shifts, career tier and update time; the public leaderboard response does not include your email address, password or session token.

### 3.4 Analytics

Analytics is disabled by default. If you opt in, the game queues and sends events with a name, small game-event properties and a client timestamp. Events currently cover shift start, completion and abort, daily-practice completion, and save upload/download. Properties can include tier, employer identifier, day, payout, XP, completion percentage, activity/skill identifier and save revision. The client also sends a random installation identifier stored on the device.

Analytics never includes your email address, password, session token or payment details. A batch is accepted only when consent is true. Turning consent off clears the pending client-side queue. If you enable analytics again later, new events may be queued.

### 3.5 Purchases and entitlements

The current development build does not process real-money purchases. Sandbox purchase-verification tests are not purchases. If real in-app purchases are enabled for release, the app stores and our service will process the store, product identifier, purchase token or receipt verification result, entitlement status and transaction time. Store payment credentials remain with Google Play, Apple or the platform provider and are not received by ART Simulator.

### 3.6 Service security and technical logs

When your game contacts the online service, the service necessarily receives your IP address and request metadata such as the endpoint, time and response status. It uses IP address and account identifiers for rate limiting and abuse prevention and may keep security logs. The reference server currently keeps rate-limit counters in memory. Production hosting, log retention and proxy configuration must be finalized before release.

### 3.7 Support communications

If you contact support, we receive the information you include in your message, such as your email address, display name, device details, screenshots or problem description. We use it to answer your request and keep support records as required.

## 4. Purposes and legal bases

We use account data and cloud saves to provide the optional online features you request; that processing is necessary to perform the service or to take steps at your request before using it. Analytics is based on your consent. Security, rate limiting, abuse prevention and service reliability rely on our legitimate interests in protecting the game and its players, or on a legal obligation where applicable. Purchases, if enabled, are processed to fulfil the contract with you and to meet tax, accounting and consumer-protection obligations. Support messages are processed to answer your request and on the basis of our legitimate interests or your consent where required.

Where local law requires a different basis, that basis must be confirmed by counsel before publication.

## 5. Sharing and disclosure

We do not sell personal information. We may share data with:

- a hosting or infrastructure provider operating the game service on our instructions;
- Google Play, Apple or another platform provider for app distribution, purchases, receipt verification and fraud prevention when those features are enabled;
- professional advisers and authorities when required by law or necessary to protect rights and safety;
- a successor entity in a merger or acquisition, subject to applicable safeguards.

The current build does not share gameplay data with advertising networks or third-party analytics SDKs. If ads or additional analytics providers are added, this policy and the store data-safety disclosures must be updated before that version ships.

## 6. International transfers

The production hosting region is **[hosting region(s)]**. If data is transferred outside your country, the project must use an appropriate transfer mechanism and disclose it here before release. This draft does not establish that any transfer mechanism is in place.

## 7. Retention

- Local game data remains on your device until you clear it, reset it or uninstall the app; saved slots may be recoverable from the device data folder.
- Account data, cloud saves and leaderboard records are kept while the account exists. In-game deletion removes the account, cloud save, account analytics and purchase records from the reference service; the local device save remains.
- Analytics events are kept until account deletion or until the retention period configured by the operator expires: **[define retention period and deletion process]**.
- Server and security logs are kept for **[define period]**, unless a longer period is required for security or law.
- Purchase and tax records, when purchases are enabled, are kept as required by applicable law.
- Support messages are kept for **[define period]**.

Backups may persist for a limited period after deletion; the production operator must document backup retention and deletion handling.

## 8. Security

The reference service hashes passwords with PBKDF2-HMAC-SHA256 and stores token hashes rather than raw bearer tokens. It limits request, authentication and account request rates. Production release must use HTTPS/TLS, protect secrets in deployment-managed stores and apply access controls, vulnerability management, backup protection and incident-response procedures.

The development reference server is plain HTTP and is not a production deployment. No online service can guarantee absolute security; the owner must complete a security review before collecting real player data. The local session token is stored in the game's private user-data area, and anyone with access to an unlocked device or that data area may be able to use it.

## 9. Children

The minimum age for an account is **[age threshold / parental consent position]**. The game does not knowingly collect personal data from children below the applicable age without required consent. If you believe a child has provided personal data, contact **[privacy contact email]** so it can be reviewed and removed. The final age position must match the store content rating and local law.

## 10. Your rights and controls

Depending on your location, you may have rights to access, correct, delete, port or restrict processing, object to processing, withdraw consent and lodge a complaint with a data-protection authority.

In the game, open **Settings → Account & Cloud** to:

- export the available account data to `akun_art_export.json` in the game's save folder;
- turn analytics consent on or off;
- delete the online account after confirming your password;
- sign out and remove the local session token.

Deletion removes the online account, cloud save, analytics and purchase records held by the reference service. It does not remove the local save on your device. Store-level purchase records may also be retained by Google Play or Apple under their own policies. To exercise another privacy right, contact **[privacy contact email]**. We will respond within the period required by applicable law.

If you cannot open the game, the reference service also provides a public bilingual web deletion page. Its production address will be **`[deletion URL]`**. The page requires you to sign in, re-enter your password and tick an explicit irreversible-deletion confirmation; it offers a JSON export before deletion, clears the login password after sign-in and does not store the session token in browser storage.

## 11. Cookies and local storage

The current Godot build uses local files in the game's data folder for saves, settings, session data and queued analytics. The web-export counterpart may use browser storage for equivalent local data. The current build does not use advertising cookies or third-party tracking cookies. If web hosting, analytics or ads changes this, the policy and cookie controls must be updated before release.

## 12. Changes

We may update this policy when the game or legal requirements change. The effective date and a summary of material changes will be published with the updated policy. If a change requires consent, we will request it before applying the change to existing players.

## 13. Contact

**[legal entity name]**  
**[registered address]**  
Privacy: **[privacy contact email]**  
Support: **[support email or web form URL]**

## Publication blockers for this draft

1. Fill in the legal entity, address, privacy/support contacts, effective date, hosting regions, retention periods, backup handling, age threshold and complaint route.
2. Have qualified counsel review the policy for Indonesia, the EEA/UK and any other distribution regions.
3. Publish the policy at a stable HTTPS URL; link it from the store listing, the game and the account-deletion/support pages.
4. Align Google Play Data Safety, App Store privacy answers and any web privacy notice with the final implementation.
5. Do not publish it while the production service lacks TLS, a real store billing/ads disclosure or the deletion URL required by the chosen stores.
6. Publish the reference `/delete-account` page at the production HTTPS origin with a real support contact and SLA, then fill in `[deletion URL]` and link it from the store listing, the game and this policy.
