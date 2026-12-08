# ==============================================================================
# Problema 2 - Teste Qui-Quadrado de Independência de Pearson
# Variáveis: Dispositivo (Computador, Smartphone, Tablet) x Experiência (Positiva, Negativa)
# ==============================================================================

# Rscript problema-2.R
  # pode ser usado para rodar tbm

tabela_obs <- matrix(
  c(75, 25,
    60, 40,
    20, 20),
  nrow = 3,
  byrow = TRUE,
  dimnames = list(
    Dispositivo = c("Computador", "Smartphone", "Tablet"),
    Experiencia = c("Positiva", "Negativa")
  )
)

teste_chi <- chisq.test(tabela_obs)
freq_esp  <- teste_chi$expected
contrib   <- (tabela_obs - freq_esp)^2 / freq_esp

resumo_celulas <- data.frame(
  Dispositivo       = rep(rownames(tabela_obs), times = ncol(tabela_obs)),
  Experiencia       = rep(colnames(tabela_obs), each = nrow(tabela_obs)),
  Observada         = as.vector(tabela_obs),
  Esperada          = round(as.vector(freq_esp), 2),
  Contribuicao_Chi2 = round(as.vector(contrib), 4)
)
resumo_celulas <- resumo_celulas[order(resumo_celulas$Dispositivo), ]

cat("\n=============== TABELA OBSERVADA (COM TOTAIS) ===============\n")
print(addmargins(tabela_obs))

cat("\n================ FREQUENCIAS ESPERADAS SOB H0 ===============\n")
print(round(freq_esp, 2))

cat("\n================== DETALHAMENTO POR CELULA ==================\n")
print(resumo_celulas, row.names = FALSE)

cat("\n=============================================================\n")

cat("                      RESUMO DO TESTE ")

cat("\n=============================================================\n")
cat(sprintf("X-squared : %.4f\n", teste_chi$statistic))
cat(sprintf("df        : %d\n", teste_chi$parameter))
cat(sprintf("p-value   : %.5f\n", teste_chi$p.value))
cat(sprintf("Decisao   : %s\n\n",
    ifelse(teste_chi$p.value < 0.05,
           "Rejeita-se H0 (ha associacao a 5%)",
           "Nao se rejeita H0")))