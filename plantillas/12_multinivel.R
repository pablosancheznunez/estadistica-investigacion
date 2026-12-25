# Capítulo 12. Datos agrupados: modelos multinivel
# Estadística para la investigación
# Pablo Sánchez-Núñez (UC3M) · https://doi.org/10.5281/zenodo.24534415
# Licencia del código: MIT · Libro: https://pablosancheznunez.com/estadistica-investigacion/
#
# Script con todo el código del capítulo, para ejecutarlo en RStudio o Positron.
# Los ejercicios tienen huecos (______): complétalos y compara con el libro.

# Descarga de los datos del capítulo a la carpeta datos/
dir.create("datos", showWarnings = FALSE)
if (!file.exists("datos/centros.csv")) download.file("https://pablosancheznunez.com/estadistica-investigacion/datos/centros.csv", "datos/centros.csv", mode = "wb")


# ----------------------------------------------------------------------
# 2. ¿Cuánto se parecen? La correlación intraclase
# ----------------------------------------------------------------------
d <- read.csv("datos/centros.csv")
a <- anova(lm(nota ~ centro, data = d))
msb <- a["centro", "Mean Sq"]; msw <- a["Residuals", "Mean Sq"]; n <- 20
var_entre <- (msb - msw) / n
c(var_entre = var_entre, var_dentro = msw, ICC = var_entre / (var_entre + msw))


# ----------------------------------------------------------------------
# Ejercicio 12.1
# ----------------------------------------------------------------------
# (preparación del ejercicio)
d <- read.csv("datos/centros.csv")
a <- anova(lm(nota ~ centro, data = d))
msb <- a["centro", "Mean Sq"]; msw <- a["Residuals", "Mean Sq"]
icc <- ((msb - msw) / 20) / ((msb - msw) / 20 + msw)

# EJERCICIO: completa los huecos ______
1 + (20 - 1) * ______


# ----------------------------------------------------------------------
# 3. Tres formas de analizar datos agrupados
# ----------------------------------------------------------------------
# 1. Ignorar la agrupación (análisis ingenuo)
round(coef(summary(lm(nota ~ horas + privado, data = d)))["privadosi", 1:2], 3)
# 2. Agregar por centro (30 observaciones)
m <- aggregate(cbind(nota, horas) ~ centro + privado, data = d, FUN = mean)
round(coef(summary(lm(nota ~ horas + privado, data = m)))["privadosi", 1:2], 3)


# ----------------------------------------------------------------------
# Ejercicio 12.2
# ----------------------------------------------------------------------
# (preparación del ejercicio)
d <- read.csv("datos/centros.csv")

# EJERCICIO: completa los huecos ______
m_fe <- lm(nota ~ horas + ______, data = d)
coef(m_fe)["horas"]
