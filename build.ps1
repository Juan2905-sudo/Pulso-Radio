
param([switch]$Test,[switch]$Package)
$ErrorActionPreference='Stop'
if([Environment]::OSVersion.Platform -ne [PlatformID]::Win32NT){throw 'This project builds on Windows.'}
$compiler=Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319\csc.exe'
if(-not(Test-Path -LiteralPath $compiler)){throw 'The .NET Framework 4.x compiler was not found.'}
$dist=Join-Path $PSScriptRoot 'dist'
if(-not(Test-Path -LiteralPath $dist)){New-Item -Path $dist -ItemType Directory | Out-Null}
Push-Location -LiteralPath $PSScriptRoot
try{
 $main=Join-Path $dist 'PulsoRadio.exe'
 $common=@('/nologo','/codepage:65001','/platform:x64','/optimize+','/reference:System.Drawing.dll','/reference:System.Windows.Forms.dll','/reference:System.Web.Extensions.dll','/resource:src\Media.ps1,Pulso.Media','src\Pulso.cs')
 & $compiler /target:winexe "/out:$main" @common
 if($LASTEXITCODE -ne 0){throw "Build failed ($LASTEXITCODE)"}
 if($Test){
  $tests=Join-Path $dist 'PulsoRadio.Tests.exe'
  & $compiler /target:exe "/out:$tests" @common
  if($LASTEXITCODE -ne 0){throw "Test build failed ($LASTEXITCODE)"}
  & $tests --lyrics-test
  if($LASTEXITCODE -ne 0){throw "Lyrics test failed ($LASTEXITCODE)"}
 }
 if($Package){
  $zip=Join-Path $dist 'Pulso-Radio-v0.1.0-Windows-x64.zip'
  Compress-Archive -LiteralPath @($main,(Join-Path $PSScriptRoot 'INICIO-RAPIDO.txt')) -DestinationPath $zip -Force
  $hash=(Get-FileHash -Algorithm SHA256 -LiteralPath $zip).Hash.ToLowerInvariant()
  "$hash  $([IO.Path]::GetFileName($zip))" | Set-Content -LiteralPath (Join-Path $dist 'SHA256SUMS.txt') -Encoding ascii
 }
 Write-Output $main
}finally{Pop-Location}
