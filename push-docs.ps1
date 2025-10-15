<# 
  push-docs.ps1
  Inicializa (se necessário), configura remoto, faz commit e push para "main".
  Uso (exemplos):
    powershell -ExecutionPolicy Bypass -File .\push-docs.ps1 -RemoteUrl "https://github.com/SEU_USUARIO/SEU_REPO.git"
    powershell -ExecutionPolicy Bypass -File .\push-docs.ps1 -RemoteUrl "git@github.com:SEU_USUARIO/SEU_REPO.git" -CommitMessage "docs: atualiza ADR-0002"
#>

param(
  [string]$RepoPath = "C:\cadastroaldeias",
  [string]$RemoteUrl,  # https://... ou git@...
  [string]$CommitMessage = "docs: SSOT inicial (ADR, RFC, LGPD, SECURITY, OPS, runbooks)"
)

function Fail($msg) { Write-Error $msg; exit 1 }

# 1) Verificações iniciais
Write-Host ">> Verificando Git..." -ForegroundColor Cyan
$gitVersion = git --version 2>$null
if (-not $gitVersion) { Fail "Git não encontrado. Instale o Git e tente novamente: https://git-scm.com/downloads" }
Write-Host "   $gitVersion"

# 2) Garantir pasta do repositório
Write-Host ">> Garantindo pasta do repositório: $RepoPath" -ForegroundColor Cyan
if (-not (Test-Path $RepoPath)) {
  New-Item -ItemType Directory -Path $RepoPath -Force | Out-Null
}
Set-Location $RepoPath

# 3) Inicializar repositório, se necessário
$gitFolder = Join-Path $RepoPath ".git"
$repoExists = Test-Path $gitFolder
if (-not $repoExists) {
  Write-Host ">> Inicializando repositório Git..." -ForegroundColor Cyan
  git init | Out-Null
  # definir branch principal como main
  git branch -M main
}

# 4) Checar remoto "origin" e configurar
$hasOrigin = (git remote 2>$null) -contains "origin"
if (-not $hasOrigin) {
  if (-not $RemoteUrl) {
    $RemoteUrl = Read-Host "Informe a URL do repositório remoto (ex.: https://github.com/SEU_USUARIO/SEU_REPO.git)"
  }
  Write-Host ">> Adicionando remoto 'origin' -> $RemoteUrl" -ForegroundColor Cyan
  git remote add origin $RemoteUrl 2>$null
} else {
  if ($RemoteUrl) {
    Write-Host ">> Atualizando URL do remoto 'origin' -> $RemoteUrl" -ForegroundColor Cyan
    git remote set-url origin $RemoteUrl
  } else {
    $current = git remote get-url origin
    Write-Host ">> Remoto 'origin' atual: $current" -ForegroundColor DarkGray
  }
}

# 5) Identidade Git (user.name / user.email)
function EnsureGitIdentity {
  $name = git config user.name
  $email = git config user.email
  if (-not $name) {
    $name = Read-Host "Configurar git user.name (ex.: Seu Nome)"
    git config user.name "$name"
  }
  if (-not $email) {
    $email = Read-Host "Configurar git user.email (ex.: voce@dominio.com)"
    git config user.email "$email"
  }
  Write-Host ">> Git user: $name <$email>" -ForegroundColor DarkGray
}
EnsureGitIdentity

# 6) (Opcional) Sincronizar main remota antes (se já existir)
Write-Host ">> Checando remoto 'origin'..." -ForegroundColor Cyan
$remoteOk = git ls-remote --heads origin main 2>$null
if ($remoteOk) {
  Write-Host ">> Branch 'main' existe no remoto. Fazendo pull --rebase..." -ForegroundColor DarkGray
  git pull --rebase origin main
} else {
  Write-Host ">> 'main' ainda não existe no remoto (primeiro push criará)." -ForegroundColor DarkGray
}

# 7) .gitignore básico (se não existir)
$gitignorePath = Join-Path $RepoPath ".gitignore"
if (-not (Test-Path $gitignorePath)) {
  @"
# Laravel/PHP comuns (se for usar neste repo)
vendor/
storage/*
!storage/.gitkeep
.env
.env.*
*.log
*.tmp
*.DS_Store
Thumbs.db

# Node/Yarn (se usar tooling para front)
node_modules/
"@ | Out-File -FilePath $gitignorePath -Encoding UTF8
  git add .gitignore
}

# 8) Adicionar & Commitar
Write-Host ">> Adicionando alterações..." -ForegroundColor Cyan
git add .

# Se não houver mudanças, evitar erro de commit
$pending = git status --porcelain
if (-not $pending) {
  Write-Host ">> Nenhuma alteração para commitar. Seguiremos para o push." -ForegroundColor Yellow
} else {
  Write-Host ">> Criando commit..." -ForegroundColor Cyan
  git commit -m $CommitMessage
}

# 9) Push
Write-Host ">> Enviando para 'origin/main'..." -ForegroundColor Cyan
git branch -M main
git push -u origin main

Write-Host "`n✅ Concluído! Repositório: $RepoPath" -ForegroundColor Green
$currentRemote = git remote get-url origin
Write-Host "🔗 Remoto: $currentRemote"
Write-Host "📌 Branch: main"