set -euo pipefail

if command -v apt-get >/dev/null 2>&1; then
    # Debian, Ubuntu, Mint, etc.
    sudo apt-get update -y
    sudo apt-get install -y git gource ffmpeg python3 python3-pip python3-venv

elif command -v dnf >/dev/null 2>&1; then
    # Fedora, RHEL, AlmaLinux, Rocky, etc
    # Note: ffmpeg and gource may require EPEL / RPM Fusion repos enabled first
    sudo dnf install -y git gource ffmpeg python3 python3-pip

elif command -v pacman >/dev/null 2>&1; then
    # Arch Linux (why do you need to be different)
    sudo pacman -Syu --noconfirm git gource ffmpeg python python-pip

else
    echo "[ERROR] Unsupported package manager. Install Git, Gource, FFmpeg, and Python3 manually!"
    exit 1

fi

python3 -m venv .venv
source .venv/bin/activate
pip install --upgrade pip
pip install -r arc/init/python/requirements.txt