$ErrorActionPreference = 'Stop'

$softwareName = 'ScreenToGif'
$version = '2.42.1'

if ($version -eq (Get-UninstallRegistryKey "$softwareName").DisplayVersion) {
  Write-Host "ScreenToGif $version is already installed."
  return
}

#(Get-WMIObject win32_operatingsystem).OSArchitecture
#Should I shim this?
#https://docs.chocolatey.org/en-us/features/shim
#https://docs.chocolatey.org/en-us/create/functions/install-binfile
#https://docs.chocolatey.org/en-us/create/functions/uninstall-binfile

$packageArgs = @{
  packageName    = 'screentogif.install'
  fileType       = 'msi'
  url            = "https://github.com/NickeManarin/ScreenToGif/releases/download/${version}/ScreenToGif.${version}.Setup.x86.msi"
  url64bit       = "https://github.com/NickeManarin/ScreenToGif/releases/download/${version}/ScreenToGif.${version}.Setup.x64.msi"

  softwareName   = "$softwareName"

  checksum       = '65EBF3EB49C69FF86E959683E494C2C54EAD935B4384796CAE55A4BF6527B9E9'
  checksumType   = 'sha256'
  checksum64     = 'FA797B79E6981D607E5E6E2301A66A9871734357C9F5BFAD00391531981D2340'
  checksumType64 = 'sha256'

  silentArgs     = '/qn'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs