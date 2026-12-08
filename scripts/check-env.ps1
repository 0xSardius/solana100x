# Solana 100x — Environment Healthcheck (Windows + WSL2)
Write-Host "`n=== Solana 100x Toolchain Check (Windows Host) ===" -ForegroundColor Cyan

$tools = @(
    @{ Name = "git";    Args = @("--version") },
    @{ Name = "node";   Args = @("--version") },
    @{ Name = "bun";    Args = @("--version") },
    @{ Name = "pnpm";   Args = @("--version") },
    @{ Name = "rustc";  Args = @("--version") },
    @{ Name = "cargo";  Args = @("--version") },
    @{ Name = "solana"; Args = @("--version") },
    @{ Name = "anchor"; Args = @("--version") }
)

foreach ($t in $tools) {
    $cmd = Get-Command $t.Name -ErrorAction SilentlyContinue
    if ($cmd) {
        try {
            $ver = & $t.Name @($t.Args) 2>&1 | Select-Object -First 1
            Write-Host ("[OK]   {0,-8} -> {1}" -f $t.Name, $ver) -ForegroundColor Green
        } catch {
            Write-Host ("[WARN] {0,-8} -> found at {1} (failed version check)" -f $t.Name, $cmd.Source) -ForegroundColor Yellow
        }
    } else {
        Write-Host ("[MISS] {0,-8} -> not found on Windows PATH" -f $t.Name) -ForegroundColor DarkYellow
    }
}

Write-Host "`n=== WSL2 Check (Recommended for Agave Solana CLI & Anchor SBF Builds) ===" -ForegroundColor Cyan
$wsl = Get-Command wsl -ErrorAction SilentlyContinue
if ($wsl) {
    try {
        $distros = wsl -l -q 2>&1 | Where-Object { $_ -and $_.Trim() -ne "" }
        if ($LASTEXITCODE -eq 0 -and $distros) {
            Write-Host "[OK]   WSL2 distros detected:" -ForegroundColor Green
            $distros | ForEach-Object { Write-Host "       - $($_.Trim())" }
            Write-Host "`nChecking Solana/Anchor inside default WSL2 distro..." -ForegroundColor Cyan
            $wslCheck = wsl bash -lc 'for c in rustc cargo solana anchor avm; do if command -v $c >/dev/null 2>&1; then echo "[OK]   $c -> $($c --version 2>&1 | head -n 1)"; else echo "[MISS] $c"; fi; done' 2>&1
            $wslCheck | ForEach-Object { Write-Host "  $_" }
        } elseif ($LASTEXITCODE -ne 0) {
            Write-Host "[WARN] WSL2 query returned exit code $LASTEXITCODE (run directly in your Windows terminal to inspect WSL2 distros)." -ForegroundColor Yellow
        } else {
            Write-Host "[INFO] WSL is installed, but no Linux distro is configured yet." -ForegroundColor Yellow
        }
    } catch {
        Write-Host "[WARN] Unable to query WSL2 status: $_" -ForegroundColor Yellow
    }
} else {
    Write-Host "[MISS] WSL2 not found." -ForegroundColor DarkYellow
}

Write-Host "`n=== Reference Curriculum Check ===" -ForegroundColor Cyan
if (Test-Path "reference/curriculum/courses") {
    $courseCount = (Get-ChildItem -Path "reference/curriculum/courses" -Directory).Count
    Write-Host "[OK]   reference/curriculum cloned ($courseCount courses indexed)" -ForegroundColor Green
} else {
    Write-Host "[MISS] reference/curriculum not found. Run: git clone https://github.com/solana-foundation/curriculum.git reference/curriculum" -ForegroundColor Red
}
Write-Host ""
