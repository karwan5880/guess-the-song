#!/usr/bin/env bash
# Identify a song via AudD. Usage: guess.sh <audio-file>
set -euo pipefail
f="${1:?usage: guess.sh <audio-file>}"
args=(-s -F "file=@$f" --form-string "return=spotify")
[ -n "${AUDD_API_TOKEN:-}" ] && args+=(--form-string "api_token=$AUDD_API_TOKEN")
r=$(curl "${args[@]}" https://api.audd.io/)
if command -v python3 >/dev/null || command -v python >/dev/null; then
  py=$(command -v python3 || command -v python)
  printf '%s' "$r" | "$py" -c '
import json,sys
d=json.load(sys.stdin); r=d.get("result")
if d.get("status")!="success": print("error:", d.get("error")); sys.exit(1)
if not r: print("no match"); sys.exit(2)
for k in ("artist","title","album","release_date","timecode","song_link"): print(f"{k}: {r.get(k)}")'
else
  printf '%s\n' "$r"
fi
