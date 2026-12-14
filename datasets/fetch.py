"""Fetch selected teaching datasets. Verify file contents before writing."""
from pathlib import Path
import hashlib, json, sys, tempfile, urllib.request, zipfile, shutil
root = Path(__file__).resolve().parent
sources = json.loads((root / "sources.json").read_text())
for name in sys.argv[1:] or list(sources):
    spec = sources[name]
    folder = root / name / "raw"
    folder.mkdir(exist_ok=True)
    def digest(stream):
        hash_value = hashlib.sha256()
        for chunk in iter(lambda: stream.read(1024*1024), b""):
            hash_value.update(chunk)
        return hash_value.hexdigest()
    missing = []
    for member, expected in spec["files"].items():
        target = folder / Path(member).name
        if target.exists():
            with target.open("rb") as stream:
                if digest(stream) != expected:
                    raise SystemExit("Local file differs, preserved " + str(target))
        else:
            missing.append((member, target, expected))
    if missing:
        with tempfile.TemporaryFile() as tmp:
            with urllib.request.urlopen(spec["url"], timeout=120) as response:
                shutil.copyfileobj(response, tmp)
            with zipfile.ZipFile(tmp) as archive:
                for member, target, expected in missing:
                    with archive.open(member) as stream:
                        if digest(stream) != expected:
                            raise SystemExit("Upstream changed " + member)
                for member, target, expected in missing:
                    with archive.open(member) as stream, target.open("xb") as dest:
                        shutil.copyfileobj(stream, dest)
    print(name, "verified", len(spec["files"]), "files")
