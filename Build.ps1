#Requires -Version 5.1
<#
.SYNOPSIS
    sekvDatoveTypy - kompilace PDF na Windows.

.DESCRIPTION
    Zkompiluje vyukove dokumenty, Beamer prezentace a zadani
    pomoci latexmk + XeLaTeX.

    Vyzaduje MiKTeX nebo TeX Live pro Windows:
      MiKTeX:   winget install MiKTeX.MiKTeX
                nebo https://miktex.org/download
      TeX Live: https://tug.org/texlive/windows.html

.PARAMETER Target
    Co zkompilovat / provest (vychozi: all).
    Platne hodnoty:
      all                     -- vsechny lekce
      listy                   -- vse pro lekci o listech
      retezce                 -- vse pro lekci o retezci
      listy-dokument          -- jen vyukovy text (listy)
      listy-prezentace        -- jen Beamer prezentace (listy)
      listy-zadani            -- jen zadani (listy)
      retezce-dokument        -- jen vyukovy text (retezce)
      retezce-prezentace      -- jen Beamer prezentace (retezce)
      retezce-zadani          -- jen zadani (retezce)
      python                  -- spusti demonstracni skripty

.PARAMETER Clean
    Smaze pomocne soubory (zachova PDF).

.PARAMETER DistClean
    Smaze vse vcetne PDF.

.EXAMPLE
    .\Build.ps1                      # vse
    .\Build.ps1 retezce              # jen lekce o retezci
    .\Build.ps1 retezce-dokument     # jen vyukovy text retezce
    .\Build.ps1 python               # spusti demonstrace
    .\Build.ps1 -Clean
    .\Build.ps1 -DistClean
#>

