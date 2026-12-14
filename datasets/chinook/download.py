"""Verify the bundled Chinook snapshot offline; never download or overwrite it.

The historical filename is retained for compatibility with earlier setup instructions.
"""
from pathlib import Path
import hashlib,json
raw=Path(__file__).resolve().parent / "raw"
manifest=json.loads((raw/"manifest.json").read_text(encoding="utf-8"))
for name,digest in manifest["sha256"].items():
    if hashlib.sha256((raw/name).read_bytes()).hexdigest()!=digest:
        raise SystemExit("Hash mismatch: "+name)
print("Verified bundled Chinook: "+manifest["version"])
print("Upstream commit: "+str(manifest.get("commit") or "not established; see manifest provenance"))
