#!/usr/bin/env python3
"""Assemble terminal MP4 clips and TTS voiceover audio into a 1080p YouTube MP4."""
import argparse
import subprocess
from pathlib import Path


def assemble(video_clip: Path, audio_track: Path, output_mp4: Path) -> None:
    cmd = [
        "ffmpeg", "-y",
        "-i", str(video_clip),
        "-i", str(audio_track),
        "-c:v", "libx264", "-preset", "medium", "-crf", "18",
        "-pix_fmt", "yuv420p",
        "-c:a", "aac", "-b:a", "192k",
        "-shortest",
        str(output_mp4),
    ]
    print("Running:", " ".join(cmd))
    subprocess.run(cmd, check=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="Stitch recorded screen clip + voiceover audio.")
    parser.add_argument("--video", required=True, type=Path)
    parser.add_argument("--audio", required=True, type=Path)
    parser.add_argument("--out", required=True, type=Path)
    args = parser.parse_args()
    assemble(args.video, args.audio, args.out)
