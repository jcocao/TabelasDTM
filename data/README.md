# Dados de Teste - TabelasDTM

Este diretório contém os dados de teste do pacote TabelasDTM.

## Arquivos

- `dados_teste.R`: Documentação roxygen2 dos dados de teste
- `dados_teste.rda`: Arquivo de dados binário do R (gerado automaticamente)

## Como usar

Após instalar o pacote, você pode carregar os dados de teste usando:

```r
# Carregar os dados
data(dados_teste)

# Visualizar os dados
head(dados_teste)
str(dados_teste)

# Usar com a função contagem_simples
resultado <- contagem_simples(dados_teste, "x", c("y", "z"))
```

## Estrutura dos dados

Os dados contêm 50 observações e 4 variáveis:

- **x**: Variável resposta com valores A, B, C
- **y**: Variável categórica com valores J, K, L, M  
- **z**: Variável categórica com valores X, Y, Z
- **w**: Variável categórica com combinações de números (1, 2, 3)

## Geração dos dados

Os dados são gerados usando `set.seed(123)` para garantir reprodutibilidade.
Para regenerar os dados, execute o script `R/data.R`.
