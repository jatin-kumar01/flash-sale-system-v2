#
#
# $ROOT = $PSScriptRoot
#
# $envFile = Join-Path $ROOT "set-local-env.ps1"
# $maven = Join-Path $ROOT "mvnw.cmd"
#
# # Validate required files
# if (!(Test-Path $envFile)) {
#     Write-Host "ERROR: set-local-env.ps1 missing!" -ForegroundColor Red
#     exit 1
# }
#
# if (!(Test-Path $maven)) {
#     Write-Host "ERROR: mvnw.cmd missing!" -ForegroundColor Red
#     exit 1
# }
#
# # Load environment variables
# . $envFile
#
# if (!$env:SPRING_DATASOURCE_PASSWORD) {
#     Write-Host "Database password is missing!" -ForegroundColor Red
#     exit 1
# }
#
# # Use local PostgreSQL
# Remove-Item Env:SPRING_DATASOURCE_URL -ErrorAction SilentlyContinue
#
# Write-Host "`nFLASH SALE SYSTEM STARTING" -ForegroundColor Cyan
#
# # --------------------------------------------
# # 1. Build common module
# # --------------------------------------------
#
# Write-Host "`n[1/5] Building common module..." -ForegroundColor Yellow
#
# & $maven -f "$ROOT\pom.xml" -pl common -am install -DskipTests
#
# if ($LASTEXITCODE -ne 0) {
#     Write-Host "Common module build failed!" -ForegroundColor Red
#     exit 1
# }
#
# Write-Host "Common module built successfully." -ForegroundColor Green
#
# # --------------------------------------------
# # 2. Start Eureka Server
# # --------------------------------------------
#
# Write-Host "`n[2/5] Starting Eureka Server..." -ForegroundColor Yellow
#
# $eurekaPath = Join-Path $ROOT "eureka-server"
#
# Start-Process powershell -ArgumentList @(
#     "-NoExit",
#     "-Command",
#     "Set-Location '$eurekaPath'; & '$maven' spring-boot:run"
# )
#
# # Wait for Eureka
# $ready = $false
#
# for ($i = 1; $i -le 30; $i++) {
#
#     Start-Sleep -Seconds 2
#
#     try {
#         $response = Test-NetConnection localhost -Port 8761 -WarningAction SilentlyContinue
#
#         if ($response.TcpTestSucceeded) {
#             $ready = $true
#             break
#         }
#     }
#     catch {}
#
#     Write-Host "Waiting for Eureka... $($i * 2)s"
# }
#
# if (!$ready) {
#     Write-Host "Eureka is not ready. Stopping startup." -ForegroundColor Red
#     exit 1
# }
#
# Write-Host "Eureka is ready!" -ForegroundColor Green
#
# # --------------------------------------------
# # 3. Start microservices
# # --------------------------------------------
#
# Write-Host "`n[3/5] Starting microservices..." -ForegroundColor Yellow
#
# $services = @(
#     "auth-service",
#     "product-service",
#     "inventory-service",
#     "order-service",
#     "payment-service",
#     "notification-service"
# )
#
#
# foreach ($service in $services) {
#
#     $servicePath = Join-Path $ROOT $service
#
#     Write-Host "Launching $service..." -ForegroundColor Cyan
#
#     $command = @"
# `$host.UI.RawUI.WindowTitle = 'FLASH SALE - $service'
# Write-Host ''
# Write-Host '====================================' -ForegroundColor Cyan
# Write-Host '       $service' -ForegroundColor Green
# Write-Host '====================================' -ForegroundColor Cyan
# Set-Location '$servicePath'
# & '$maven' spring-boot:run
# "@
#
#     Start-Process powershell -ArgumentList @(
#         "-NoExit",
#         "-Command",
#         $command
#     )
#
#     Start-Sleep -Seconds 3
# }
#
#
# # --------------------------------------------
# # 4. Start API Gateway
# # --------------------------------------------
#
# Write-Host "`n[4/5] Starting API Gateway..." -ForegroundColor Yellow
#
# $gatewayPath = Join-Path $ROOT "api-gateway"
#
# Start-Process powershell -ArgumentList @(
#     "-NoExit",
#     "-Command",
#     "Set-Location '$gatewayPath'; & '$maven' spring-boot:run"
# )
#
# # --------------------------------------------
# # 5. Start frontend
# # --------------------------------------------
#
# Write-Host "`n[5/5] Starting Frontend..." -ForegroundColor Yellow
#
# $frontendPath = Join-Path $ROOT "frontend"
#
# if (Test-Path "$frontendPath\package.json") {
#
#     Start-Process powershell -ArgumentList @(
#         "-NoExit",
#         "-Command",
#         "Set-Location '$frontendPath'; npm run dev"
#     )
# }
# else {
#     Write-Host "Frontend directory not found. Skipping." -ForegroundColor Yellow
# }
#
# Write-Host "`n==========================================" -ForegroundColor Green
# Write-Host "STARTUP COMMANDS LAUNCHED" -ForegroundColor Green
# Write-Host "Eureka: http://localhost:8761" -ForegroundColor Cyan
# Write-Host "==========================================" -ForegroundColor Green
# git diff --cached -- common/src/main/java/com/flashsale/common/dto/ErrorDetail.java







