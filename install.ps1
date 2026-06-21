<#
.SYNOPSIS
    Windows installation script for the ohbotWin Python library.

.DESCRIPTION
    Verifies that a Python 3 interpreter and pip are available, then installs
    the ohbotWin package and its dependencies (pyserial, comtypes, lxml) from
    this local repository.

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\install.ps1
#>

$ErrorActionPreference = 'Stop'

Write-Host ""
Write-Host "=== ohbotWin installer ===" -ForegroundColor Cyan
Write-Host ""

# --- Locate a Python interpreter --------------------------------------------
$python = $null
if (Get-Command py -ErrorAction SilentlyContinue) {
    $python = @('py', '-3')
}
elseif (Get-Command python -ErrorAction SilentlyContinue) {
    $python = @('python')
}

if (-not $python) {
    Write-Host "[ERROR] Python was not found on your PATH." -ForegroundColor Red
    Write-Host "        Install Python 3 from https://www.python.org/downloads/"
    Write-Host '        and tick "Add Python to PATH" during installation.'
    exit 1
}

$pyExe = $python[0]
$pyArgs = @($python[1..($python.Length - 1)])

Write-Host "Using Python: $($python -join ' ')"
& $pyExe @pyArgs --version
Write-Host ""

# --- Make sure pip is available ---------------------------------------------
& $pyExe @pyArgs -m pip --version *> $null
if ($LASTEXITCODE -ne 0) {
    Write-Host "pip not found, attempting to bootstrap it..."
    & $pyExe @pyArgs -m ensurepip --upgrade
    if ($LASTEXITCODE -ne 0) {
        Write-Host "[ERROR] Could not set up pip. Please install pip and try again." -ForegroundColor Red
        exit 1
    }
}

# --- Upgrade pip then install this package ----------------------------------
Write-Host "Upgrading pip..."
& $pyExe @pyArgs -m pip install --upgrade pip

Write-Host ""
Write-Host "Installing ohbotWin and dependencies (pyserial, comtypes, lxml)..."
$repoRoot = $PSScriptRoot
& $pyExe @pyArgs -m pip install --upgrade $repoRoot
if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "[ERROR] Installation failed. See the messages above for details." -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "=== Installation complete ===" -ForegroundColor Green
Write-Host 'You can now "import ohbotWin" in your Python programs.'
Write-Host "See the examples folder to get started."
Write-Host ""
