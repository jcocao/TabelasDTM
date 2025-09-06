#' Contagem Simples de Resposta por Variáveis
#'
#' Esta função realiza uma contagem simples de uma variável resposta em relação
#' a outras variáveis categóricas, criando uma tabela de contingência.
#'
#' @param dados Um data.frame contendo os dados para análise
#' @param resposta Nome da coluna (string) ou posição (número) da variável resposta
#' @param vars Vetor com os nomes das colunas das variáveis para contagem
#'
#' @return Um data.frame com a contagem, onde:
#'   \item{primeira coluna}{valores únicos da variável resposta}
#'   \item{outras colunas}{valores únicos de cada variável em vars}
#'
#' @details A função cria uma tabela de contingência mostrando a frequência
#'   de cada combinação entre a variável resposta e as variáveis especificadas.
#'   Cada linha representa um valor único da resposta, e cada coluna representa
#'   os valores únicos das variáveis em vars.
#'
#' @examples
#' # Exemplo com dados fictícios
#' dados <- data.frame(
#'   x = c("A", "B", "A", "B", "A"),
#'   y = c("y1", "y2", "y1", "y1", "y2"),
#'   z = c("z1", "z1", "z2", "z2", "z1")
#' )
#' 
#' # Usando nomes das colunas
#' resultado <- contagem_simples(dados, "x", c("y", "z"))
#' 
#' # Usando posições das colunas
#' resultado <- contagem_simples(dados, 1, c(2, 3))
#'
#' @export
contagem_simples <- function(dados, resposta, vars) {
  # Validação dos parâmetros
  if (!is.data.frame(dados)) {
    stop("'dados' deve ser um data.frame")
  }
  
  if (length(resposta) != 1) {
    stop("'resposta' deve ser um único valor (nome ou posição da coluna)")
  }
  
  if (length(vars) == 0) {
    stop("'vars' deve conter pelo menos uma variável")
  }
  
  # Obter o nome da coluna resposta
  if (is.numeric(resposta)) {
    if (resposta < 1 || resposta > ncol(dados)) {
      stop("Posição da coluna resposta inválida")
    }
    nome_resposta <- names(dados)[resposta]
  } else {
    if (!resposta %in% names(dados)) {
      stop("Nome da coluna resposta não encontrado no data.frame")
    }
    nome_resposta <- resposta
  }
  
  # Validar e obter nomes das colunas vars
  if (is.numeric(vars)) {
    if (any(vars < 1 | vars > ncol(dados))) {
      stop("Posições das colunas vars inválidas")
    }
    nomes_vars <- names(dados)[vars]
  } else {
    vars_nao_encontradas <- vars[!vars %in% names(dados)]
    if (length(vars_nao_encontradas) > 0) {
      stop("Colunas não encontradas no data.frame: ", 
           paste(vars_nao_encontradas, collapse = ", "))
    }
    nomes_vars <- vars
  }
  
  # Verificar se resposta não está em vars
  if (nome_resposta %in% nomes_vars) {
    stop("A variável resposta não pode estar incluída em vars")
  }
  
  # Criar tabela de contagem
  # Obter valores únicos da resposta
  valores_resposta <- unique(dados[[nome_resposta]])
  valores_resposta <- sort(valores_resposta, na.last = TRUE)
  
  # Criar estrutura do resultado
  resultado <- data.frame(
    resposta = valores_resposta,
    stringsAsFactors = FALSE
  )
  names(resultado)[1] <- nome_resposta
  
  # Para cada variável em vars, adicionar colunas com valores únicos
  for (var in nomes_vars) {
    valores_var <- unique(dados[[var]])
    valores_var <- sort(valores_var, na.last = TRUE)
    
    # Criar colunas para cada valor único da variável
    for (valor in valores_var) {
      coluna_nome <- valor
      resultado[[coluna_nome]] <- 0
    }
  }
  
  # Calcular contagens
  for (i in 1:nrow(dados)) {
    linha_resposta <- which(resultado[[nome_resposta]] == dados[[nome_resposta]][i])
    
    if (length(linha_resposta) > 0) {
      for (var in nomes_vars) {
        valor_var <- dados[[var]][i]
        coluna_nome <- valor_var
        if (coluna_nome %in% names(resultado)) {
          resultado[linha_resposta, coluna_nome] <- 
            resultado[linha_resposta, coluna_nome] + 1
        }
      }
    }
  }
  
  return(resultado)
}
