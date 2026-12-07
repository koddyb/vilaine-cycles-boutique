#!/usr/bin/env python3
"""Local WooCommerce webhook receiver for the T-010 demonstration."""

import argparse
import base64
import hashlib
import hmac
import json
import os
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from urllib.parse import urlparse


ROOT = Path(__file__).resolve().parent.parent


def load_secret():
    secret = os.environ.get("VILAINE_WC_WEBHOOK_SECRET")
    if secret:
        return secret
    env_file = ROOT / ".env"
    if env_file.is_file():
        for line in env_file.read_text(encoding="utf-8").splitlines():
            key, separator, value = line.partition("=")
            if separator and key.strip() == "VILAINE_WC_WEBHOOK_SECRET":
                return value.strip().strip("\"'")
    raise RuntimeError("VILAINE_WC_WEBHOOK_SECRET is missing from .env")


class WebhookHandler(BaseHTTPRequestHandler):
    def do_POST(self):
        if urlparse(self.path).path != "/":
            self.send_error(404)
            return
        if self.headers.get("X-WC-Webhook-Topic") != "order.created":
            self.send_error(400, "Expected an order.created webhook")
            return
        try:
            length = int(self.headers.get("Content-Length", ""))
        except ValueError:
            self.send_error(400, "Invalid content length")
            return
        if length < 1 or length > 1_048_576:
            self.send_error(413, "Payload must be between 1 byte and 1 MiB")
            return

        payload = self.rfile.read(length)
        expected = base64.b64encode(
            hmac.new(load_secret().encode(), payload, hashlib.sha256).digest()
        ).decode()
        if not hmac.compare_digest(
            expected, self.headers.get("X-WC-Webhook-Signature", "")
        ):
            self.send_error(401, "Invalid webhook signature")
            return
        try:
            charge = json.loads(payload)
        except (json.JSONDecodeError, UnicodeDecodeError):
            self.send_error(400, "Payload is not valid JSON")
            return

        self.send_response(200)
        self.end_headers()
        print(json.dumps(charge, ensure_ascii=False), flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--host", default="127.0.0.1")
    parser.add_argument("--port", type=int, default=8765)
    args = parser.parse_args()
    load_secret()
    server = ThreadingHTTPServer((args.host, args.port), WebhookHandler)
    print(f"Webhook receiver listening on {args.host}:{args.port}", flush=True)
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        pass
    finally:
        server.server_close()


if __name__ == "__main__":
    main()
