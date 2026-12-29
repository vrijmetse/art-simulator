import json
import os
import tempfile
import threading
import unittest
import urllib.error
import urllib.request
import uuid

from services.live_ops import server as live_server


class LiveOpsServerTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls) -> None:
        cls.tmp = tempfile.TemporaryDirectory()
        cls.httpd = live_server.create_server(
            "127.0.0.1",
            0,
            os.path.join(cls.tmp.name, "art_live_ops.sqlite3"),
            quiet=True,
            support_contact="privacy@example.test",
        )
        cls.thread = threading.Thread(target=cls.httpd.serve_forever, daemon=True)
        cls.thread.start()
        cls.base = "http://127.0.0.1:%d" % cls.httpd.server_address[1]
        cls.httpd.store._conn.execute("DELETE FROM users")
        cls.httpd.store._conn.commit()

    @classmethod
    def tearDownClass(cls) -> None:
        cls.httpd.shutdown()
        cls.thread.join(timeout=5)
        cls.httpd.server_close()
        cls.httpd.store.close()
        cls.tmp.cleanup()

    def call_base(self, base: str, method: str, path: str, body=None, token: str | None = None):
        data = None if body is None else json.dumps(body).encode("utf-8")
        headers = {"Accept": "application/json"}
        if body is not None:
            headers["Content-Type"] = "application/json"
        if token:
            headers["Authorization"] = "Bearer " + token
        request = urllib.request.Request(base + path, data=data, headers=headers, method=method)
        try:
            with urllib.request.urlopen(request, timeout=8) as response:
                raw = response.read()
                payload = json.loads(raw.decode("utf-8")) if raw else {}
                return response.status, payload, dict(response.headers)
        except urllib.error.HTTPError as exc:
            raw = exc.read()
            payload = json.loads(raw.decode("utf-8")) if raw else {}
            return exc.code, payload, dict(exc.headers)

    def call(self, method: str, path: str, body=None, token: str | None = None):
        return self.call_base(self.base, method, path, body, token)

    def fetch_page(self, path: str):
        request = urllib.request.Request(self.base + path, headers={"Accept": "text/html"}, method="GET")
        with urllib.request.urlopen(request, timeout=8) as response:
            return response.status, response.read().decode("utf-8"), dict(response.headers)

    def register(self, name: str = "Mbak Sari"):
        email = "art-%s@example.test" % uuid.uuid4().hex[:12]
        password = "rahasia-art-123"
        status, payload, _ = self.call(
            "POST",
            "/v1/auth/register",
            {"email": email, "display_name": name, "password": password},
        )
        self.assertEqual(status, 201, payload)
        return payload["token"], payload["user"], email, password

    @staticmethod
    def save_payload(name: str, xp: int, shifts: int, tier: str) -> str:
        return json.dumps(
            {
                "player_name": name,
                "xp": xp,
                "completed_shifts": shifts,
                "active_tier_id": tier,
                "balance_rp": 70000,
            },
            separators=(",", ":"),
        )

    def test_health_config_and_cors(self) -> None:
        status, health, headers = self.call("GET", "/v1/health")
        self.assertEqual(status, 200)
        self.assertTrue(health["ok"])
        self.assertEqual(health["service"], "art-live-ops")
        self.assertEqual(health["db"], "ok")
        self.assertEqual(headers.get("Access-Control-Allow-Origin"), "*")

        status, config, _ = self.call("GET", "/v1/config")
        self.assertEqual(status, 200)
        self.assertTrue(config["ok"])
        self.assertEqual(config["config"]["ads"]["rewarded_energy_daily"], 1)
        self.assertIn("min_supported_version", config["config"])

        status, _, preflight = self.call("OPTIONS", "/v1/auth/register")
        self.assertEqual(status, 204)
        self.assertEqual(preflight.get("Access-Control-Allow-Origin"), "*")
        self.assertIn("POST", preflight.get("Access-Control-Allow-Methods", ""))

    def test_public_deletion_page_is_served(self) -> None:
        status, page, headers = self.fetch_page("/delete-account")
        self.assertEqual(status, 200)
        self.assertIn("text/html", headers.get("Content-Type", ""))
        self.assertNotIn("{{SUPPORT_CONTACT}}", page)
        self.assertIn("privacy@example.test", page)
        self.assertIn("Delete your ART Simulator account", page)
        self.assertIn("Hapus akun ART Simulator", page)
        self.assertIn('id="sign-in-form"', page)
        self.assertIn('id="account-step"', page)
        self.assertIn('id="done-step"', page)
        self.assertIn("/v1/auth/login", page)
        self.assertIn("/v1/me/export", page)
        self.assertIn("/v1/account/delete", page)
        self.assertIn("local save", page)
        self.assertEqual(headers.get("Cache-Control"), "no-store")
        self.assertEqual(headers.get("X-Frame-Options"), "DENY")
        self.assertEqual(headers.get("Referrer-Policy"), "no-referrer")
        self.assertIn("default-src 'self'", headers.get("Content-Security-Policy", ""))
        original_contact = self.httpd.support_contact
        try:
            self.httpd.support_contact = ""
            status_missing, page_missing, _ = self.fetch_page("/delete-account")
            self.assertEqual(status_missing, 200)
            self.assertIn("not configured", page_missing)
            self.assertNotIn("{{SUPPORT_CONTACT}}", page_missing)
        finally:
            self.httpd.support_contact = original_contact

    def test_public_deletion_post_flow_matches_page(self) -> None:
        token, user, email, password = self.register("Sari Public Delete")
        status, logged, _ = self.call(
            "POST",
            "/v1/auth/login",
            {"email": email, "password": password},
        )
        self.assertEqual(status, 200)
        page_token = logged["token"]
        status, exported, _ = self.call("GET", "/v1/me/export", token=page_token)
        self.assertEqual(status, 200)
        self.assertTrue(exported["ok"])
        self.assertEqual(exported["user"]["email"], email)
        status, wrong, _ = self.call(
            "POST",
            "/v1/account/delete",
            {"password": "wrong-password-123"},
            token=page_token,
        )
        self.assertEqual(status, 403)
        self.assertEqual(wrong["error"], "invalid_password")
        status, deleted, _ = self.call(
            "POST",
            "/v1/account/delete",
            {"password": password},
            token=page_token,
        )
        self.assertEqual(status, 200)
        self.assertTrue(deleted["deleted"])
        status, me, _ = self.call("GET", "/v1/me", token=page_token)
        self.assertEqual(status, 401)

    def test_general_request_rate_limit(self) -> None:
        tmp = tempfile.TemporaryDirectory()
        httpd = live_server.create_server(
            "127.0.0.1",
            0,
            os.path.join(tmp.name, "rate.sqlite3"),
            quiet=True,
            rate_limits={"requests_per_minute": 2},
        )
        thread = threading.Thread(target=httpd.serve_forever, daemon=True)
        thread.start()
        base = "http://127.0.0.1:%d" % httpd.server_address[1]
        try:
            for _ in range(2):
                status, health, _ = self.call_base(base, "GET", "/v1/health")
                self.assertEqual(status, 200)
                self.assertTrue(health["ok"])
            status, blocked, headers = self.call_base(base, "GET", "/v1/health")
            self.assertEqual(status, 429)
            self.assertEqual(blocked["error"], "rate_limited")
            self.assertGreaterEqual(int(headers.get("Retry-After", "0")), 1)
        finally:
            httpd.shutdown()
            thread.join(timeout=5)
            httpd.server_close()
            httpd.store.close()
            tmp.cleanup()

    def test_auth_and_account_rate_limits(self) -> None:
        tmp = tempfile.TemporaryDirectory()
        httpd = live_server.create_server(
            "127.0.0.1",
            0,
            os.path.join(tmp.name, "rate_auth.sqlite3"),
            quiet=True,
            rate_limits={"requests_per_minute": 50, "auth_per_minute": 2, "account_per_minute": 2},
        )
        thread = threading.Thread(target=httpd.serve_forever, daemon=True)
        thread.start()
        base = "http://127.0.0.1:%d" % httpd.server_address[1]
        try:
            tokens = []
            for idx in range(2):
                status, reg, _ = self.call_base(
                    base,
                    "POST",
                    "/v1/auth/register",
                    {
                        "email": "rate-%d-%s@example.test" % (idx, uuid.uuid4().hex[:8]),
                        "display_name": "Rate QA",
                        "password": "rahasia-art-123",
                    },
                )
                self.assertEqual(status, 201, reg)
                tokens.append(reg["token"])
            status, blocked, headers = self.call_base(
                base,
                "POST",
                "/v1/auth/login",
                {"email": "nobody@example.test", "password": "rahasia-art-123"},
            )
            self.assertEqual(status, 429)
            self.assertEqual(blocked["error"], "rate_limited")
            self.assertGreaterEqual(int(headers.get("Retry-After", "0")), 1)

            for _ in range(2):
                status, me, _ = self.call_base(base, "GET", "/v1/me", token=tokens[0])
                self.assertEqual(status, 200)
                self.assertEqual(me["user"]["display_name"], "Rate QA")
            status, blocked_account, headers = self.call_base(base, "GET", "/v1/me", token=tokens[0])
            self.assertEqual(status, 429)
            self.assertEqual(blocked_account["error"], "rate_limited")
            self.assertGreaterEqual(int(headers.get("Retry-After", "0")), 1)
        finally:
            httpd.shutdown()
            thread.join(timeout=5)
            httpd.server_close()
            httpd.store.close()
            tmp.cleanup()

    def test_registration_login_logout_and_validation(self) -> None:
        status, invalid, _ = self.call(
            "POST",
            "/v1/auth/register",
            {"email": "not-an-email", "display_name": "Sari", "password": "long-enough"},
        )
        self.assertEqual(status, 422)
        self.assertEqual(invalid["error"], "invalid_email")
        status, invalid, _ = self.call(
            "POST",
            "/v1/auth/register",
            {"email": "sari@example.test", "display_name": "Sari", "password": "short"},
        )
        self.assertEqual(status, 422)
        self.assertEqual(invalid["error"], "invalid_password")

        token, user, email, password = self.register()
        self.assertEqual(user["display_name"], "Mbak Sari")
        self.assertNotIn("password", user)
        self.assertEqual(user["analytics_consent"], False)

        status, duplicate, _ = self.call(
            "POST",
            "/v1/auth/register",
            {"email": email, "display_name": "Other", "password": "another-pass-123"},
        )
        self.assertEqual(status, 409)
        self.assertEqual(duplicate["error"], "email_in_use")

        status, bad_login, _ = self.call(
            "POST", "/v1/auth/login", {"email": email, "password": "wrong-password"}
        )
        self.assertEqual(status, 401)
        self.assertEqual(bad_login["error"], "invalid_credentials")

        status, login, _ = self.call("POST", "/v1/auth/login", {"email": email, "password": password})
        self.assertEqual(status, 200)
        login_token = login["token"]
        status, me, _ = self.call("GET", "/v1/me", token=login_token)
        self.assertEqual(status, 200)
        self.assertEqual(me["user"]["id"], user["id"])

        status, logout, _ = self.call("POST", "/v1/auth/logout", body={}, token=login_token)
        self.assertEqual(status, 200)
        self.assertTrue(logout["ok"])
        status, me, _ = self.call("GET", "/v1/me", token=login_token)
        self.assertEqual(status, 401)
        status, still_valid, _ = self.call("GET", "/v1/me", token=token)
        self.assertEqual(status, 200)
        self.assertTrue(still_valid["ok"])

    def test_cloud_save_conflict_isolation_and_leaderboard(self) -> None:
        token_a, _, _, _ = self.register("Sari A")
        token_b, _, _, _ = self.register("Sari B")
        status, empty, _ = self.call("GET", "/v1/cloud-save", token=token_a)
        self.assertEqual(status, 200)
        self.assertFalse(empty["exists"])

        first_payload = self.save_payload("Sari A", 120, 3, "kampung")
        status, saved, _ = self.call(
            "POST",
            "/v1/cloud-save",
            {"payload": first_payload, "base_revision": 0, "client_updated_at": "2026-12-28T08:00:00Z"},
            token=token_a,
        )
        self.assertEqual(status, 200, saved)
        self.assertEqual(saved["revision"], 1)

        status, fetched, _ = self.call("GET", "/v1/cloud-save", token=token_a)
        self.assertEqual(status, 200)
        self.assertEqual(fetched["revision"], 1)
        self.assertEqual(fetched["payload"], first_payload)

        status, conflict, _ = self.call(
            "POST",
            "/v1/cloud-save",
            {"payload": self.save_payload("Sari A", 999, 9, "cluster_elite"), "base_revision": 0},
            token=token_a,
        )
        self.assertEqual(status, 409)
        self.assertEqual(conflict["error"], "conflict")
        self.assertEqual(conflict["server"]["revision"], 1)

        # Another account receives only its own empty cloud slot.
        status, other, _ = self.call("GET", "/v1/cloud-save", token=token_b)
        self.assertEqual(status, 200)
        self.assertFalse(other["exists"])

        # A stale update must not overwrite the newer save.
        second_payload = self.save_payload("Sari A", 250, 6, "perumahan_36")
        status, updated, _ = self.call(
            "PUT",
            "/v1/cloud-save",
            {"payload": second_payload, "base_revision": 1},
            token=token_a,
        )
        self.assertEqual(status, 200)
        self.assertEqual(updated["revision"], 2)
        status, conflict2, _ = self.call(
            "PUT",
            "/v1/cloud-save",
            {"payload": first_payload, "base_revision": 1},
            token=token_a,
        )
        self.assertEqual(status, 409)
        self.assertEqual(conflict2["server"]["payload"], second_payload)

        status, b_saved, _ = self.call(
            "POST",
            "/v1/cloud-save",
            {"payload": self.save_payload("Sari B", 500, 7, "cluster_elite"), "base_revision": 0},
            token=token_b,
        )
        self.assertEqual(status, 200)
        status, board, _ = self.call("GET", "/v1/leaderboard?limit=10")
        self.assertEqual(status, 200)
        self.assertEqual(board["entries"][0]["display_name"], "Sari B")
        self.assertEqual(board["entries"][0]["xp"], 500)
        self.assertEqual(board["entries"][0]["rank"], 1)
        self.assertEqual(board["entries"][1]["display_name"], "Sari A")
        self.assertEqual(board["entries"][1]["xp"], 250)
        self.assertNotIn("email", board["entries"][0])
        status, unauthorized, _ = self.call("GET", "/v1/cloud-save")
        self.assertEqual(status, 401)
        self.assertEqual(unauthorized["error"], "unauthorized")

    def test_cloud_save_validation(self) -> None:
        token, _, _, _ = self.register("Sari Valid")
        status, bad, _ = self.call(
            "POST",
            "/v1/cloud-save",
            {"payload": "not json", "base_revision": 0},
            token=token,
        )
        self.assertEqual(status, 422)
        self.assertEqual(bad["error"], "invalid_payload")
        status, bad2, _ = self.call(
            "POST",
            "/v1/cloud-save",
            {"payload": "[1,2,3]", "base_revision": 0},
            token=token,
        )
        self.assertEqual(status, 422)
        self.assertEqual(bad2["error"], "invalid_payload")
        status, missing, _ = self.call("POST", "/v1/cloud-save", {"base_revision": 0}, token=token)
        self.assertEqual(status, 422)
        self.assertEqual(missing["error"], "invalid_payload")

    def test_analytics_requires_consent_and_batches(self) -> None:
        token, user, _, _ = self.register("Sari Analytics")
        batch = {
            "consent": True,
            "installation_id": "install-%s" % uuid.uuid4().hex,
            "events": [
                {"name": "session_start", "properties": {"day": 1}, "client_ts": "2026-12-28T08:00:00Z"},
                {"name": "shift_complete", "properties": {"xp": 30}, "client_ts": "2026-12-28T08:05:00Z"},
            ],
        }
        status, no_consent, _ = self.call("POST", "/v1/analytics/batch", batch, token=token)
        self.assertEqual(status, 403)
        self.assertEqual(no_consent["error"], "consent_required")

        status, consent, _ = self.call("POST", "/v1/consent", {"analytics": True}, token=token)
        self.assertEqual(status, 200)
        self.assertTrue(consent["analytics_consent"])
        status, accepted, _ = self.call("POST", "/v1/analytics/batch", batch, token=token)
        self.assertEqual(status, 200)
        self.assertEqual(accepted["accepted"], 2)

        status, exported, _ = self.call("GET", "/v1/me/export", token=token)
        self.assertEqual(status, 200)
        self.assertEqual(exported["analytics_event_count"], 2)
        self.assertEqual(exported["user"]["id"], user["id"])

        status, anon_no_id, _ = self.call(
            "POST", "/v1/analytics/batch", {"consent": True, "events": [{"name": "session_start"}]}
        )
        self.assertEqual(status, 422)
        self.assertEqual(anon_no_id["error"], "invalid_installation_id")
        status, anon, _ = self.call("POST", "/v1/analytics/batch", batch)
        self.assertEqual(status, 200)
        self.assertEqual(anon["accepted"], 2)
        too_many = {
            "consent": True,
            "installation_id": "install-too-many",
            "events": [{"name": "tick"} for _ in range(61)],
        }
        status, rejected, _ = self.call("POST", "/v1/analytics/batch", too_many)
        self.assertEqual(status, 422)
        self.assertEqual(rejected["error"], "too_many_events")

    def test_purchase_verification_adapters_and_entitlements(self) -> None:
        token, _, _, _ = self.register("Sari Supporter")
        status, purchase, _ = self.call(
            "POST",
            "/v1/purchase/verify",
            {
                "platform": "sandbox",
                "product_id": "art_ad_free",
                "purchase_token": "sandbox-purchase-0000000000000001",
            },
            token=token,
        )
        self.assertEqual(status, 200)
        self.assertIn("ad_free", purchase["entitlements"])

        status, second, _ = self.call(
            "POST",
            "/v1/purchase/verify",
            {
                "platform": "sandbox",
                "product_id": "art_support_meal",
                "purchase_token": "sandbox-purchase-0000000000000002",
            },
            token=token,
        )
        self.assertEqual(status, 200)
        self.assertIn("ad_free", second["entitlements"])
        status, entitlements, _ = self.call("GET", "/v1/entitlements", token=token)
        self.assertEqual(status, 200)
        self.assertEqual(len(entitlements["products"]), 2)
        self.assertEqual(entitlements["entitlements"], ["ad_free"])

        status, unknown, _ = self.call(
            "POST",
            "/v1/purchase/verify",
            {"platform": "sandbox", "product_id": "bogus", "purchase_token": "sandbox-purchase-0000000000000003"},
            token=token,
        )
        self.assertEqual(status, 422)
        self.assertEqual(unknown["error"], "unknown_product")
        status, google, _ = self.call(
            "POST",
            "/v1/purchase/verify",
            {"platform": "google", "product_id": "art_ad_free", "purchase_token": "google-token"},
            token=token,
        )
        self.assertEqual(status, 501)
        self.assertEqual(google["error"], "verifier_not_configured")
        status, bad_platform, _ = self.call(
            "POST",
            "/v1/purchase/verify",
            {"platform": "unknown", "product_id": "art_ad_free", "purchase_token": "sandbox-purchase-0000000000000004"},
            token=token,
        )
        self.assertEqual(status, 422)
        self.assertEqual(bad_platform["error"], "invalid_platform")

    def test_account_deletion_removes_identity_and_data(self) -> None:
        token, user, email, password = self.register("Sari Delete")
        payload = self.save_payload("Sari Delete", 40, 1, "kamar_kos")
        self.call("POST", "/v1/cloud-save", {"payload": payload, "base_revision": 0}, token=token)
        self.call("POST", "/v1/consent", {"analytics": True}, token=token)
        self.call(
            "POST",
            "/v1/analytics/batch",
            {"consent": True, "installation_id": "install-delete-test", "events": [{"name": "session_start"}]},
            token=token,
        )
        status, bad, _ = self.call("DELETE", "/v1/account", {"password": "wrong-password"}, token=token)
        self.assertEqual(status, 403)
        self.assertEqual(bad["error"], "invalid_password")
        status, deleted, _ = self.call(
            "DELETE",
            "/v1/account",
            {"password": password, "installation_id": "install-delete-test"},
            token=token,
        )
        self.assertEqual(status, 200)
        self.assertTrue(deleted["deleted"])
        status, me, _ = self.call("GET", "/v1/me", token=token)
        self.assertEqual(status, 401)
        status, login, _ = self.call("POST", "/v1/auth/login", {"email": email, "password": password})
        self.assertEqual(status, 401)
        self.assertEqual(login["error"], "invalid_credentials")
        status, board, _ = self.call("GET", "/v1/leaderboard?limit=50")
        self.assertEqual(status, 200)
        self.assertNotIn("Sari Delete", [entry["display_name"] for entry in board["entries"]])
        self.assertNotIn(user["id"], [str(entry.get("user_id", "")) for entry in board["entries"]])


if __name__ == "__main__":
    unittest.main()
