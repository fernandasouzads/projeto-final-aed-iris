# Projeto final de Análise Estatística de Dados
# Comparação das pétalas de Iris setosa e Iris versicolor

# 1. Seleção dos dados
# Filtragem das duas espécies, totalizando 100 observações.

dados <- subset(datasets::iris, Species %in% c("setosa", "versicolor"))
dados$Species <- droplevels(dados$Species)


# 2. Estatística descritiva
# Função para calcular as principais medidas estatísticas.

resumir <- function(x) {
  c(n = length(x), media = mean(x), mediana = median(x),
    variancia = var(x), desvio_padrao = sd(x),
    minimo = min(x), maximo = max(x))
}

medidas <- c(Comprimento = "Petal.Length", Largura = "Petal.Width")

# Aplica os cálculos de comprimento e largura por espécie.

for (medida in names(medidas)) {
  coluna <- medidas[[medida]]
  cat("\n", medida, "da pétala (cm)\n")
  print(round(t(sapply(split(dados[[coluna]], dados$Species), resumir)), 4))
}


# 3. Representação gráfica
# Construção de boxplots para comparar a distribuição,
# a mediana e a dispersão das medidas entre as espécies.

png("boxplots_iris.png", width = 1200, height = 550, res = 120)
par(mfrow = c(1, 2), mar = c(5, 5, 3, 1))

cores <- c("#9CCDC5", "#C9B4DE")

boxplot(Petal.Length ~ Species, data = dados, col = cores,
        main = "Comprimento da pétala", xlab = "Espécie", ylab = "cm")

boxplot(Petal.Width ~ Species, data = dados, col = cores,
        main = "Largura da pétala", xlab = "Espécie", ylab = "cm")

dev.off()


# 4. Testes de hipóteses
# H0: as médias das espécies são iguaiss.
# H1: as médias das espécies são diferentes.
# Utiliza-se o teste t bilateral de Welch, que não pressupõe igualdade entre as variâncias dos grupos.

testes <- lapply(medidas, function(coluna) {
  versicolor <- dados[dados$Species == "versicolor", coluna]
  setosa <- dados[dados$Species == "setosa", coluna]
  t.test(versicolor, setosa, var.equal = FALSE)
})

print(testes)


# 5. Ajuste dos valores-p
# O método de Holm controla o risco de erro tipo I nas duas comparações realizadas.

p_bruto <- vapply(testes, function(teste) teste$p.value, numeric(1))
p_ajustado <- p.adjust(p_bruto, method = "holm")


# 6. Decisão estatística
# Adota-se um nível de significância de 5%.
# TRUE indica a rejeição da hipótese nula.

print(data.frame(
  p_bruto,
  p_ajustado,
  rejeita_H0 = p_ajustado < 0.05
))
