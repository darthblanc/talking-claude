# Talking Claude

Makes Claude Code read its responses aloud using [edge-tts](https://github.com/rany2/edge-tts) and `ffplay`.

## Requirements

- Python 3
- `jq`
- `ffplay` (part of ffmpeg)

## Setup

```bash
# Create and activate a virtual environment
python3 -m venv .venv
source .venv/bin/activate

# Install edge-tts
pip install edge-tts

# Configure Claude Code hooks for your local path
./setup.sh
```

## Voice

The voice is set in `.claude/speak.sh`. Change the `VOICE` variable to use a different voice:

```bash
VOICE="en-GB-SoniaNeural"
```
