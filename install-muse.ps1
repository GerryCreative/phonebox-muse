# Instala a Muse animada dentro de PhoneBox (widget Pet)
$dir="$env:APPDATA\PhoneBox\pets"
New-Item -ItemType Directory -Force $dir | Out-Null
Invoke-WebRequest 'https://raw.githubusercontent.com/GerryCreative/phonebox-muse/main/muse-pet.zip' -OutFile "$env:TEMP\muse-pet.zip"
Expand-Archive "$env:TEMP\muse-pet.zip" -DestinationPath $dir -Force
Write-Host 'Muse instalada en PhoneBox. En el editor agrega el widget Pet y en Character escribe: muse' -ForegroundColor Green
Start-Process 'http://127.0.0.1:8765/'
