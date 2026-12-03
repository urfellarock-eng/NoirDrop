$ErrorActionPreference = "Stop"
$bin = "$env:APPDATA\NoirDrop\bin"; $tmp = "$env:TEMP\noirdrop-setup"
New-Item -ItemType Directory -Force $bin, $tmp | Out-Null
Invoke-WebRequest https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp.exe -OutFile "$bin\yt-dlp.exe"
Invoke-WebRequest https://github.com/denoland/deno/releases/latest/download/deno-x86_64-pc-windows-msvc.zip -OutFile "$tmp\deno.zip"
Expand-Archive "$tmp\deno.zip" $bin -Force
Invoke-WebRequest https://github.com/yt-dlp/FFmpeg-Builds/releases/latest/download/ffmpeg-master-latest-win64-gpl.zip -OutFile "$tmp\ffmpeg.zip"
Expand-Archive "$tmp\ffmpeg.zip" $tmp -Force
Get-ChildItem $tmp -Recurse -Include ffmpeg.exe, ffprobe.exe | Copy-Item -Destination $bin -Force
Write-Host "Outils installes dans $bin"
