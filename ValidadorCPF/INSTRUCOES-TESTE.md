# Guia de Instalação e Teste da Azure Function

## ?? Passo 1: Instalar Azure Functions Core Tools

Escolha UMA das opções abaixo:

### Opção A: Via Winget (Recomendado)
Abra o PowerShell como **Administrador** e execute:
```powershell
winget install Microsoft.Azure.FunctionsCoreTools
```

### Opção B: Via NPM (se você tem Node.js instalado)
```powershell
npm install -g azure-functions-core-tools@4 --unsafe-perm true
```

### Opção C: Via Chocolatey (se você tem Chocolatey instalado)
```powershell
choco install azure-functions-core-tools
```

### Opção D: Download Manual
1. Acesse: https://github.com/Azure/azure-functions-core-tools/releases
2. Baixe a versão para Windows
3. Instale o executável

---

## ?? Passo 2: Executar a Azure Function

Após a instalação, **feche e reabra o terminal**, então:

```powershell
cd E:\CriacaoVS\ValidadorCPF\ValidadorCPF
func start
```

Você deverá ver uma saída similar a:
```
Azure Functions Core Tools
Core Tools Version:     4.x.xxxx
Function Runtime Version: 4.x.x.x

Functions:
        fnvalidacpf: [POST] http://localhost:7071/api/fnvalidacpf
```

---

## ?? Passo 3: Testar a Function

### Opção A: Via Script PowerShell (Automático)
Em outro terminal:
```powershell
cd E:\CriacaoVS\ValidadorCPF\ValidadorCPF
.\test-function.ps1
```

### Opção B: Via arquivo .http (Visual Studio)
1. Certifique-se que a função está rodando (`func start`)
2. Abra o arquivo `test-requests.http` no Visual Studio
3. Clique com botão direito em qualquer teste
4. Selecione "Send Request" ou pressione `Ctrl+Alt+R`

### Opção C: Via cURL (Manual)
```powershell
# Teste CPF válido
curl -X POST http://localhost:7071/api/fnvalidacpf `
  -H "Content-Type: application/json" `
  -d '{\"cpf\": \"12345678909\"}'

# Teste CPF inválido (todos zeros)
curl -X POST http://localhost:7071/api/fnvalidacpf `
  -H "Content-Type: application/json" `
  -d '{\"cpf\": \"00000000000\"}'
```

### Opção D: Via Invoke-RestMethod (PowerShell)
```powershell
$body = @{ cpf = "12345678909" } | ConvertTo-Json
Invoke-RestMethod -Uri http://localhost:7071/api/fnvalidacpf -Method Post -Body $body -ContentType "application/json"
```

---

## ?? Resultados Esperados

### ? CPFs Válidos (Retornam 200 OK):
- `12345678909` ? "CPF 12345678909 é válido."
- `123.456.789-09` ? "CPF 123.456.789-09 é válido."
- `52998224725` ? "CPF 52998224725 é válido."

### ? CPFs Inválidos (Retornam 400 Bad Request):
- `00000000000` ? "CPF 00000000000 é inválido."
- `111.111.111-11` ? "CPF 111.111.111-11 é inválido."
- `12345678900` ? "CPF 12345678900 é inválido."
- `123456789` ? "CPF 123456789 é inválido."
- `""` (vazio) ? "CPF  é inválido."

---

## ?? Troubleshooting

### Erro: "func não é reconhecido"
- Feche e reabra o terminal após instalar
- Verifique se o PATH foi atualizado: `$env:PATH`
- Reinicie o Visual Studio

### Erro: "Port 7071 already in use"
- Outra instância está rodando
- Mude a porta no `local.settings.json` ou encerre a outra instância

### Erro ao desserializar JSON
- Verifique se o corpo da requisição está correto
- Certifique-se de usar `Content-Type: application/json`

---

## ?? Verificação Rápida

Após instalar o Azure Functions Core Tools, verifique a instalação:

```powershell
func --version
```

Deve retornar algo como: `4.x.xxxx`

---

**Pronto!** Após seguir esses passos, sua Azure Function estará rodando e pronta para testes! ??
