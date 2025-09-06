dados <- data.frame(x = sample(LETTERS[1:3], 50, T),
                    y = sample(LETTERS[10:13], 50, T),
                    z = sample(LETTERS[24:26], 50, T),
                    stringsAsFactors = F)

dados$w <- sapply(1:nrow(dados), function(i) {
  saida <- sample(1:3, sample(1:3, 1))
  paste(sort(saida), collapse = ",")
})

contagem_simples(dados, "x", c("y", "z"))
