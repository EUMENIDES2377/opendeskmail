param(
    [string]$DesktopFolder = [Environment]::GetFolderPath('DesktopDirectory')
)

$ErrorActionPreference = 'Stop'
$packageRoot = $PSScriptRoot
$launchPath = Join-Path $packageRoot 'launch.bat'
if (-not (Test-Path -LiteralPath $DesktopFolder -PathType Container)) {
    throw 'Windows desktop folder is unavailable.'
}
if (-not (Test-Path -LiteralPath $launchPath -PathType Leaf)) {
    throw 'launch.bat was not found in the installation folder.'
}

$shellObject = New-Object -ComObject WScript.Shell
$shortcutName = 'OpenDesk Mail'
$shortcutPath = Join-Path $DesktopFolder ($shortcutName + '.lnk')
$number = 2
while (Test-Path -LiteralPath $shortcutPath) {
    if (Test-Path -LiteralPath $shortcutPath -PathType Leaf) {
        $existingLink = $shellObject.CreateShortcut($shortcutPath)
        if ($existingLink.TargetPath -eq $launchPath) {
            break
        }
    }
    $shortcutPath = Join-Path $DesktopFolder ($shortcutName + ' ' + $number + '.lnk')
    $number++
}
$link = $shellObject.CreateShortcut($shortcutPath)
$link.TargetPath = $launchPath
$link.WorkingDirectory = $packageRoot
$link.Description = 'Open OpenDesk Mail'
$link.Save()
Write-Output "Desktop shortcut ready: $shortcutPath"
