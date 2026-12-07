import base64
import hashlib
import hmac
import json
import os
import socket
import subprocess
import sys
import time
import unittest
import urllib.error
import urllib.request
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
RECEIVER = ROOT / "scripts" / "webhook-receiver.py"


class WebhookReceiverTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.secret = "test-only-webhook-secret"
        with socket.socket() as sock:
            sock.bind(("127.0.0.1", 0))
            cls.port = sock.getsockname()[1]
        environment = os.environ.copy()
        environment["VILAINE_WC_WEBHOOK_SECRET"] = cls.secret
        cls.process = subprocess.Popen(
            [
                sys.executable,
                str(RECEIVER),
                "--host",
                "127.0.0.1",
                "--port",
                str(cls.port),
            ],
            env=environment,
            stdout=subprocess.PIPE,
            stderr=subprocess.DEVNULL,
            text=True,
        )
        for _ in range(50):
            if cls.process.poll() is not None:
                raise RuntimeError(cls.process.stdout.read())
            try:
                with socket.create_connection(("127.0.0.1", cls.port), timeout=0.1):
                    break
            except OSError:
                time.sleep(0.05)
        else:
            cls.tearDownClass()
            raise RuntimeError("Webhook receiver did not start")
        startup = cls.process.stdout.readline()
        if "Webhook receiver listening" not in startup:
            cls.tearDownClass()
            raise RuntimeError(f"Unexpected receiver startup output: {startup}")

    @classmethod
    def tearDownClass(cls):
        if getattr(cls, "process", None) and cls.process.poll() is None:
            cls.process.terminate()
            cls.output, _ = cls.process.communicate(timeout=5)

    def post(self, payload, signature):
        request = urllib.request.Request(
            f"http://127.0.0.1:{self.port}/",
            data=payload,
            headers={
                "X-WC-Webhook-Signature": signature,
                "X-WC-Webhook-Topic": "order.created",
            },
            method="POST",
        )
        return urllib.request.urlopen(request, timeout=2)

    def test_valid_signature_prints_json_payload(self):
        payload = json.dumps({"id": 123, "total": "50.00"}).encode()
        signature = base64.b64encode(
            hmac.new(self.secret.encode(), payload, hashlib.sha256).digest()
        ).decode()
        response = self.post(payload, signature)
        self.assertEqual(200, response.status)
        self.assertEqual(json.loads(payload), json.loads(self.process.stdout.readline()))

    def test_invalid_signature_is_rejected(self):
        with self.assertRaises(urllib.error.HTTPError) as error:
            self.post(b'{"id":123}', "invalid")
        self.assertEqual(401, error.exception.code)


if __name__ == "__main__":
    unittest.main()
