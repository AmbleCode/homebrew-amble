"""Update Casks/amble.rb to a published Amble release.

Usage: bump_cask.py TAG RELEASE_JSON SHA256SUMS_TXT
Prints the new version, or nothing when the cask is already current.
"""
import json, re, sys

tag, release_path, sums_path = sys.argv[1:4]
if not re.fullmatch(r"v\d+\.\d+\.\d+", tag):
    sys.exit(f"Refusing tag {tag!r}: not a plain desktop release tag")
version = tag[1:]

release = json.load(open(release_path))
digests = {a["name"]: (a.get("digest") or "").removeprefix("sha256:") for a in release["assets"]}
sums = {}
for line in open(sums_path):
    parts = line.split()
    if len(parts) == 2:
        sums[parts[1].lstrip("*")] = parts[0]

found = {}
for arch in ("arm64", "x64"):
    name = f"Amble-{version}-{arch}.dmg"
    api, listed = digests.get(name), sums.get(name)
    if not api or not listed:
        sys.exit(f"{name}: missing from release assets or SHA256SUMS.txt")
    if api != listed or not re.fullmatch(r"[0-9a-f]{64}", api):
        sys.exit(f"{name}: GitHub digest and SHA256SUMS.txt disagree")
    found[arch] = api

path = "Casks/amble.rb"
text = open(path).read()
current = re.search(r'^\s*version "([^"]+)"', text, re.M).group(1)
if current == version:
    sys.exit(0)

text = re.sub(r'(^\s*version ")[^"]+(")', rf"\g<1>{version}\g<2>", text, count=1, flags=re.M)
text = re.sub(r'(sha256 arm:\s+")[0-9a-f]{64}(")', rf"\g<1>{found['arm64']}\g<2>", text, count=1)
text = re.sub(r'(intel: ")[0-9a-f]{64}(")', rf"\g<1>{found['x64']}\g<2>", text, count=1)
open(path, "w").write(text)
print(version)
