import subprocess
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
FORM = ROOT / "template-pay/ui/pay/app/components/channel/WeixinChannelForm.vue"


class PayCertificateUploadTests(unittest.TestCase):
    def test_upload_hooks_reject_invalid_files(self):
        source = FORM.read_text(encoding="utf-8")
        start = source.index("const fileBeforeUpload =")
        end = source.index("/**\n * 读取 apiclient_key.pem", start)
        script = """
const assert = require('node:assert/strict');
const message = { error() {} };
""" + source[start:end] + """
for (const [ext, validate] of [['p12', p12FileBeforeUpload], ['pem', pemFileBeforeUpload]]) {
  assert.equal(validate({ name: `cert.${ext}`, size: 1024 }), true);
  assert.equal(validate({ name: 'cert.txt', size: 1024 }), false);
  assert.equal(validate({ name: `cert.${ext}`, size: 2 * 1024 * 1024 }), false);
}
"""
        subprocess.run(["node", "-e", script], check=True, capture_output=True, text=True)


if __name__ == "__main__":
    unittest.main()
