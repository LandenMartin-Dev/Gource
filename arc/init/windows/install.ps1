$ErrorActionPreference = "Stop"

if (Get-Command winget -ErrorAction SilentlyContinue) {
    winget install --id Git.Git -e --accept-source-agreements --accept-package-agreements
    winget install --id Gyan.FFmpeg -e --accept-source-agreements --accept-package-agreements
    winget install --id Python.Python.3.12 -e --accept-source-agreements --accept-package-agreements
    winget install --id acaudwell.Gource -e --accept-source-agreements --accept-package-agreements

} elseif (Get-Command choco -ErrorAction SilentlyContinue) {
    choco install git gource ffmpeg python -y
    
} else {
    Write-Error "[ERROR] Winget nor choco was found. Install Git, Gource, FFmpeg, and Python3 manually!"
    exit 1

}


python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install --upgrade pip
pip install -r arc/init/python/requirements.txt