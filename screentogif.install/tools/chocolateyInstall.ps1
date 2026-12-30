$ErrorActionPreference = 'Stop'

$softwareName = 'ScreenToGif'
$version = '2.43.4'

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

  checksum       = '248DC2FDCA5D466D49866CADC753BB75815B47FDABEBEC7CDE8C4CF905616FBA'
  checksumType   = 'sha256'
  checksum64     = '6FDC54AD452ABFE70EF70EA2D87EB69698CDEE42EE48669BE3027B3EB0871276'
  checksumType64 = 'sha256'

  silentArgs     = '/qn'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs