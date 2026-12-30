#!/usr/bin/env python3
"""Download the free Pump.fun historical data sample from NoLimitNodes and verify it.

Uses only the standard library. Files land in ./sample/tables/*.parquet.
Every file is checked against the SHA-256 in the sample's own manifest.
"""
import hashlib
import io
import json
import pathlib
import sys
import urllib.request
import zipfile

SAMPLE_URL = "https://nolimitnodes.com/samples/pumpfun/pumpfun-free-samples.zip"
DEST = pathlib.Path(__file__).resolve().parent / "sample"


def main() -> int:
    print(f"Downloading {SAMPLE_URL}")
    req = urllib.request.Request(SAMPLE_URL, headers={"User-Agent": "sample-downloader"})
    with urllib.request.urlopen(req, timeout=120) as resp:
        blob = resp.read()

    with zipfile.ZipFile(io.BytesIO(blob)) as zf:
        for info in zf.infolist():
            if info.is_dir():
                continue
            # Drop the top-level folder so paths are sample/tables/<name>.parquet
            parts = pathlib.PurePosixPath(info.filename).parts[1:]
            if not parts or ".." in parts:
                continue
            target = DEST.joinpath(*parts)
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_bytes(zf.read(info))

    manifest = json.loads((DEST / "manifest.json").read_text())
    bad = 0
    for table in manifest["tables"]:
        digest = hashlib.sha256((DEST / table["file"]).read_bytes()).hexdigest()
        if digest != table["sha256"]:
            bad += 1
            print(f"CHECKSUM MISMATCH {table['file']}")
    if bad:
        return 1

    print(
        f"OK: {manifest['tableCount']} tables, sample version {manifest['sampleVersion']}, "
        f"all checksums match. Files are in {DEST}"
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
