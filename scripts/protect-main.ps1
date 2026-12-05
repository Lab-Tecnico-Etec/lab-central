$ErrorActionPreference = "Stop"
$Repository = "Lab-Tecnico-Etec/lab-central"

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    throw "GitHub CLI (gh) não encontrado. Instale em https://cli.github.com/"
}
gh auth status | Out-Null
if ($LASTEXITCODE -ne 0) {
    throw "Execute gh auth login com uma conta administradora do repositório."
}
$admin = gh api "repos/$Repository" --jq ".permissions.admin"
if ($LASTEXITCODE -ne 0 -or $admin -ne "true") {
    throw "A conta autenticada precisa ser administradora de $Repository."
}

$body = @{
    required_status_checks = $null
    enforce_admins = $true
    required_pull_request_reviews = @{
        dismiss_stale_reviews = $true
        require_code_owner_reviews = $false
        required_approving_review_count = 1
    }
    restrictions = $null
    required_conversation_resolution = $true
    allow_force_pushes = $false
    allow_deletions = $false
    block_creations = $false
    lock_branch = $false
    allow_fork_syncing = $true
} | ConvertTo-Json -Depth 10 -Compress

$body | gh api --method PUT "repos/$Repository/branches/main/protection" --input - | Out-Null
if ($LASTEXITCODE -ne 0) {
    throw "Falha ao configurar proteção. Confira o token e as permissões administrativas."
}
$verified = gh api "repos/$Repository/branches/main" --jq ".protected"
if ($LASTEXITCODE -ne 0 -or $verified -ne "true") {
    throw "Não foi possível confirmar protected=true."
}
Write-Host "Proteção de main confirmada em $Repository." -ForegroundColor Green
