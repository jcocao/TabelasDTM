#' Dados de Teste para o Pacote TabelasDTM
#'
#' Conjunto de dados sintéticos criado para demonstrar e testar as funções
#' do pacote TabelasDTM, especialmente a função \code{contagem_simples}.
#'
#' @format Um data.frame com 50 observações e 4 variáveis:
#' \describe{
#'   \item{x}{Variável categórica com valores A, B, C (variável resposta)}
#'   \item{y}{Variável categórica com valores J, K, L, M}
#'   \item{z}{Variável categórica com valores X, Y, Z}
#'   \item{w}{Variável categórica com combinações de números (1, 2, 3) separados por vírgula}
#' }
#'
#' @details Os dados foram gerados aleatoriamente para simular um conjunto
#'   de dados real com variáveis categóricas. A variável \code{x} é ideal
#'   para ser usada como variável resposta, enquanto \code{y} e \code{z}
#'   são adequadas para análise de contagem. A variável \code{w} contém
#'   combinações de números que podem ser úteis para testes mais complexos.
#'
#' @source Dados sintéticos gerados para fins de demonstração
#'
#' @examples
#' # Carregar os dados
#' data(dados_teste)
#'
#' # Visualizar estrutura dos dados
#' str(dados_teste)
#' head(dados_teste)
#'
#' # Verificar valores únicos de cada variável
#' sapply(dados_teste, function(x) length(unique(x)))
#'
#' # Exemplo de uso com contagem_simples
#' resultado <- contagem_simples(dados_teste, "x", c("y", "z"))
#' print(resultado)
#'
#' # Exemplo com posições das colunas
#' resultado2 <- contagem_simples(dados_teste, 1, c(2, 3))
#' print(resultado2)
#'
#' # Exemplo incluindo a variável w
#' resultado3 <- contagem_simples(dados_teste, "x", c("y", "z", "w"))
#' print(resultado3)
#'
#' # Verificar se os resultados são idênticos
#' identical(resultado, resultado2)
"dados_teste"