[CmdletBinding()]
param(
    [Parameter(Position = 0)]
    [ValidateSet("all",
                 "listy", "listy-dokument", "listy-prezentace", "listy-zadani",
                 "retezce", "retezce-dokument", "retezce-prezentace", "retezce-zadani",
                 "python")]
    [string]$Target = "all",

    [switch]$Clean,
    [switch]$DistClean
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Continue"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding           = [System.Text.Encoding]::UTF8

$Root = $PSScriptRoot

# Perl z Git for Windows (potrebny pro latexmk)
if (-not (Get-Command perl -ErrorAction SilentlyContinue)) {
    $git = Get-Command git -ErrorAction SilentlyContinue
    if ($git) {
        $gitRoot = Split-Path (Split-Path $git.Source -Parent) -Parent
        $perlDir = Join-Path $gitRoot "usr\bin"
        if (Test-Path (Join-Path $perlDir "perl.exe")) {
            $env:PATH = "$perlDir;$env:PATH"
            Write-Host "[info] Perl pridan z Git for Windows: $perlDir" -ForegroundColor DarkGray
        }
    }
}

# =============================================================
$AllListy   = @("listy\dokument\dokument.tex",
                "listy\prezentace\prezentace.tex",
                "listy\zadani\zadani.tex")
$AllRetezce = @("retezce\dokument\dokument.tex",
                "retezce\prezentace\prezentace.tex",
                "retezce\zadani\zadani.tex")

$TargetMap = [ordered]@{
    "all"                = $AllListy + $AllRetezce
    "listy"              = $AllListy
    "listy-dokument"     = @("listy\dokument\dokument.tex")
    "listy-prezentace"   = @("listy\prezentace\prezentace.tex")
    "listy-zadani"       = @("listy\zadani\zadani.tex")
    "retezce"            = $AllRetezce
    "retezce-dokument"   = @("retezce\dokument\dokument.tex")
    "retezce-prezentace" = @("retezce\prezentace\prezentace.tex")
    "retezce-zadani"     = @("retezce\zadani\zadani.tex")
    "python"             = @()
}

# =============================================================
function Test-LatexPrerequisites {
    $missing = @()
    if (-not (Get-Command latexmk -ErrorAction SilentlyContinue)) { $missing += "latexmk" }
    if (-not (Get-Command xelatex -ErrorAction SilentlyContinue)) { $missing += "xelatex" }
    if ($missing.Count -gt 0) {
        Write-Host ""
        Write-Host "CHYBA: Chybi programy: $($missing -join ', ')" -ForegroundColor Red
        Write-Host "Instalace MiKTeX:   winget install MiKTeX.MiKTeX" -ForegroundColor Yellow
        Write-Host "Instalace TeX Live: https://tug.org/texlive/windows.html" -ForegroundColor Yellow
        Write-Host ""
        exit 1
    }
}

function Invoke-Latexmk {
    param([string]$RelPath)
    $fullPath = Join-Path $Root $RelPath
    $label    = $RelPath -replace '\\', '/'
    if (-not (Test-Path $fullPath)) {
        Write-Host "  [SKIP] $label (soubor nenalezen)" -ForegroundColor DarkYellow
        return $true
    }
    Write-Host "  -> $label" -ForegroundColor Cyan
    Push-Location $Root
    try {
        & latexmk `
            -pdf `
            "-pdflatex=xelatex %O %S" `
            -interaction=nonstopmode `
            -halt-on-error `
            -cd `
            $fullPath
        $exitCode = $LASTEXITCODE
    } finally { Pop-Location }
    # latexmk vraci 0 i pri nekterych chybach -- overime take existenci PDF
    $pdfPath = [System.IO.Path]::ChangeExtension($fullPath, ".pdf")
    $logPath = [System.IO.Path]::ChangeExtension($fullPath, ".log")
    $failed  = ($exitCode -ne 0) -or (-not (Test-Path $pdfPath))
    if ($failed) {
        Write-Host "  [CHYBA] $label" -ForegroundColor Red
        if (Test-Path $logPath) {
            Write-Host "  --- posledni radky logu ---" -ForegroundColor DarkGray
            Get-Content $logPath | Select-Object -Last 20 |
                ForEach-Object { Write-Host "    $_" -ForegroundColor DarkRed }
        }
        return $false
    }
    $pdfSize = "{0:N0} KB" -f (([System.IO.FileInfo]$pdfPath).Length / 1KB)
    Write-Host "  [OK] $label  ($pdfSize)" -ForegroundColor Green
    return $true
}

function Invoke-Python {
    $sysPy = Get-Command python -ErrorAction SilentlyContinue
    if (-not $sysPy) { $sysPy = Get-Command python3 -ErrorAction SilentlyContinue }
    if (-not $sysPy) { Write-Host "CHYBA: Python neni v PATH." -ForegroundColor Red; exit 1 }
    $scripts = @("python\listy.py", "python\retezce.py")
    $ok = $true
    foreach ($script in $scripts) {
        $fullScript = Join-Path $Root $script
        if (-not (Test-Path $fullScript)) {
            Write-Host "  [SKIP] $script" -ForegroundColor DarkYellow
            continue
        }
        Write-Host "  -> $script" -ForegroundColor Cyan
        Push-Location $Root
        try { & $sysPy.Source $fullScript; $exitCode = $LASTEXITCODE }
        finally { Pop-Location }
        if ($exitCode -ne 0) {
            Write-Host "  [CHYBA] $script (exit $exitCode)" -ForegroundColor Red
            $ok = $false
        } else {
            Write-Host "  [OK] $script" -ForegroundColor Green
        }
    }
    return $ok
}

$CleanPatterns = @(
    "*.aux","*.log","*.out","*.toc","*.bbl","*.blg","*.bcf","*.run.xml",
    "*.fls","*.fdb_latexmk","*.synctex.gz","*.xdv","*.nav","*.snm","*.vrb",
    "*.lof","*.lot","*.lol","*-SAVE-ERROR"
)

function Invoke-Clean {
    param([switch]$IncludePdf)
    Write-Host "Mazu pomocne soubory..." -ForegroundColor Yellow
    $count = 0
    foreach ($pattern in $CleanPatterns) {
        Get-ChildItem -Path $Root -Filter $pattern -Recurse -ErrorAction SilentlyContinue |
            Where-Object { $_.FullName -notlike "*\.git\*" } |
            ForEach-Object { Remove-Item $_.FullName -Force; $count++ }
    }
    if ($IncludePdf) {
        Write-Host "Mazu PDF soubory..." -ForegroundColor Yellow
        Get-ChildItem -Path $Root -Filter "*.pdf" -Recurse -ErrorAction SilentlyContinue |
            Where-Object { $_.FullName -notlike "*\.git\*" } |
            ForEach-Object { Remove-Item $_.FullName -Force; $count++ }
    }
    Write-Host "Hotovo. Smazano $count souboru." -ForegroundColor Green
}

# =============================================================
if ($DistClean) { Invoke-Clean -IncludePdf; exit 0 }
if ($Clean)     { Invoke-Clean; exit 0 }

if ($Target -eq "python") {
    Write-Host ""
    Write-Host "sekvDatoveTypy -- demonstrace Python" -ForegroundColor White
    Write-Host ("-" * 44) -ForegroundColor DarkGray
    Write-Host ""
    $ok = Invoke-Python
    Write-Host ""
    if (-not $ok) { exit 1 }
    exit 0
}

Test-LatexPrerequisites
$filesToBuild = $TargetMap[$Target]
$total  = $filesToBuild.Count
$ok     = 0
$failed = [System.Collections.Generic.List[string]]::new()

Write-Host ""
Write-Host "sekvDatoveTypy -- sestaveni: $Target  ($total souboru)" -ForegroundColor White
Write-Host ("-" * 55) -ForegroundColor DarkGray
Write-Host ""

$stopwatch = [System.Diagnostics.Stopwatch]::StartNew()
foreach ($file in $filesToBuild) {
    if (Invoke-Latexmk $file) { $ok++ } else { $failed.Add($file) }
    Write-Host ""
}
$stopwatch.Stop()
$elapsed = "{0:mm\:ss}" -f $stopwatch.Elapsed

Write-Host ("-" * 55) -ForegroundColor DarkGray
if ($failed.Count -eq 0) {
    Write-Host "Vse zkompilovano: $ok/$total PDF  (${elapsed})" -ForegroundColor Green
} else {
    Write-Host "Zkompilovano: $ok/$total  (${elapsed})" -ForegroundColor Yellow
    Write-Host "Chyby v:" -ForegroundColor Red
    foreach ($f in $failed) { Write-Host "  - $($f -replace '\\', '/')" -ForegroundColor Red }
    exit 1
}