# ============================================
# Flash Sale System - Start All Services
# No Docker
# Java 21 + Maven Wrapper
# ============================================

$ROOT = $PSScriptRoot

$envFile = Join-Path $ROOT "set-local-env.ps1"
$maven = Join-Path $ROOT "mvnw.cmd"

# Validate required files
if (!(Test-Path $envFile)) {
    Write-Host "ERROR: set-local-env.ps1 missing!" -ForegroundColor Red
    exit 1
}

if (!(Test-Path $maven)) {
    Write-Host "ERROR: mvnw.cmd missing!" -ForegroundColor Red
    exit 1
}

# Load environment variables
. $envFile

if (!$env:SPRING_DATASOURCE_PASSWORD) {
    Write-Host "Database password is missing!" -ForegroundColor Red
    exit 1
}

# Use local PostgreSQL
Remove-Item Env:SPRING_DATASOURCE_URL -ErrorAction SilentlyContinue

Write-Host "`nFLASH SALE SYSTEM STARTING" -ForegroundColor Cyan

# --------------------------------------------
# 1. Build common module
# --------------------------------------------

Write-Host "`n[1/5] Building common module..." -ForegroundColor Yellow

& $maven -f "$ROOT\pom.xml" -pl common -am install -DskipTests

if ($LASTEXITCODE -ne 0) {
    Write-Host "Common module build failed!" -ForegroundColor Red
    exit 1
}

Write-Host "Common module built successfully." -ForegroundColor Green

# --------------------------------------------
# 2. Start Eureka Server
# --------------------------------------------

Write-Host "`n[2/5] Starting Eureka Server..." -ForegroundColor Yellow

$eurekaPath = Join-Path $ROOT "eureka-server"

Start-Process powershell -ArgumentList @(
    "-NoExit",
    "-Command",
    "Set-Location '$eurekaPath'; & '$maven' spring-boot:run"
)

# Wait for Eureka
$ready = $false

for ($i = 1; $i -le 30; $i++) {

    Start-Sleep -Seconds 2

    try {
        $response = Test-NetConnection localhost -Port 8761 -WarningAction SilentlyContinue

        if ($response.TcpTestSucceeded) {
            $ready = $true
            break
        }
    }
    catch {}

    Write-Host "Waiting for Eureka... $($i * 2)s"
}

if (!$ready) {
    Write-Host "Eureka is not ready. Stopping startup." -ForegroundColor Red
    exit 1
}

Write-Host "Eureka is ready!" -ForegroundColor Green

# --------------------------------------------
# 3. Start microservices
# --------------------------------------------

Write-Host "`n[3/5] Starting microservices..." -ForegroundColor Yellow

$services = @(
    "auth-service",
    "product-service",
    "inventory-service",
    "order-service",
    "payment-service",
    "notification-service"
)

foreach ($service in $services) {

    $servicePath = Join-Path $ROOT $service

    Write-Host "Launching $service..." -ForegroundColor Cyan

    $command = @"
`$host.UI.RawUI.WindowTitle = 'FLASH SALE - $service'
Write-Host ''
Write-Host '====================================' -ForegroundColor Cyan
Write-Host '       $service' -ForegroundColor Green
Write-Host '====================================' -ForegroundColor Cyan
Set-Location '$servicePath'
& '$maven' spring-boot:run
"@

    Start-Process powershell -ArgumentList @(
        "-NoExit",
        "-Command",
        $command
    )

    Start-Sleep -Seconds 3
}

# --------------------------------------------
# 4. Start API Gateway
# --------------------------------------------

Write-Host "`n[4/5] Starting API Gateway..." -ForegroundColor Yellow

$gatewayPath = Join-Path $ROOT "api-gateway"

Start-Process powershell -ArgumentList @(
    "-NoExit",
    "-Command",
    "Set-Location '$gatewayPath'; & '$maven' spring-boot:run"
)

# --------------------------------------------
# 5. Start frontend
# --------------------------------------------

Write-Host "`n[5/5] Starting Frontend..." -ForegroundColor Yellow

$frontendPath = Join-Path $ROOT "frontend"

if (Test-Path "$frontendPath\package.json") {

    Start-Process powershell -ArgumentList @(
        "-NoExit",
        "-Command",
        "Set-Location '$frontendPath'; npm run dev"
    )
}
else {
    Write-Host "Frontend directory not found. Skipping." -ForegroundColor Yellow
}

Write-Host "`n==========================================" -ForegroundColor Green
Write-Host "STARTUP COMMANDS LAUNCHED" -ForegroundColor Green
Write-Host "Eureka: http://localhost:8761" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Green
