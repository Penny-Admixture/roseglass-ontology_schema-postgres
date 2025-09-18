# init-repo.ps1
# PowerShell helper to initialize a local git repo and optionally create & push to a private GitHub repo using GitHub CLI.

$defaultName = "rg-db"
$repoName = Read-Host "Enter a local repo name (suggestion: $defaultName)"
if (-not $repoName) { $repoName = $defaultName }

Write-Host "Repository name: $repoName"

$cwd = Get-Location
Write-Host "Working directory: $($cwd.Path)"

function RunIfAvailable($exe, $args) {
    $which = Get-Command $exe -ErrorAction SilentlyContinue
    if ($which) {
        Write-Host "Running: $exe $args"
        & $exe $args
    } else {
        Write-Host "$exe not found. Skipping."
    }
}

Write-Host "This script can perform the following actions: init git, commit, optionally create a private GitHub repo (gh) and push."

$doIt = Read-Host "Run git init/add/commit now? (y/N)"
if ($doIt -match '^[Yy]') {
    RunIfAvailable git "init"
    RunIfAvailable git "add ."
    RunIfAvailable git "commit -m 'Initial commit: postgres schema for roseglassdb'"
} else {
    Write-Host "Skipped local git init/commit. You can run: git init; git add .; git commit -m 'Initial commit...'"
}

$doRemote = Read-Host "Create and push to a private GitHub repo named '$repoName' using 'gh'? (y/N)"
if ($doRemote -match '^[Yy]') {
    $gh = Get-Command gh -ErrorAction SilentlyContinue
    if (-not $gh) {
        Write-Host "GitHub CLI (gh) not installed or not in PATH. Install it first or create the repo manually on github.com."
    } else {
        # Create private repo and push
        Write-Host "Creating private GitHub repo: $repoName"
        & gh repo create $repoName --private --confirm
        RunIfAvailable git "branch -M main"
        RunIfAvailable git "push -u origin main"
        Write-Host "If push failed, check gh authentication (gh auth status) and git remote settings."
    }
} else {
    Write-Host "Skipped remote creation. Suggested commands to run manually:`n gh repo create $repoName --private --confirm`n git push -u origin main"
}

        Write-Host "gh CLI detected. Offer to create repo '$repoName' as private and push."
        $create = Read-Host "Create GitHub repo '$repoName' and push now? (y/N)"
        if ($create -match '^(y|Y)') {
            RunIfAvailable git "branch -M main"
            gh repo create $repoName --private --confirm --source=. --remote=origin --push
            Write-Host "Created remote 'origin' and pushed main branch."
        } else {
            Write-Host "Skipped remote creation."
        }
