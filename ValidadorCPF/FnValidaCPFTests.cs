using Xunit;
using ValidadorCPF;

namespace ValidadorCPF.Tests
{
    public class FnValidaCPFTests
    {
        [Theory]
    [InlineData("12345678909", true)]  // CPF válido
     [InlineData("123.456.789-09", true)]  // CPF válido com formatação
        [InlineData("52998224725", true)]  // CPF válido real
        [InlineData("00000000000", false)]  // Todos zeros
        [InlineData("11111111111", false)]  // Todos uns
        [InlineData("111.111.111-11", false)]  // Todos uns com formatação
        [InlineData("12345678900", false)]  // Dígito verificador errado
      [InlineData("123456789", false)]  // Menos de 11 dígitos
[InlineData("", false)]  // Vazio
        [InlineData(null, false)]  // Null
        [InlineData("999.999.999-99", false)]  // Todos 9s
        [InlineData("123.456.789-00", false)]  // Dígito verificador inválido
        public void EhCpf_DeveValidarCorretamente(string cpf, bool esperado)
        {
     // Arrange
         var logger = new Microsoft.Extensions.Logging.Abstractions.NullLogger<FnValidaCPF>();
        var function = new FnValidaCPF(logger);

            // Act
      var resultado = function.EhCpf(cpf);

         // Assert
    Assert.Equal(esperado, resultado);
        }
  }
}
