# Teste Qui-Quadrado de Independência: Dispositivo vs. Experiência do Usuário

Implementação computacional em **R** desenvolvida para o trabalho em grupo da disciplina de **Probabilidade e Estatística** (IFNMG – Campus Montes Claros), referente ao **Tema 5 — Problema 2**.

## 📋 Contexto do Problema

O estudo investiga se existe associação estatisticamente significativa entre o **tipo de dispositivo utilizado** (_Computador_, _Smartphone_ ou _Tablet_) e a **avaliação da experiência do usuário** (_Positiva_ ou _Negativa_) em uma amostra de **240 usuários**, considerando um nível de significância de $\alpha = 0{,}05$.

### Hipóteses do Teste

- **$H_0$ (Hipótese Nula):** O tipo de dispositivo e a avaliação da experiência do usuário são variáveis independentes (não há associação).
- **$H_1$ (Hipótese Alternativa):** Existe associação entre o tipo de dispositivo e a avaliação da experiência do usuário.

---

## 🗂️ Estrutura do Repositório

```text
chi-square-ux-device-r/
├── problema-2.R   # Script principal com a tabela de contingência, teste Qui-quadrado e saída formatada
└── README.md      # Documentação do problema, comandos e resultados
```

---

## ⚙️ Como Executar

1. Certifique-se de ter o **R** instalado em sua máquina.
2. Clone este repositório ou acesse a pasta do projeto pelo terminal/console do R.
3. Execute o script sem eco de código para visualizar a saída formatada:

```r
source("problema-2.R", echo = FALSE)
```

---

## 💻 Explicação dos Comandos Utilizados (`problema-2.R`)

- **`matrix(..., nrow = 3, byrow = TRUE, dimnames = ...)`**: cria a tabela de contingência $3 \times 2$ com as frequências observadas preenchidas por linha e atribui os rótulos das categorias de dispositivos e avaliações.
- **`chisq.test(tabela_obs)`**: executa o teste Qui-quadrado de independência de Pearson sobre a tabela de contingência (sem correção de continuidade de Yates, aplicável apenas a tabelas $2 \times 2$).
- **`teste_chi$expected`**: extrai a matriz de frequências esperadas sob a hipótese nula de independência ($E_{ij} = \frac{\text{Total Linha}_i \times \text{Total Coluna}_j}{N}$), permitindo verificar o pressuposto de que todas as células esperadas são $\ge 5$.
- **`(tabela_obs - freq_esp)^2 / freq_esp`**: calcula a contribuição individual de cada célula para a estatística total $\chi^2$.
- **`addmargins()`, `round()`, `data.frame()`, `cat()` e `sprintf()`**: organizam os totais marginais, arredondam os valores e formatam a saída exibida no console.

---

## 📊 Resultados Obtidos no R

### 1. Tabela de Contingência Observada (com totais marginais)

| Dispositivo    | Experiência Positiva | Experiência Negativa |  Total  |
| :------------- | :------------------: | :------------------: | :-----: |
| **Computador** |          75          |          25          | **100** |
| **Smartphone** |          60          |          40          | **100** |
| **Tablet**     |          20          |          20          | **40**  |
| **Total**      |       **155**        |        **85**        | **240** |

### 2. Frequências Esperadas sob $H_0$ e Contribuição por Célula

| Dispositivo | Experiência | Observada ($O$) | Esperada ($E$) | Contribuição $\frac{(O - E)^2}{E}$ |
| :---------- | :---------- | :-------------: | :------------: | :--------------------------------: |
| Computador  | Positiva    |       75        |     64,58      |               1,6801               |
| Computador  | Negativa    |       25        |     35,42      |               3,0637               |
| Smartphone  | Positiva    |       60        |     64,58      |               0,3253               |
| Smartphone  | Negativa    |       40        |     35,42      |               0,5931               |
| Tablet      | Positiva    |       20        |     25,83      |               1,3172               |
| Tablet      | Negativa    |       20        |     14,17      |               2,4020               |

> **Verificação de pressuposto:** Todas as frequências esperadas são superiores a $5$ (a menor é $14{,}17$), validando a aplicação do teste Qui-quadrado de Pearson.

### 3. Estatística de Teste e Decisão

- **Estatística Qui-quadrado ($\chi^2$):** `9.3814`
- **Graus de liberdade ($\text{gl}$):** `2`
- **Valor-$p$ (_p-value_):** `0.00918`
- **Nível de significância ($\alpha$):** `0.05`
- **Decisão:** Como $p = 0{,}00918 < 0{,}05$, **rejeita-se $H_0$**. Há evidência estatística de associação entre o tipo de dispositivo utilizado e a experiência relatada pelo usuário (destacando-se maior proporção de avaliações positivas no Computador e maior concentração relativa de avaliações negativas no Tablet e no Smartphone).

---

## 🧠 Detalhamento dos Comandos do Script (`problema-2.R`)

Abaixo está a explicação de cada bloco e função utilizada na implementação em **R**:

- **`matrix(c(...), nrow = 3, byrow = TRUE, dimnames = list(...))`**: cria a matriz bidimensional `tabela_obs` com `3` linhas (dispositivos) e `2` colunas (avaliações de experiência). O argumento `byrow = TRUE` garante que os valores sejam preenchidos linha por linha, e `dimnames` já nomeia os eixos e as categorias.
- **`chisq.test(tabela_obs)`**: executa o teste Qui-quadrado de independência de Pearson sobre a tabela de contingência e armazena em `teste_chi` os resultados do teste, incluindo a estatística de teste (`statistic`), os graus de liberdade (`parameter`), o valor-$p$ (`p.value`) e as frequências esperadas (`expected`). Em tabelas $3 \times 2$, não há correção de continuidade de Yates.
- **`teste_chi$expected`**: acessa a matriz de frequências esperadas sob a hipótese nula de independência ($H_0$), calculada por $E_{ij} = \frac{(\text{Total da linha } i) \times (\text{Total da coluna } j)}{n}$. Permite conferir o pressuposto de que as frequências esperadas são adequadas (em geral, $\ge 5$).
- **`(tabela_obs - freq_esp)^2 / freq_esp`**: calcula a contribuição de cada célula para a estatística Qui-quadrado total. A soma das seis células resulta exatamente no valor de $\chi^2$ (`9.3814`).
- **`data.frame(...)`, `rep()`, `as.vector()`, `round()` e `order()`**: montam a tabela consolidada `resumo_celulas` reunindo dispositivo, experiência, frequência observada, frequência esperada arredondada (`2` casas decimais) e contribuição para $\chi^2$ (`4` casas decimais), ordenando as linhas por dispositivo para facilitar a leitura.
- **`addmargins(tabela_obs)`**: adiciona as somas marginais de linhas, colunas e o total geral da amostra ($n = 240$) à tabela observada no momento da impressão.
- **`print(..., row.names = FALSE)`**: imprime as tabelas no console, omitindo a coluna numérica automática de índices das linhas em `resumo_celulas`.
- **`cat()`, `sprintf()` e `ifelse()`**: formatam os títulos, alinham os valores numéricos do resumo final (`X-squared`, `df` e `p-value`) e exibem automaticamente a decisão estatística comparando `p-value` com o nível de significância $\alpha = 0{,}05$.

## 🔄 Comparação com os Cálculos Manuais _(Em atualização)_

> _Seção reservada para comparar os resultados computacionais obtidos no R com a resolução manual desenvolvida pela equipe (verificando equivalência de $\chi^2$, graus de liberdade, frequências esperadas e eventuais diferenças de arredondamento)._
