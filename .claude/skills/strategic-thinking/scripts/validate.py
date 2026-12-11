"""Validate a skill folder: frontmatter, naming, lengths, referenced files."""
import re, sys, pathlib
root = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else pathlib.Path(__file__).parent.parent).resolve()
errors, text = [], (root / "SKILL.md").read_text(encoding="utf-8")
m = re.match(r"^---\n(.*?)\n---\n", text, re.S)
if not m: sys.exit("FAIL: no YAML frontmatter")
try:
    import yaml; fm = yaml.safe_load(m.group(1))
except ImportError:
    fm = dict(re.findall(r"^(\w[\w-]*):\s*(.*)$", m.group(1), re.M))
name, desc = str(fm.get("name", "")), str(fm.get("description", ""))
if name != root.name: errors.append(f"name '{name}' != folder '{root.name}'")
if not re.fullmatch(r"[a-z0-9]+(-[a-z0-9]+)*", name) or len(name) > 64: errors.append("bad name format")
if not desc: errors.append("missing description")
if len(desc) > 1024: errors.append(f"description {len(desc)} chars > 1024")
for ref in re.findall(r"`(references/[^`]+)`", text):
    if not (root / ref).exists(): errors.append(f"missing {ref}")
for n in range(1, 10):
    if not re.search(rf"^\| {n} \|", text, re.M): errors.append(f"principle {n} missing")
if "—" in "".join(p.read_text(encoding="utf-8") for p in root.rglob("*.md")): errors.append("em dash found")
lines = len(text.splitlines())
print(f"name={name} description_chars={len(desc)} skill_lines={lines}")
if errors: print("FAIL:", *errors, sep="\n- "); sys.exit(1)
print("PASS")
