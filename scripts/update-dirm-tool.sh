#!/usr/bin/env bash
# Rebuild the DIRM Tool and install its builds into this site.
#
#   scripts/update-dirm-tool.sh [REF]      (or: make dirm-tool DIRM_REF=REF)
#
#   REF        Git ref of the DIRM Tool to build. Default: origin/dev
#              (the GitHub usnistgov/DIRM-Tool-Development-Space dev branch).
#              `working-tree` builds the checkout as it is on disk, including
#              uncommitted and untracked files, to preview changes in the
#              site before committing them.
#   DIRM_REPO  Path to a DIRM-Tool-Development-Space checkout.
#              Default: ../DIRM-Tool-Development-Space next to this repo.
#
# The source is exported with `git archive` into a temporary directory and
# built there, so the DIRM checkout itself is never touched. Two builds go
# into source/_extra/dirm/tool/, which Sphinx copies to dirm/tool/
# (html_extra_path in conf.py):
#
#   dirm-tool-embed.js  the <dirm-tool> element the DIRM page embeds
#                       (npm run build:embed)
#   index.html          the single-file tool, for the full-screen and
#                       download icons (npm run build)
#
# Both are stamped with the DIRM commit they came from. No extra
# compression: Vite already minifies, and pages.nist.gov gzips on the way
# out. Nothing is committed.
#
# Needs git, node >= 20, npm and python3.
set -euo pipefail

site="$(cd "$(dirname "$0")/.." && pwd)"
ref="${1:-origin/dev}"
repo="${DIRM_REPO:-$site/../DIRM-Tool-Development-Space}"
outdir="$site/source/_extra/dirm/tool"

[ -d "$repo/.git" ] || [ -f "$repo/.git" ] || { echo "DIRM repo not found at $repo (set DIRM_REPO)" >&2; exit 1; }

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

if [ "$ref" = working-tree ]; then
  # Snapshot the files on disk through a throwaway index, so the checkout's
  # own index and working tree stay exactly as they are.
  base="$(git -C "$repo" rev-parse --short=12 HEAD)"
  branch="$(git -C "$repo" branch --show-current)"
  cp "$(git -C "$repo" rev-parse --path-format=absolute --git-path index)" "$work/.index"
  GIT_INDEX_FILE="$work/.index" git -C "$repo" add -A
  tree="$(GIT_INDEX_FILE="$work/.index" git -C "$repo" write-tree)"
  label="${branch:-HEAD} working tree (uncommitted) on $base"
  when="$(date +%F)"
  echo "Building DIRM Tool $label"
  git -C "$repo" archive "$tree" | tar -x -C "$work"
else
  # If the ref names a remote branch (origin/dev), fetch it first.
  remote="${ref%%/*}"
  if [ "$remote" != "$ref" ] && git -C "$repo" remote | grep -qx "$remote"; then
    echo "Fetching $remote ${ref#*/}"
    git -C "$repo" fetch --quiet "$remote" "${ref#*/}"
  fi
  sha="$(git -C "$repo" rev-parse --short=12 "$ref^{commit}")"
  when="$(git -C "$repo" log -1 --format=%cs "$ref")"
  label="$ref @ $sha"
  echo "Building DIRM Tool $label ($when)"
  git -C "$repo" archive "$ref" | tar -x -C "$work"
fi

grep -q '"build:embed"' "$work/package.json" || {
  echo "This DIRM Tool version has no build:embed script; the DIRM page needs the <dirm-tool> build." >&2
  exit 1
}

# With NODE_USE_SYSTEM_CA=1, Node 24 on macOS can hang on TLS requests and
# again at exit while it loads the keychain. Hand Node the same CAs as a
# PEM file instead (needed behind TLS-inspecting proxies).
if [ "${NODE_USE_SYSTEM_CA:-}" = 1 ] && [ "$(uname)" = Darwin ]; then
  security find-certificate -a -p \
    /Library/Keychains/System.keychain \
    /System/Library/Keychains/SystemRootCertificates.keychain > "$work/.system-cas.pem"
  export NODE_EXTRA_CA_CERTS="$work/.system-cas.pem"
  unset NODE_USE_SYSTEM_CA
fi

(
  cd "$work"
  npm ci --no-audit --no-fund --prefer-offline
  npm run build
  npm run build:embed
)

mkdir -p "$outdir"
python3 - "$work" "$outdir" "$label" "$when" <<'PY'
import re, sys
work, outdir, label, when = sys.argv[1:]
note = f"DIRM Tool {label} ({when}); built by scripts/update-dirm-tool.sh"

html = open(f"{work}/dist/index.html", encoding="utf-8").read()
# The stamp goes after the doctype; anything before it puts browsers in quirks mode.
m = re.match(r"\s*<!doctype html>", html, re.I)
if not m:
    sys.exit("built file does not start with <!doctype html>")
open(f"{outdir}/index.html", "w", encoding="utf-8").write(html[: m.end()] + f"<!-- {note} -->" + html[m.end():])

js = open(f"{work}/dist-embed/dirm-tool-embed.js", encoding="utf-8").read()
open(f"{outdir}/dirm-tool-embed.js", "w", encoding="utf-8").write(f"/* {note} */\n" + js)
PY

for f in dirm-tool-embed.js index.html; do
  size="$(wc -c < "$outdir/$f" | tr -d ' ')"
  gz="$(gzip -c "$outdir/$f" | wc -c | tr -d ' ')"
  echo "Wrote ${outdir#$site/}/$f: $size bytes, about $gz gzipped over the wire"
done
