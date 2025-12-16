#!/bin/bash

# Whisper Transcription Script
# Transcribes all audio/video files in a directory to specified format(s)

# Function to display usage information
usage() {
    echo "Usage: $0 <directory> <model> [language] [options]"
    echo ""
    echo "Arguments:"
    echo "  directory  - Path to directory containing audio/video files"
    echo "  model      - Whisper model (tiny, tiny.en, base, base.en, small, small.en, medium, medium.en, large, turbo)"
    echo "  language   - Language for transcription (optional, default: English)"
    echo ""
    echo "Options:"
    echo "  -f, --format <format>  - Output format: srt, txt, both (default: srt)"
    echo "  -q, --quiet            - Suppress whisper output, show only script progress"
    echo ""
    echo "Example:"
    echo "  $0 /path/to/videos small.en English -f txt"
    echo "  $0 /path/to/videos small.en English --format both --quiet"
    exit 1
}

# Check if minimum required arguments are provided
if [ $# -lt 2 ]; then
    echo "Error: Missing required arguments"
    usage
fi

# Parse arguments
DIRECTORY="$1"
MODEL="$2"
LANGUAGE="English"
QUIET=false
FORMAT="srt"

# Parse optional arguments
shift 2
while [ $# -gt 0 ]; do
    case "$1" in
        -q|--quiet)
            QUIET=true
            shift
            ;;
        -f|--format)
            FORMAT="$2"
            shift 2
            ;;
        *)
            LANGUAGE="$1"
            shift
            ;;
    esac
done

# Validate directory exists
if [ ! -d "$DIRECTORY" ]; then
    echo "Error: Directory '$DIRECTORY' does not exist"
    exit 1
fi

# Validate model
VALID_MODELS=("tiny" "tiny.en" "base" "base.en" "small" "small.en" "medium" "medium.en" "large" "turbo")
if [[ ! " ${VALID_MODELS[@]} " =~ " ${MODEL} " ]]; then
    echo "Error: Invalid model '$MODEL'"
    echo "Valid models: ${VALID_MODELS[*]}"
    exit 1
fi

# Validate format
VALID_FORMATS=("srt" "txt" "both")
if [[ ! " ${VALID_FORMATS[@]} " =~ " ${FORMAT} " ]]; then
    echo "Error: Invalid format '$FORMAT'"
    echo "Valid formats: ${VALID_FORMATS[*]}"
    exit 1
fi

# Set whisper output format based on user choice
case "$FORMAT" in
    srt)
        WHISPER_FORMAT="srt"
        ;;
    txt)
        WHISPER_FORMAT="txt"
        ;;
    both)
        WHISPER_FORMAT="srt,txt"
        ;;
esac

# Check if whisper is installed
if ! command -v whisper &> /dev/null; then
    echo "Error: whisper command not found. Please install OpenAI Whisper."
    exit 1
fi

echo "Starting transcription process..."
echo "Directory: $DIRECTORY"
echo "Model: $MODEL"
echo "Language: $LANGUAGE"
echo "Output format: $FORMAT"
echo "Quiet mode: $QUIET"
echo "----------------------------------------"

# Counter for processed files
processed=0
failed=0

# Supported audio/video file extensions
EXTENSIONS=("mp3" "mp4" "wav" "m4a" "flac" "ogg" "webm" "avi" "mov" "mkv" "aac" "wma")

# Process each file in the directory
for ext in "${EXTENSIONS[@]}"; do
    for file in "$DIRECTORY"/*."$ext"; do
        # Check if file exists (handles case where no files match)
        [ -e "$file" ] || continue
        
        filename=$(basename "$file")
        echo "Processing: $filename"
        
        # Run whisper transcription with output directory
        if [ "$QUIET" = true ]; then
            # Suppress whisper output
            if whisper "$file" \
                --model "$MODEL" \
                --language "$LANGUAGE" \
                --output_dir "$DIRECTORY" \
                --output_format "$WHISPER_FORMAT" > /dev/null 2>&1; then
                ((processed++))
                echo "✓ Successfully transcribed: $filename (format: $FORMAT)"
            else
                ((failed++))
                echo "✗ Failed to transcribe: $filename"
            fi
        else
            # Show whisper output
            if whisper "$file" \
                --model "$MODEL" \
                --language "$LANGUAGE" \
                --output_dir "$DIRECTORY" \
                --output_format "$WHISPER_FORMAT"; then
                ((processed++))
                echo "✓ Successfully transcribed: $filename (format: $FORMAT)"
            else
                ((failed++))
                echo "✗ Failed to transcribe: $filename"
            fi
        fi
        echo "----------------------------------------"
    done
done

# Summary
echo "Transcription complete!"
echo "Files processed: $processed"
echo "Files failed: $failed"

if [ $processed -eq 0 ]; then
    echo "Warning: No supported audio/video files found in the directory"
fi