$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = 'https://github.com/tiyinet/kantu/releases/download/v0.1.0/AiKantu_Setup_0.1.0.exe'
  checksum64     = '7679123F0CE5609006EAFD6AA16D2D9C3ADF7529F8DD74E172E11207CD43633C'
  checksumType64 = 'sha256'
  # The installer is a custom per-user setup (no admin rights required).
  # --install runs headless; --no-shortcut / --no-desktop keep the machine clean.
  silentArgs     = '--install --no-shortcut --no-desktop'
  validExitCodes = @(0, 3010, 1641)
  softwareName   = 'AI*'
}

Install-ChocolateyPackage @packageArgs
