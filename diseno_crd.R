# ============================================================
# Diseño Completamente al Azar (DCA)
# Paquete: agricolae
# Tratamientos: 9 | Réplicas: 5 | Unidades experimentales: 45
# ============================================================

library(agricolae)
library(dplyr)

# Definir tratamientos
tratamientos <- c(
  "T1_Control_negativo",
  "T2_Control_quimico",
  "T3_Control_infeccion",
  "T4_Bacillus",
  "T5_Trichoderma",
  "T6_Consorcio",
  "T7_Fusarium_Bacillus",
  "T8_Fusarium_Trichoderma",
  "T9_Fusarium_Consorcio"
)

# Generar diseño completamente al azar
set.seed(8342)
diseno <- design.crd(
  trt = tratamientos,
  r   = 5
)

# Resumen del diseño
cat("=== DISEÑO COMPLETAMENTE AL AZAR (DCA) ===\n")
cat("Tratamientos:", length(tratamientos), "\n")
cat("Réplicas    :", 5, "\n")
cat("Total U.E.  :", length(tratamientos) * 5, "\n\n")

# Libro de campo ordenado por tratamiento y réplica
libro_campo <- diseno$book |>
  rename(
    Unidad_experimental = plots,
    Replica             = r,
    Tratamiento         = tratamientos
  ) |>
  arrange(Tratamiento, Replica)

print(libro_campo)
