$ErrorActionPreference = 'Stop'
# the build fills in the version and the checksum of the zip
$version  = '__VERSION__'
$checksum = '__SHA256__'
$name     = "supernova-search-$version-setup"
$work     = Join-Path $env:TEMP "chocolatey\supernova-search\$version"

# the download is a zip with the Setup inside
Install-ChocolateyZipPackage -PackageName $env:ChocolateyPackageName `
  -Url "https://radst.net/download/$name.zip" -UnzipLocation $work `
  -Checksum $checksum -ChecksumType 'sha256'

Install-ChocolateyInstallPackage -PackageName $env:ChocolateyPackageName -FileType 'exe' `
  -File (Join-Path $work "$name.exe") `
  -SilentArgs '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /NOLAUNCH=1' -ValidExitCodes @(0)

Remove-Item $work -Recurse -Force -ErrorAction SilentlyContinue
