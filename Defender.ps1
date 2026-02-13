# ==================================================================================
# Script: Ativação e Configuração do Microsoft Defender
# Objetivo: Garantir que a proteção em tempo real e em nuvem estejam ativas.
# ==================================================================================

Write-Host "Iniciando configuração do Microsoft Defender..." -ForegroundColor Cyan

# 1. Garante que o serviço do Defender (WinDefend) está rodando e automático
Get-Service -Name WinDefend | Set-Service -StartupType Automatic
Start-Service -Name WinDefend -ErrorAction SilentlyContinue

# 2. Habilita a Proteção em Tempo Real
Set-MpPreference -DisableRealtimeMonitoring $false

# 3. Habilita a Proteção Baseada na Nuvem (MAPS)
# 0 = Desativado, 1 = Básico, 2 = Avançado
Set-MpPreference -MAPSReporting Advanced

# 4. Habilita o envio automático de amostras para análise
# SendAllSamples garante a proteção máxima contra ameaças novas
Set-MpPreference -SubmitSamplesConsent SendAllSamples

# 5. Habilita proteção contra PUA (Potentially Unwanted Applications)
Set-MpPreference -PUAProtection Enabled

# 6. Força a atualização das assinaturas de vírus e spyware
Write-Host "Buscando atualizações de definições..." -ForegroundColor Yellow
Update-MpSignature

# 7. Verifica o status final
$status = Get-MpComputerStatus | Select-Object RealTimeProtectionEnabled, AntivirusEnabled, AMServiceEnabled
Write-Host "Configuração concluída com sucesso!" -ForegroundColor Green
$status