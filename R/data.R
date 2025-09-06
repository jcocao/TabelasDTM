# Gerar dados de teste para o pacote
set.seed(123)  # Para reprodutibilidade

dados_teste <- data.frame(
  x = sample(LETTERS[1:3], 50, replace = TRUE),
  y = sample(LETTERS[10:13], 50, replace = TRUE),
  z = sample(LETTERS[24:26], 50, replace = TRUE),
  stringsAsFactors = FALSE
)

# Adicionar variável w com combinações de números
dados_teste$w <- sapply(1:nrow(dados_teste), function(i) {
  saida <- sample(1:3, sample(1:3, 1))
  paste(sort(saida), collapse = ",")
})

# Salvar os dados como .rda
save(dados_teste, file = "data/dados_teste.rda")
