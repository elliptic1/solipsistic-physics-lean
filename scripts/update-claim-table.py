"""Regenerate the README claim inventory from FORMALIZATION.md."""

import argparse
from pathlib import Path
import re

root = Path(__file__).resolve().parents[1]
readme = root / "README.md"
start = "<!-- BEGIN CLAIM TABLE -->"
end = "<!-- END CLAIM TABLE -->"

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--check", action="store_true", help="fail if the README is stale")
args = parser.parse_args()

table = [
    "| ID | Chapter or appendix | Statement | Status | Lean name |",
    "| --- | --- | --- | --- | --- |",
]
for line in (root / "FORMALIZATION.md").read_text().splitlines():
    if not re.match(r"^\| [A-Z]\d+[a-z]? \|", line):
        continue
    fields = [field.strip() for field in line.strip("|").split("|")]
    module, separator, names = fields[-1].partition(" · ")
    if separator:
        path = module.strip("`")
        fields[-1] = ", ".join(f"[`{name.strip('`')}`]({path})" for name in names.split(", "))
    table.append("| " + " | ".join(fields) + " |")

original = readme.read_text()
before, after = original.split(start)
_, after = after.split(end)
updated = before + start + "\n\n" + "\n".join(table) + "\n\n" + end + after
if args.check:
    if original != updated:
        parser.exit(1, "README claim inventory is stale. Run python3 scripts/update-claim-table.py.\n")
else:
    readme.write_text(updated)
