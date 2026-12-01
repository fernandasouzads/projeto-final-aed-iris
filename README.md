# Comparação das pétalas de duas espécies de íris

Projeto final de **Análise Estatística de Dados** (CEUB, 2/2026) – Prof. Dr. Felipe Batista da Silva
Autora: Fernanda Souza de Araujo

## Pergunta

As médias do comprimento e da largura das pétalas são diferentes entre *Iris setosa* e *Iris versicolor*?

## Dados

Base `iris`, do pacote `datasets` do R: 150 flores de três espécies (50 por espécie), com medidas em centímetros. A análise usa as 100 flores de *setosa* e *versicolor* e as duas medidas de pétala (`Petal.Length` e `Petal.Width`).

## O que o código faz

1. Filtra as duas espécies.
2. Calcula n, média, mediana, variância, desvio-padrão, mínimo e máximo por espécie.
3. Gera boxplots (`boxplots_iris.png`).
4. Aplica dois testes t bilaterais de Welch (H0: médias iguais; H1: médias diferentes), com a diferença calculada como versicolor − setosa.
5. Ajusta os valores-p pelo método de Holm (dois testes).

## Resultados

| Medida | Média setosa | Média versicolor | Diferença (cm) | p ajustado (Holm) |
|---|---|---|---|---|
| Comprimento | 1,462 | 4,260 | 2,798 | 9,93e-46 |
| Largura | 0,246 | 1,326 | 1,080 | 5,43e-47 |

Os dois valores-p ajustados ficaram abaixo de 0,05; rejeita-se H0 nos dois testes. A conclusão supõe que as flores sejam independentes entre si.

## Como executar

Requisito: R instalado (nenhum pacote extra).

```bash
Rscript analise_iris.R
```

O script imprime as tabelas e os testes no console e grava `boxplots_iris.png` na pasta atual.

## Arquivos

- `analise_iris.R` – código da análise
- `saida_R.txt` – saída do console
- `boxplots_iris.png` – figura
- `Projeto_Final_AED_Iris.docx` – relatório

## Ferramentas e IA

R; Python (SciPy) para conferência numérica. IA utilizada: ChatGPT (OpenAI) e Claude (Anthropic), para estruturar o documento, preparar o código e o README e conferir os números.

## Referências bibliográficas

### Referências físicas — Livros

- MORETTIN, Pedro Alberto; BUSSAB, Wilton de Oliveira. **Estatística básica.** 9. ed. São Paulo: Saraiva, 2017.

- TRIOLA, Mario F. **Introdução à estatística.** 12. ed. Rio de Janeiro: LTC, 2017.

### Artigos científicos

- FISHER, Ronald A. **The use of multiple measurements in taxonomic problems.** Annals of Eugenics, v. 7, p. 179–188, 1936.
  [Acessar artigo](https://doi.org/10.1111/j.1469-1809.1936.tb02137.x)

- HOLM, Sture. **A simple sequentially rejective multiple test procedure.** Scandinavian Journal of Statistics, v. 6, n. 2, p. 65–70, 1979.
  [Acessar artigo](https://www.ime.usp.br/~abe/lista/pdf4R8xPVzCnX.pdf)

### Referências on-line

- R CORE TEAM. **Edgar Anderson’s Iris Data.** Documentação oficial da base de dados Iris.
  [Acessar documentação](https://stat.ethz.ch/R-manual/R-devel/library/datasets/html/iris.html)

- R CORE TEAM. **Student’s t-Test.** Documentação oficial sobre o teste t e sua implementação no R.
  [Acessar documentação](https://stat.ethz.ch/R-manual/R-devel/library/stats/html/t.test.html)

- R CORE TEAM. **Adjust P-values for Multiple Comparisons.** Documentação sobre o ajuste de valores-p, incluindo o método de Holm.
  [Acessar documentação](https://stat.ethz.ch/R-manual/R-devel/library/stats/html/p.adjust.html)

- R CORE TEAM. **Box Plots.** Documentação sobre a construção de gráficos boxplot na linguagem R.
  [Acessar documentação](https://stat.ethz.ch/R-manual/R-devel/library/graphics/html/boxplot.html)

- NIST/SEMATECH. **Critical values and p values.** Engineering Statistics Handbook.
  [Acessar conteúdo](https://www.itl.nist.gov/div898/handbook/prc/section1/prc131.htm)

- SCIKIT-LEARN. **Load Iris.** Documentação da base de dados Iris utilizada para conferência dos dados.
  [Acessar documentação](https://scikit-learn.org/stable/modules/generated/sklearn.datasets.load_iris.html)

### Fundamentação teórica

As referências bibliográficas abrangem os principais conceitos
abordados neste projeto: estatística descritiva, média, mediana,
variância, desvio-padrão, distribuição de dados, boxplots,
testes de hipóteses, nível de significância, erros do tipo I
e II, teste t de Welch e ajuste de Holm para comparações
múltiplas.

A documentação oficial da linguagem R fundamenta a
implementação computacional, enquanto os artigos científicos
complementam a fundamentação histórica e metodológica
da análise estatística.
