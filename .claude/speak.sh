#!/bin/bash
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
VOICE="${EDGE_TTS_VOICE:-en-US-AvaNeural}"
EDGE_TTS="${PROJECT_ROOT}/.venv/bin/edge-tts"

text=$(jq -r '.last_assistant_message // empty' 2>/dev/null)

if [ -n "$text" ] && [ "$text" != "null" ]; then
    tmpfile=$(mktemp /tmp/claude-speak-XXXXXX.mp3)
    "$EDGE_TTS" --voice "$VOICE" --text "${text:0:5000}" --write-media "$tmpfile" 2>/dev/null
    ffplay -nodisp -autoexit -loglevel quiet "$tmpfile" 2>/dev/null
    rm -f "$tmpfile"
fi
