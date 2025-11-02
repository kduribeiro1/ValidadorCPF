using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Microsoft.Azure.Functions.Worker;
using Microsoft.Extensions.Logging;
using Newtonsoft.Json;

namespace ValidadorCPF
{
    public class FnValidaCPF
    {
        private readonly ILogger<FnValidaCPF> _logger;

        public FnValidaCPF(ILogger<FnValidaCPF> logger)
        {
            _logger = logger;
        }

        [Function("fnvalidacpf")]
        public async Task<IActionResult> Run([HttpTrigger(AuthorizationLevel.Function, "post")] HttpRequest req)
        {
            try
            {
                _logger.LogInformation("Iniciando a validação do CPF.");

                using var reader = new StreamReader(req.Body);
                string requestBody = await reader.ReadToEndAsync();

                dynamic? data = JsonConvert.DeserializeObject(requestBody);
                if (data == null)
                {
                    _logger.LogWarning("CPF não fornecido na requisição.");
                    return new BadRequestObjectResult("Por favor, forneça um CPF válido.");
                }
                string cpf = data.cpf;

                bool isValid = EhCpf(cpf);

                if (isValid)
                {
                    _logger.LogInformation($"CPF {cpf} é válido.");
                    return new OkObjectResult($"CPF {cpf} é válido.");
                }
                else
                {
                    _logger.LogInformation($"CPF {cpf} é inválido.");
                    return new BadRequestObjectResult($"CPF {cpf} é inválido.");
                }
            }
            catch (Exception ex)
            {
                _logger.LogError($"Erro ao validar o CPF: {ex.Message}");
                return new StatusCodeResult(StatusCodes.Status500InternalServerError);
            }
        }

        internal bool EhCpf(string cpf)
        {
            if (string.IsNullOrEmpty(cpf))
                return false;

            // Remove caracteres não numéricos
            cpf = new string(cpf.Where(char.IsDigit).ToArray());

            // Verifica se tem 11 dígitos
            if (cpf.Length != 11)
                return false;

            // Verifica se todos os dígitos são iguais (ex: 00000000000, 11111111111)
            if (cpf.All(c => c == cpf[0]))
                return false;

            // Valida o primeiro dígito verificador
            int soma = 0;
            for (int i = 0; i < 9; i++)
                soma += int.Parse(cpf[i].ToString()) * (10 - i);

            int resto = soma % 11;
            int digitoVerificador1 = resto < 2 ? 0 : 11 - resto;

            if (int.Parse(cpf[9].ToString()) != digitoVerificador1)
                return false;

            // Valida o segundo dígito verificador
            soma = 0;
            for (int i = 0; i < 10; i++)
                soma += int.Parse(cpf[i].ToString()) * (11 - i);

            resto = soma % 11;
            int digitoVerificador2 = resto < 2 ? 0 : 11 - resto;

            if (int.Parse(cpf[10].ToString()) != digitoVerificador2)
                return false;

            return true;
        }
    }
}
