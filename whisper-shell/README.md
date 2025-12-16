# Using Whisper Transcription with the Shell script CLI

1. Ensure the Whisper CLI is installed and available as `whisper` on your PATH. One way to do that is by using PIPX to install `whisper` application and run it system wide in a isolated environment
    ```bash
    pipx install openai-whisper
    ```

2. Compile the script if needed with:
    ```bash
    # Terminal opened in /whisper-shell
    chmod +x ./transcribe.sh
    ```
3. Run it with:
    ```bash
    # Terminal opened in /whisper-shell
    ./transcribe.sh /path/to/files small.en English 
    ```
    Arguments:
    - **directory**: Path to directory containing audio/video files"
    - **model**: Whisper model (tiny, tiny.en, base, base.en, small, small.en, medium, medium.en, large, turbo)
    - **language**: Language for transcription (optional, default: English)

    Options:
    - Use `-q` or `--quiet` to suppress whisper output
        ```bash
        # Terminal opened in /whisper-shell
        ./transcribe.sh /path/to/files small.en English --quiet
        ```
    - Use `-f <file_format>` or `--format <file_format>` to specify the format of the output file. When ommited, the default is .srt
        ```bash
        # Terminal opened in /whisper-shell

        # For .srt files
        ./transcribe.sh /path/to/files small.en English -f srt

        # For .txt files
        ./transcribe.sh /path/to/files small.en English -f txt

        # For both .txt and .srt output files
        ./transcribe.sh /path/to/files small.en English -f both

        ```

