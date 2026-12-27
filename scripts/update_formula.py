#!/usr/bin/env python3
"""Usage: update_formula.py <formula.rb> <archive-url> <archive.tar.gz>"""
import hashlib
import plistlib
import re
import sys
import tarfile
from pathlib import Path

MACOS_NAMES = {
    11: "big_sur",
    12: "monterey",
    13: "ventura",
    14: "sonoma",
    15: "sequoia",
    26: "tahoe",
    27: "golden_gate",
}


def minimum_macos(archive):
    with tarfile.open(archive) as tar:
        names = [n for n in tar.getnames() if re.fullmatch(r"[^/]+/Resources/Info\.plist", n)]
        if len(names) != 1:
            sys.exit(f"Expected one Resources/Info.plist in the archive, found {len(names)}")
        version = plistlib.loads(tar.extractfile(names[0]).read())["LSMinimumSystemVersion"]
    major = int(version.split(".")[0])
    if major not in MACOS_NAMES:
        sys.exit(f"No Homebrew name for macOS {version}. Add it to MACOS_NAMES.")
    return MACOS_NAMES[major]


def replace_line(text, field, line):
    text, count = re.subn(rf"^  {re.escape(field)} .*$", lambda _: f"  {line}", text, flags=re.M)
    if count != 1:
        sys.exit(f"Expected one '{field}' line in the formula, found {count}")
    return text


def main():
    if len(sys.argv) != 4:
        sys.exit(__doc__)
    formula, url, archive = Path(sys.argv[1]), sys.argv[2], Path(sys.argv[3])
    sha256 = hashlib.sha256(archive.read_bytes()).hexdigest()
    macos = minimum_macos(archive)

    text = formula.read_text()
    text = replace_line(text, "url", f'url "{url}"')
    text = replace_line(text, "sha256", f'sha256 "{sha256}"')
    text = replace_line(text, "depends_on macos:", f"depends_on macos: :{macos}")
    formula.write_text(text)


if __name__ == "__main__":
    main()
