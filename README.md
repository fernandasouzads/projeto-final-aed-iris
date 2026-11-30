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
