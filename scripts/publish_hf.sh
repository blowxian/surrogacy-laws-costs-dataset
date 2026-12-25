#!/bin/sh
# Publish this repo's README + LICENSE + data/ to https://huggingface.co/datasets/surrogacycost/surrogacy-laws-costs
# Token: a fine-grained Hugging Face token with write access to the "surrogacycost" org, saved
# (chmod 600) at ~/.config/huggingface/surrogacycost-write-token. It is read from the file, never printed.
set -eu
cd "$(dirname "$0")/.."
TOKEN_FILE="${HF_TOKEN_FILE:-$HOME/.config/huggingface/surrogacycost-write-token}"
[ -s "$TOKEN_FILE" ] || { echo "missing token file $TOKEN_FILE" >&2; exit 2; }
VENV="${HF_VENV:-$HOME/.cache/surrogacy-dataset-hf-venv}"
[ -x "$VENV/bin/python" ] || { python3 -m venv "$VENV" && "$VENV/bin/pip" -q install huggingface_hub; }
HF_TOKEN_FILE="$TOKEN_FILE" "$VENV/bin/python" - <<'PY'
import os
from huggingface_hub import HfApi
token = open(os.environ["HF_TOKEN_FILE"]).read().strip()
api = HfApi(token=token)
repo = "surrogacycost/surrogacy-laws-costs"
api.create_repo(repo, repo_type="dataset", private=False, exist_ok=True)
info = api.upload_folder(
    repo_id=repo, repo_type="dataset", folder_path=".",
    allow_patterns=["README.md", "LICENSE", "CHANGELOG.md", "CITATION.cff", "data/*"],
    commit_message=os.environ.get("HF_COMMIT_MSG", "Release v1.1.0 (law changes to 2026-12-24)"),
)
print("published:", f"https://huggingface.co/datasets/{repo}", "commit:", getattr(info, "oid", info))
PY
