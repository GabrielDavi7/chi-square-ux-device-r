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
└── README.md      # Documentação do problema, comandos, resultados e análise teórica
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

### 3. Estatística de Teste e Interpretação

- **Estatística Qui-quadrado ($\chi^2$):** `9.3814`
- **Graus de liberdade ($\text{gl}$):** `2`
- **Valor-$p$ (_p-value_):** `0.00918`
- **Nível de significância ($\alpha$):** `0.05`
- **Decisão:** Rejeita-se $H_0$ ($p = 0{,}00918 < 0{,}05$).

A execução da função `chisq.test()` sobre a tabela de contingência $3 \times 2$ ($n = 240$ usuários) retornou $\chi^2 = 9{,}3814$, com $\text{gl} = 2$ e valor-$p = 0{,}00918$. Como o valor-$p$ é inferior ao nível de significância adotado ($\alpha = 0{,}05$), rejeita-se a hipótese nula ($H_0$) de independência e conclui-se que existe associação estatisticamente significativa entre o tipo de dispositivo utilizado e a avaliação da experiência do usuário.

Observando as diferenças entre frequências observadas e esperadas, bem como as contribuições individuais para a estatística $\chi^2$, nota-se que o grupo de usuários de **Computador** apresentou desempenho superior ao esperado sob independência ($75$ avaliações positivas observadas contra $64{,}58$ esperadas, totalizando $75\%$ de aprovação e respondendo pela maior parcela da estatística de teste). Em contrapartida, **Smartphone** ($60$ positivas observadas contra $64{,}58$ esperadas; $60\%$ de aprovação) e, de forma mais acentuada, **Tablet** ($20$ positivas contra $25{,}83$ esperadas; $50\%$ de aprovação) concentraram proporções de avaliações negativas acima do esperado caso não houvesse associação entre as variáveis.

---

## 🔍 Discussão: Associação Estatística vs. Relação de Causa e Efeito

Embora o teste Qui-quadrado de independência tenha indicado uma associação estatisticamente significativa entre o tipo de dispositivo e a avaliação da experiência do usuário ($\chi^2 = 9{,}3814$; $p = 0{,}00918$), esse resultado não permite afirmar, por si só, que o dispositivo seja a causa direta das avaliações positivas ou negativas.

Na análise estatística, **associação** significa apenas que a distribuição das respostas de uma variável muda conforme as categorias da outra — isto é, a proporção de avaliações positivas e negativas não é uniforme entre Computador, Smartphone e Tablet. Já uma **relação de causa e efeito (causalidade)** exige demonstrar que a alteração no dispositivo provoca diretamente a mudança na experiência do usuário, descartando fatores externos e estabelecendo controle experimental.

No contexto deste problema, os dados provêm de uma tabela de contingência observacional, sem controle sobre variáveis de confusão que podem influenciar simultaneamente a escolha do aparelho e a satisfação relatada. Entre esses fatores estão:

- **Perfil e contexto de uso:** usuários de computador podem acessar o sistema em ambientes de trabalho mais estáveis, enquanto usuários de smartphone ou tablet podem utilizá-lo em deslocamento ou sob conexões móveis mais instáveis.
- **Adequação da interface e complexidade da tarefa:** uma avaliação pior em tablets ou smartphones pode decorrer de falhas de responsividade da aplicação ou do tipo de tarefa executada em telas menores, e não de uma limitação intrínseca do dispositivo em si.
- **Diferenças demográficas ou de familiaridade tecnológica:** grupos distintos de usuários podem preferir determinados aparelhos e ter níveis diferentes de exigência ou habilidade digital.

Portanto, o teste Qui-quadrado é adequado para identificar que existe um padrão de dependência entre o dispositivo e a experiência relatada — apontando onde concentrar melhorias de usabilidade, como nas versões para Tablet e Smartphone —, mas a comprovação de causalidade demandaria um estudo experimental controlado, no qual os mesmos usuários ou grupos aleatorizados avaliassem a plataforma em diferentes dispositivos sob condições padronizadas.

---

## 🔄 Comparação com os Cálculos Manuais

Os resultados obtidos computacionalmente no **R** foram confrontados com a resolução manual passo a passo desenvolvida na etapa analítica do trabalho, apresentando **convergência exata** em todos os parâmetros e etapas intermediárias:

| Métrica / Indicador                      |            Cálculo Manual             |       Software R (`chisq.test`)       | Diferença |
| :--------------------------------------- | :-----------------------------------: | :-----------------------------------: | :-------: |
| Frequências esperadas ($E_{ij}$)         | `64,58` / `35,42` / `25,83` / `14,17` | `64,58` / `35,42` / `25,83` / `14,17` |  `0,00`   |
| Maior contribuição por célula ($O_{12}$) |               `3,0637`                |               `3,0637`                | `0,0000`  |
| Estatística Qui-quadrado ($\chi^2$)      |               `9,3814`                |               `9,3814`                | `0,0000`  |
| Graus de liberdade ($\text{gl}$)         |                  `2`                  |                  `2`                  |    `0`    |
| Valor crítico ($\chi^2_{0,05;\,2}$)      |                `5,991`                |     — _(critério via valor-$p$)_      |     —     |
| Valor-$p$ (_p-value_)                    |               `0,00918`               |               `0,00918`               | `0,00000` |
| Decisão ($\alpha = 0{,}05$)              |           Rejeita-se $H_0$            |           Rejeita-se $H_0$            | Idêntica  |

A ausência de divergências de arredondamento explica-se pelo fato de a resolução manual ter preservado quatro casas decimais nas etapas intermediárias e utilizado a forma fechada $P(\chi^2_2 \ge x) = e^{-x/2}$ para o cálculo exato do valor-$p$ com $\text{gl} = 2$, coincidindo integralmente com a aritmética de dupla precisão do R. Ambas as abordagens confirmam a rejeição de $H_0$ e a existência de associação estatisticamente significativa entre o tipo de dispositivo e a experiência do usuário.
