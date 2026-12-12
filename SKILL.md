---
name: guess-the-song
description: Identify a song from an audio clip (mp3, wav, m4a, video). Use when the user asks "what song is this", "guess the song", "Shazam this", or gives an audio file to recognise.
---

# Guess the song

Claude cannot hear audio. Use a fingerprint service instead.

1. Check tags first: `ffprobe -hide_banner <file>`. A title/artist tag may already answer it.
2. Run `bash scripts/guess.sh <file>`. It sends the clip to AudD (https://audd.io).
3. Report artist, title, album, and the match timecode.

Notes:
- No key needed for a few calls a day. For more, set `AUDD_API_TOKEN` (free tier at audd.io).
- 5-15 s of clean audio is enough. Long files: cut a slice with
  `ffmpeg -ss 30 -t 12 -i in.mp3 -vn clip.mp3`.
- `"result":null` means no match. Try another slice before giving up.
- The clip is uploaded to a third party. Say so if the audio is private.
