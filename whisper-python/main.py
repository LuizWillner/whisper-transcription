import whisper
from whisper.utils import get_writer
import os
from pathlib import Path


def transcribe_audio(file_path, model_size="base", language="English"):
    # Load the Whisper model
    model = whisper.load_model(model_size)
    
    # Transcribe the audio file
    result = model.transcribe(file_path, language=language.lower() if language != "English" else "en")
    
    return result


def process_file(file_path, model_size, language, output_format="srt"):
    """Process a single audio file and generate output in specified format(s)"""
    print(f"Processing: {file_path}")
    
    try:
        result = transcribe_audio(file_path, model_size, language)
        
        # Get the directory and filename without extension
        file_path_obj = Path(file_path)
        output_dir = file_path_obj.parent
        
        # Determine which formats to generate
        formats = []
        if output_format == "both":
            formats = ["srt", "txt"]
        else:
            formats = [output_format]
        
        # Generate output files for each format
        for fmt in formats:
            writer = get_writer(fmt, str(output_dir))
            writer(result, file_path_obj.stem)
            output_path = output_dir / f"{file_path_obj.stem}.{fmt}"
            print(f"✓ Transcription saved to: {output_path}")
        
        return True
    except Exception as e:
        print(f"✗ Error processing {file_path}: {str(e)}")
        return False


def main():
    path = input("Enter the path to the file or directory:\n>> ")
    model_size = input("Enter the model size\n(tiny, tiny.en, base, base.en, small, small.en, medium, medium.en, large, turbo):\n>> ")
    language = input("Enter the language (default is English):\n>> ") or "English"
    output_format = input("Enter output format (srt, txt, both) [default: srt]:\n>> ").lower() or "srt"
    
    # Validate output format
    valid_formats = ["srt", "txt", "both"]
    if output_format not in valid_formats:
        print(f"Invalid format. Please choose from: {', '.join(valid_formats)}")
        return
    
    # Common audio/video file extensions
    audio_extensions = {'.mp3', '.wav', '.m4a', '.flac', '.ogg', '.aac', '.wma', 
                       '.mp4', '.mkv', '.avi', '.mov', '.webm'}
    
    path_obj = Path(path)
    
    if path_obj.is_file():
        # Process single file
        process_file(path, model_size, language, output_format)
    elif path_obj.is_dir():
        # Process all audio files in directory
        audio_files = [f for f in path_obj.iterdir() 
                      if f.is_file() and f.suffix.lower() in audio_extensions]
        
        if not audio_files:
            print("No audio files found in the directory.")
            return
        
        print(f"\nFound {len(audio_files)} audio file(s)")
        print(f"Output format: {output_format}")
        
        success_count = 0
        for audio_file in audio_files:
            if process_file(str(audio_file), model_size, language, output_format):
                success_count += 1
        
        print(f"\n=== Summary ===")
        print(f"Successfully processed: {success_count}/{len(audio_files)} files")
    else:
        print("Invalid path. Please provide a valid file or directory path.")


if __name__ == "__main__":
    main()