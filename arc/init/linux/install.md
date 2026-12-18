# Linux Setup

Tested on Ubuntu/Debian. If you're on Fedora or Arch, swap the `apt` commands for `dnf` or `pacman`.

## Dependencies
- `git`
- `gource`
- `ffmpeg` (only needed if you're exporting to video)
- `python3` + `pip` + `venv`

## Install
Run the script from the repo root:

```bash
chmod +x arc/init/linux/install.sh
./arc/init/linux/install.sh