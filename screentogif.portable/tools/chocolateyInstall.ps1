$tools = Split-Path $MyInvocation.MyCommand.Definition
$content = Join-Path (Split-Path $tools) 'content'
$shortcut = Join-Path ([System.Environment]::GetFolderPath('CommonPrograms')) 'ScreenToGif.lnk'
$exe = Join-Path $content 'ScreenToGif.exe'
$version = '2.42.1'

Install-ChocolateyZipPackage `
    -PackageName 'screentogif' `
    -Url "https://github.com/NickeManarin/ScreenToGif/releases/download/${version}/ScreenToGif.${version}.Portable.x86.zip" `
    -Url64bit "https://github.com/NickeManarin/ScreenToGif/releases/download/${version}/ScreenToGif.${version}.Portable.x64.zip" `
    -Checksum '921D17F71D1BA1102ABC372EFEBD21359307401EBDB47046A701A3B20DA755B2' `
    -Checksum64 'C6AECCCC3E979CD2DB6B5548969B46BA4CCABFB0F367DE213F0C49A606A640C3' `
    -ChecksumType 'SHA256' `
    -ChecksumType64 'SHA256' `
    -UnzipLocation $content

Install-ChocolateyShortcut `
    -ShortcutFilePath $shortcut `
    -TargetPath $exe