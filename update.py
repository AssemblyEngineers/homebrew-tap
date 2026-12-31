#!/usr/bin/env python3
"""Points the tap at a published release: ./update.py ae 0.5.2, or ./update.py studio 0.5.2.

Reads the checksums from the release's SHA256SUMS, so run it after the release is public.
"""
import re
import sys
import urllib.request
from pathlib import Path

PRODUCTS = {
    "ae": ("assembly-engine", "Formula/ae.rb"),
    "studio": ("assembly-studio", "Casks/assembly-studio.rb"),
}


def main():
    if len(sys.argv) != 3 or sys.argv[1] not in PRODUCTS or not re.fullmatch(r"\d+(\.\d+)+", sys.argv[2]):
        sys.exit(__doc__)
    product, version = sys.argv[1:]
    repository, name = PRODUCTS[product]
    address = f"https://github.com/AssemblyEngineers/{repository}/releases/download/{product}-{version}/SHA256SUMS"
    with urllib.request.urlopen(address, timeout=30) as answer:
        sums = dict(reversed(line.split()) for line in answer.read().decode().splitlines() if line.strip())

    path = Path(__file__).resolve().parent / name
    text = path.read_text()
    text = re.sub(r'(?m)^  version "[^"]+"', f'  version "{version}"', text)
    if product == "ae":
        text, count = re.subn(
            r'(/ae-#\{version\}(-[^/"]+\.tar\.gz)"\n\s+sha256 ")[0-9a-f]{64}',
            lambda match: match[1] + sums[f"ae-{version}{match[2]}"],
            text,
        )
        expected = 4
    else:
        checksum = sums[f"Assembly-Studio-{version}-macos-arm64.dmg"]
        text, count = re.subn(r'(?m)^  sha256 "[0-9a-f]{64}"', f'  sha256 "{checksum}"', text)
        expected = 1
    if count != expected:
        sys.exit(f"{name} has {count} checksums where {expected} were expected, so nothing was changed.")
    path.write_text(text)
    print(f"{name} now installs {version}")


main()
