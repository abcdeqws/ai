"""Minimal model request test for Task 05 (no key output)."""
import os
import sys
from pathlib import Path

root = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(root))
os.environ.setdefault("HERMES_HOME", str(root / "workspace"))

from dotenv import load_dotenv
load_dotenv(root / "workspace" / ".env")

api_key = os.getenv("OPENAI_API_KEY", "").strip()
base_url = os.getenv("OPENAI_BASE_URL", "").strip() or "https://api.siliconflow.cn/v1"
model = "Qwen/Qwen3-32B"

if not api_key:
    print("MODEL_TEST_SKIP: OPENAI_API_KEY not set")
    sys.exit(2)
if not api_key.startswith("sk-"):
    print("MODEL_TEST_SKIP: OPENAI_API_KEY invalid prefix")
    sys.exit(2)

from openai import OpenAI

client = OpenAI(api_key=api_key, base_url=base_url)
resp = client.chat.completions.create(
    model=model,
    messages=[{"role": "user", "content": "Reply with exactly: pong"}],
    max_tokens=16,
)
text = (resp.choices[0].message.content or "").strip()
print(f"MODEL_TEST_OK model={model}")
print(f"response_preview={text[:80]}")
