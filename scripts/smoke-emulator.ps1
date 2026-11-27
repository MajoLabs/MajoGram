param(
    [Parameter(Mandatory=$true)][string]$Apk,
    [string]$Serial = 'emulator-5554',
    [string]$ExpectedAvd = 'MajoGram_API36'
)
$ErrorActionPreference = 'Stop'
$sdk = if ($env:ANDROID_HOME) { $env:ANDROID_HOME } else { Join-Path $env:LOCALAPPDATA 'Android\Sdk' }
$adb = Join-Path $sdk 'platform-tools\adb.exe'
$aapt = Join-Path $sdk 'build-tools\36.0.0\aapt.exe'
$apkPath = (Resolve-Path -LiteralPath $Apk).Path
function Invoke-Adb {
    $output = & $adb -s $Serial @args
    if ($LASTEXITCODE -ne 0) { throw "ADB failed: $($args[0])" }
    $output
}
if ($Serial -notmatch '^emulator-\d+$') { throw 'Only the dedicated emulator is allowed.' }
$avd = @(Invoke-Adb emu avd name)[0].Trim()
if ($avd -ne $ExpectedAvd) { throw "Unexpected AVD: $avd" }
if ((Invoke-Adb shell getprop sys.boot_completed).Trim() -ne '1') { throw 'Android has not finished booting.' }
$badging = & $aapt dump badging $apkPath
if ($LASTEXITCODE -ne 0) { throw 'Cannot read APK metadata.' }
$pkgLine = $badging | Where-Object { $_ -match '^package:' } | Select-Object -First 1
if ($pkgLine -notmatch "name='([^']+)'") { throw 'Missing package identifier.' }
$pkg = $Matches[1]
if ($pkg -notmatch '^(org\.telegram\.messenger\.web|com\.majolabs\.majogram(\.(web|beta|debug|dev))*)$') { throw "Unexpected APK package: $pkg" }
Write-Host "AVD: $avd | Package: $pkg"
Get-FileHash -Algorithm SHA256 -LiteralPath $apkPath
$install = Invoke-Adb install -r $apkPath
$install
if (($install -join ' ') -notmatch 'Success') { throw 'APK installation did not report Success.' }
$resolved = Invoke-Adb shell cmd package resolve-activity --brief -a android.intent.action.MAIN -c android.intent.category.LAUNCHER -p $pkg
$component = $resolved | Where-Object { $_.Trim().StartsWith("$pkg/") } | Select-Object -Last 1
if (-not $component) { throw 'No launcher component resolved by Android.' }
Write-Host "Launcher: $component"
$launch = Invoke-Adb shell am start -W -n $component.Trim()
$launch
if (($launch -join ' ') -notmatch 'Status:\s*ok') { throw 'Activity did not report a successful start.' }
Start-Sleep -Seconds 5
$appPid = (Invoke-Adb shell pidof $pkg) -join ' '
if ([string]::IsNullOrWhiteSpace($appPid)) { throw 'Application process not running.' }
Write-Host "Running PID: $appPid"
$root = Split-Path -Parent $PSScriptRoot
$dir = Join-Path $root ".gradle\smoke-tests\$(Get-Date -Format 'yyyyMMdd-HHmmss')"
New-Item -ItemType Directory -Force $dir | Out-Null
$remote = '/sdcard/majogram-smoke.png'
Invoke-Adb shell screencap -p $remote
Invoke-Adb pull $remote (Join-Path $dir 'screen.png')
Invoke-Adb shell rm $remote
$crash = @(Invoke-Adb logcat -d -t 400 -b crash)
[IO.File]::WriteAllLines((Join-Path $dir 'crash.log'), [string[]]$crash)
Write-Host "Crash buffer lines: $($crash.Count)"
Invoke-Adb shell dumpsys activity activities | Select-String 'mResumedActivity|topResumedActivity' | ForEach-Object Line
Write-Host "Evidence: $dir"
Write-Host 'Smoke test: launch and process checks passed. Review screenshot and crash log separately.'
