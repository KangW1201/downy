# Installs the latest Downy for the current user. Run it from PowerShell:
#   irm https://konik-yt.github.io/downy/install.ps1 | iex
# It downloads the setup exe from the latest GitHub release, checks its SHA-512 against the
# release's latest.yml, installs it silently, adds yt-dlp, ffmpeg and Deno with winget when
# they are missing, and starts Downy.
# Everything is in a function, so a download that was cut off runs nothing.
function Install-Downy {
  $ErrorActionPreference = "Stop"
  $ProgressPreference = "SilentlyContinue" # the progress bar slows Windows PowerShell downloads down a lot

  if ($env:OS -ne "Windows_NT") { throw "Downy only runs on Windows." }
  if (Get-Process -Name Downy -ErrorAction SilentlyContinue) {
    throw "Downy is running. Quit it from its tray icon first, then run this again. Installed copies also update themselves."
  }
  [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

  $releases = "https://github.com/konik-yt/downy/releases"
  $dir = Join-Path ([IO.Path]::GetTempPath()) ("downy-" + [Guid]::NewGuid())
  New-Item -ItemType Directory -Path $dir | Out-Null
  try {
    $feed = Join-Path $dir "latest.yml"
    Invoke-WebRequest "$releases/latest/download/latest.yml" -OutFile $feed -UseBasicParsing
    $yml = [IO.File]::ReadAllText($feed)
    if ($yml -notmatch '(?m)^version:\s*(\d+\.\d+\.\d+)\s*$') { throw "Could not read the version from latest.yml." }
    $version = $Matches[1]
    if ($yml -notmatch '(?m)^sha512:\s*(\S+)\s*$') { throw "Could not read the checksum from latest.yml." }
    $expected = $Matches[1]

    Write-Host "Downloading Downy $version"
    $setup = Join-Path $dir "Downy-Setup-$version.exe"
    Invoke-WebRequest "$releases/download/v$version/Downy-Setup-$version.exe" -OutFile $setup -UseBasicParsing

    $sha = [Security.Cryptography.SHA512]::Create()
    $stream = [IO.File]::OpenRead($setup)
    try { $actual = [Convert]::ToBase64String($sha.ComputeHash($stream)) } finally { $stream.Dispose(); $sha.Dispose() }
    if ($actual -cne $expected) { throw "The checksum of the download does not match the release. Nothing was installed." }

    Write-Host "Installing"
    $run = Start-Process -FilePath $setup -ArgumentList "/S" -Wait -PassThru
    if ($run.ExitCode -ne 0) { throw "The installer stopped with code $($run.ExitCode)." }
  } finally {
    Remove-Item $dir -Recurse -Force -ErrorAction SilentlyContinue
  }

  $entry = Get-ItemProperty "HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*", "HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*" -ErrorAction SilentlyContinue |
    Where-Object { $_.PSObject.Properties["DisplayName"] -and $_.DisplayName -like "Downy*" -and $_.PSObject.Properties["DisplayIcon"] } |
    Select-Object -First 1
  $exe = if ($entry) { ($entry.DisplayIcon -replace ',-?\d+$', '').Trim('"') }
  if (-not $exe -or -not (Test-Path -LiteralPath $exe)) { throw "The installer finished, but Downy.exe was not found." }

  # Downy's welcome screen offers the same tools, so a failure here does not stop the install.
  $winget = Get-Command winget -ErrorAction SilentlyContinue
  $tools = @(
    @{ Id = "yt-dlp.yt-dlp"; Names = @("yt-dlp") },
    @{ Id = "Gyan.FFmpeg"; Names = @("ffmpeg") },
    @{ Id = "DenoLand.Deno"; Names = @("deno", "node") }
  )
  foreach ($tool in $tools) {
    if (Get-Command $tool.Names -CommandType Application -ErrorAction SilentlyContinue) { continue }
    if (-not $winget) {
      Write-Warning "winget is missing, so $($tool.Id) was not installed. Downy needs it for videos."
      continue
    }
    Write-Host "Installing $($tool.Id)"
    try {
      & winget install --id $tool.Id --exact --silent --accept-source-agreements --accept-package-agreements --disable-interactivity | Out-Null
      # -1978335189 means it is already installed and current.
      if ($LASTEXITCODE -ne 0 -and $LASTEXITCODE -ne -1978335189) { throw "winget stopped with code $LASTEXITCODE" }
    } catch {
      Write-Warning "$($tool.Id) was not installed: $($_.Exception.Message). Downy's welcome screen can try again."
    }
  }

  Start-Process -FilePath $exe
  Write-Host "Downy $version is installed. Its welcome screen shows how to add the Chrome extension."
}

Install-Downy
