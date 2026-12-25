# Capítulo 15. Datos perdidos
# Estadística para la investigación
# Pablo Sánchez-Núñez (UC3M) · https://doi.org/10.5281/zenodo.24534415
# Licencia del código: MIT · Libro: https://pablosancheznunez.com/estadistica-investigacion/
#
# Script con todo el código del capítulo, para ejecutarlo en RStudio o Positron.
# Los ejercicios tienen huecos (______): complétalos y compara con el libro.


# ----------------------------------------------------------------------
# 2. Una simulación: qué pasa con cada método
# ----------------------------------------------------------------------
set.seed(2026)
n <- 1000
horas <- rnorm(n, 10, 3)
nota <- 4 + 0.2 * horas + rnorm(n, 0, 1)
c(media_real = mean(nota))

# MAR: quienes estudian poco tienden a no declarar la nota (la pérdida depende de horas)
p_mar <- plogis(-(horas - 9))
nota_mar <- ifelse(runif(n) < p_mar, NA, nota)
# MNAR: quienes tienen notas bajas tienden a no declararla (depende de la propia nota)
p_mnar <- plogis(-(nota - 6) * 2)
nota_mnar <- ifelse(runif(n) < p_mnar, NA, nota)
round(c(perdidos_MAR = mean(is.na(nota_mar)), perdidos_MNAR = mean(is.na(nota_mnar))), 2)
round(c(media_cc_MAR = mean(nota_mar, na.rm = TRUE), media_cc_MNAR = mean(nota_mnar, na.rm = TRUE)), 2)


# ----------------------------------------------------------------------
# Imputación por la media: una mala idea
# ----------------------------------------------------------------------
imp_media <- ifelse(is.na(nota_mar), mean(nota_mar, na.rm = TRUE), nota_mar)
round(c(sd_real = sd(nota), sd_imputada_media = sd(imp_media)), 2)
round(cor(horas, nota), 2); round(cor(horas, imp_media), 2)   # la correlación se atenúa


# ----------------------------------------------------------------------
# Imputación por regresión con error
# ----------------------------------------------------------------------
obs <- !is.na(nota_mar)
m <- lm(nota_mar ~ horas, subset = obs)
pred <- predict(m, newdata = data.frame(horas = horas[!obs])) + rnorm(sum(!obs), 0, sigma(m))
imp_reg <- nota_mar; imp_reg[!obs] <- pred
round(c(real = mean(nota), casos_completos = mean(nota_mar, na.rm = TRUE), imputacion = mean(imp_reg)), 2)


# ----------------------------------------------------------------------
# Ejercicio 15.1
# ----------------------------------------------------------------------
# (preparación del ejercicio)
set.seed(2026)
n <- 1000; horas <- rnorm(n, 10, 3); nota <- 4 + 0.2 * horas + rnorm(n, 0, 1)
nota_mar <- ifelse(runif(n) < plogis(-(horas - 9)), NA, nota)

# EJERCICIO: completa los huecos ______
mean(______(nota_mar))


# ----------------------------------------------------------------------
# Ejercicio 15.2
# ----------------------------------------------------------------------
# (preparación del ejercicio)
set.seed(2026)
n <- 1000; horas <- rnorm(n, 10, 3); nota <- 4 + 0.2 * horas + rnorm(n, 0, 1)
nota_mar <- ifelse(runif(n) < plogis(-(horas - 9)), NA, nota)
imp_media <- ifelse(is.na(nota_mar), mean(nota_mar, na.rm = TRUE), nota_mar)

# EJERCICIO: completa los huecos ______
______(imp_media)
