# Script para testar a Azure Function fnvalidacpf
# Execute primeiro: func start (no diretório ValidadorCPF)

$baseUrl = "http://localhost:7071/api/fnvalidacpf"

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "Testando Azure Function fnvalidacpf" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

# Teste 1: CPF válido sem formatação
Write-Host "Teste 1: CPF válido sem formatação (12345678909)" -ForegroundColor Yellow
$body1 = @{ cpf = "12345678909" } | ConvertTo-Json
try {
    $response1 = Invoke-RestMethod -Uri $baseUrl -Method Post -Body $body1 -ContentType "application/json"
    Write-Host "Resultado: $response1" -ForegroundColor Green
} catch {
    Write-Host "Erro: $($_.Exception.Message)" -ForegroundColor Red
}

Start-Sleep -Seconds 1

# Teste 2: CPF válido com formatação
Write-Host "`nTeste 2: CPF válido com formatação (123.456.789-09)" -ForegroundColor Yellow
$body2 = @{ cpf = "123.456.789-09" } | ConvertTo-Json
try {
    $response2 = Invoke-RestMethod -Uri $baseUrl -Method Post -Body $body2 -ContentType "application/json"
    Write-Host "Resultado: $response2" -ForegroundColor Green
} catch {
    Write-Host "Erro: $($_.Exception.Message)" -ForegroundColor Red
}

Start-Sleep -Seconds 1

# Teste 3: CPF inválido - todos zeros
Write-Host "`nTeste 3: CPF inválido - todos zeros (00000000000)" -ForegroundColor Yellow
$body3 = @{ cpf = "00000000000" } | ConvertTo-Json
try {
    $response3 = Invoke-RestMethod -Uri $baseUrl -Method Post -Body $body3 -ContentType "application/json"
    Write-Host "Resultado: $response3" -ForegroundColor Green
} catch {
    Write-Host "Erro esperado: $($_.Exception.Message)" -ForegroundColor Magenta
}

Start-Sleep -Seconds 1

# Teste 4: CPF inválido - todos 1s
Write-Host "`nTeste 4: CPF inválido - todos 1s (111.111.111-11)" -ForegroundColor Yellow
$body4 = @{ cpf = "111.111.111-11" } | ConvertTo-Json
try {
    $response4 = Invoke-RestMethod -Uri $baseUrl -Method Post -Body $body4 -ContentType "application/json"
    Write-Host "Resultado: $response4" -ForegroundColor Green
} catch {
    Write-Host "Erro esperado: $($_.Exception.Message)" -ForegroundColor Magenta
}

Start-Sleep -Seconds 1

# Teste 5: CPF inválido - dígito verificador errado
Write-Host "`nTeste 5: CPF inválido - dígito verificador errado (12345678900)" -ForegroundColor Yellow
$body5 = @{ cpf = "12345678900" } | ConvertTo-Json
try {
    $response5 = Invoke-RestMethod -Uri $baseUrl -Method Post -Body $body5 -ContentType "application/json"
    Write-Host "Resultado: $response5" -ForegroundColor Green
} catch {
    Write-Host "Erro esperado: $($_.Exception.Message)" -ForegroundColor Magenta
}

Start-Sleep -Seconds 1

# Teste 6: CPF válido real
Write-Host "`nTeste 6: CPF válido real (52998224725)" -ForegroundColor Yellow
$body6 = @{ cpf = "52998224725" } | ConvertTo-Json
try {
  $response6 = Invoke-RestMethod -Uri $baseUrl -Method Post -Body $body6 -ContentType "application/json"
 Write-Host "Resultado: $response6" -ForegroundColor Green
} catch {
    Write-Host "Erro: $($_.Exception.Message)" -ForegroundColor Red
}

Start-Sleep -Seconds 1

# Teste 7: CPF com menos de 11 dígitos
Write-Host "`nTeste 7: CPF com menos de 11 dígitos (123456789)" -ForegroundColor Yellow
$body7 = @{ cpf = "123456789" } | ConvertTo-Json
try {
    $response7 = Invoke-RestMethod -Uri $baseUrl -Method Post -Body $body7 -ContentType "application/json"
    Write-Host "Resultado: $response7" -ForegroundColor Green
} catch {
    Write-Host "Erro esperado: $($_.Exception.Message)" -ForegroundColor Magenta
}

Start-Sleep -Seconds 1

# Teste 8: CPF vazio
Write-Host "`nTeste 8: CPF vazio" -ForegroundColor Yellow
$body8 = @{ cpf = "" } | ConvertTo-Json
try {
    $response8 = Invoke-RestMethod -Uri $baseUrl -Method Post -Body $body8 -ContentType "application/json"
    Write-Host "Resultado: $response8" -ForegroundColor Green
} catch {
    Write-Host "Erro esperado: $($_.Exception.Message)" -ForegroundColor Magenta
}

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "Testes concluídos!" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan
