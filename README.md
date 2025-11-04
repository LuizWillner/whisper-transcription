# Whisper Transcription

Simple utilities to transcribe audio/video files in a directory to SRT subtitle files using OpenAI Whisper.

This repository contains two implementations:

- A shell script using the `whisper` CLI: [whisper-shell/transcribe.sh](whisper-shell/transcribe.sh)
- A Python implementation using the Whisper library: [whisper-python/main.py](whisper-python/main.py)

Quick links to workspace files:

- [whisper-shell/transcribe.sh](whisper-shell/transcribe.sh)
- [whisper-python/main.py](whisper-python/main.py) — exposes functions [`transcribe_audio`](whisper-python/main.py), [`process_file`](whisper-python/main.py), and [`main`](whisper-python/main.py)

## Getting started

1. Make sure the [`ffmpeg`](https://ffmpeg.org/) command-line tool is installed on the system, which is avaiable from most package managers
   ```bash
   # on Ubuntu or Debian
   sudo apt update && sudo apt install ffmpeg
   ```

2. Shell script

   - Instruction for using the shell script CLI can be found in [whisper-shell/README.md](whisper-shell/README.md)

3. Python script
   - Instruction for using the python implementation can be found in [whisper-python/README.md](whisper-python/README.md)

## Notes

- The file extensions expected to work are: `.mp3`, `.wav`, `.m4a`, `.flac`, `.ogg`, `.aac`, `.wma`, `.mp4`, `.mkv`, `.avi`, `.mov` and `.webm`.
- The supported model names are: `tiny`, `tiny.en`, `base`, `base.en`, `small`, `small.en`, `medium`, `medium.en`, `large`, `turbo`. See [OpenAI Whisper GitHub](https://github.com/openai/whisper) for more details.
