# Using Whisper Transcription on interactive mode with the Python implementation

1. For the first time running, init a Python virtual environment:
    ```bash
    # Terminal opened in /whisper-python
    python3 -m venv .venv
    ```

2. Install the dependencies:
    ```bash
    # Terminal opened in /whisper-python
    pip install -r requirements.txt
    ```
3. Run interactive mode:
    ```bash
    # Terminal opened in /whisper-python
    python3 main.py
    ```
**Note**: The Python implementation uses the functions `transcribe_audio` and `process_file` to load models and write SRTs via Whisper's writer.