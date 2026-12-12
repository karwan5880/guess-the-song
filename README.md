# guess-the-song

A Claude Code skill that identifies a song from an audio clip, Shazam-style.
It uses the [AudD](https://audd.io) recognition API.

## Install

```bash
git clone https://github.com/karwan5880/guess-the-song ~/.claude/skills/guess-the-song
```

Then ask Claude: "guess the song: ~/Downloads/clip.mp3".

## Use without Claude

```bash
bash scripts/guess.sh clip.mp3
```

A few calls a day work without a key. Set `AUDD_API_TOKEN` for more.

## Licence

MIT
