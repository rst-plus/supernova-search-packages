# Supernova Search packages

Package files for [Supernova Search](https://radst.net), a free file search tool for Windows by Rad Software Team.

This repository holds only the package definitions. The program itself is freeware; its source code is not published.

## Install

```powershell
winget install RadSoftwareTeam.SupernovaSearch
```

```powershell
choco install supernova-search
```

Or download the setup from https://radst.net.

## Contents

- `chocolatey/` the Chocolatey package (`supernova-search.nuspec` and `tools/chocolateyinstall.ps1`). The version and checksum placeholders are filled in when the package is built.
- `winget/` the winget manifests, as submitted to [microsoft/winget-pkgs](https://github.com/microsoft/winget-pkgs).

## Problems

Found a bug in Supernova Search or in one of the packages? Open an [issue](https://github.com/rst-plus/supernova-search-packages/issues), or write to support@radst.net.
