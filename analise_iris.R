# Projeto final de Análise Estatística de Dados
# Executar na pasta onde os resultados devem ser gravados.

dados <- subset(datasets::iris, Species %in% c("setosa", "versicolor"))
dados$Species <- droplevels(dados$Species)

resumir <- function(x) {
  c(n = length(x), media = mean(x), mediana = median(x),
    variancia = var(x), desvio_padrao = sd(x),
    minimo = min(x), maximo = max(x))
}

medidas <- c(Comprimento = "Petal.Length", Largura = "Petal.Width")
for (medida in names(medidas)) {
  coluna <- medidas[[medida]]
  cat("\n", medida, "da pétala (cm)\n")
  print(round(t(sapply(split(dados[[coluna]], dados$Species), resumir)), 4))
}

png("boxplots_iris.png", width = 1200, height = 550, res = 120)
par(mfrow = c(1, 2), mar = c(5, 5, 3, 1))
cores <- c("#9CCDC5", "#C9B4DE")
boxplot(Petal.Length ~ Species, data = dados, col = cores,
        main = "Comprimento da pétala", xlab = "Espécie", ylab = "cm")
boxplot(Petal.Width ~ Species, data = dados, col = cores,
        main = "Largura da pétala", xlab = "Espécie", ylab = "cm")
dev.off()

# Dois testes bilaterais, com diferença calculada como versicolor - setosa.
testes <- lapply(medidas, function(coluna) {
  versicolor <- dados[dados$Species == "versicolor", coluna]
  setosa <- dados[dados$Species == "setosa", coluna]
  t.test(versicolor, setosa, var.equal = FALSE)
})
print(testes)

p_bruto <- vapply(testes, function(teste) teste$p.value, numeric(1))
p_ajustado <- p.adjust(p_bruto, method = "holm")
print(data.frame(p_bruto, p_ajustado, rejeita_H0 = p_ajustado < 0.05))
