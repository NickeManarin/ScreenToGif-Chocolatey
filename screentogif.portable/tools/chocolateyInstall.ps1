$tools = Split-Path $MyInvocation.MyCommand.Definition
$content = Join-Path (Split-Path $tools) 'content'
$shortcut = Join-Path ([System.Environment]::GetFolderPath('CommonPrograms')) 'ScreenToGif.lnk'
$exe = Join-Path $content 'ScreenToGif.exe'

Install-ChocolateyZipPackage `
    -PackageName 'screentogif' `
    -Url 'https://github.com/NickeManarin/ScreenToGif/releases/download/2.43.4/ScreenToGif.2.43.4.Portable.x86.zip' `
    -Url64bit  'https://github.com/NickeManarin/ScreenToGif/releases/download/2.43.4/ScreenToGif.2.43.4.Portable.x64.zip' `
    -Checksum 'BB77F8B3EAEA1277A6C4CAFC06B75C8C9F2CBDCE1324DEDE0B8AFF8E94F0FF9B' `
    -Checksum64 '4681FA7C0B6DF37C63D663E79B9A83C7661DA02EA977D8C63E84B75D42E3B06D' `
    -ChecksumType 'SHA256' `
    -ChecksumType64 'SHA256' `
    -UnzipLocation $content

Install-ChocolateyShortcut `
    -ShortcutFilePath $shortcut `
    -TargetPath $exe