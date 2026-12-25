# Capítulo 13. Medir con escalas: fiabilidad y análisis factorial
# Estadística para la investigación
# Pablo Sánchez-Núñez (UC3M) · https://doi.org/10.5281/zenodo.24534415
# Licencia del código: MIT · Libro: https://pablosancheznunez.com/estadistica-investigacion/
#
# Script con todo el código del capítulo, para ejecutarlo en RStudio o Positron.
# Los ejercicios tienen huecos (______): complétalos y compara con el libro.

# Descarga de los datos del capítulo a la carpeta datos/
dir.create("datos", showWarnings = FALSE)
if (!file.exists("datos/escala.csv")) download.file("https://pablosancheznunez.com/estadistica-investigacion/datos/escala.csv", "datos/escala.csv", mode = "wb")


# ----------------------------------------------------------------------
# 2. Los datos
# ----------------------------------------------------------------------
E <- read.csv("datos/escala.csv")
head(E, 3)
round(cor(E), 2)


# ----------------------------------------------------------------------
# 3. Fiabilidad: alfa y omega
# ----------------------------------------------------------------------
alfa <- function(X) { k <- ncol(X); k / (k - 1) * (1 - sum(apply(X, 2, var)) / var(rowSums(X))) }
round(c(satisfaccion = alfa(E[, 1:4]), carga = alfa(E[, 5:8]), carga_sin_b4 = alfa(E[, 5:7])), 2)


# ----------------------------------------------------------------------
# Las limitaciones del alfa
# ----------------------------------------------------------------------
f1 <- factanal(E[, 1:4], factors = 1)
l <- f1$loadings[, 1]
round(l, 2)
round(sum(l)^2 / (sum(l)^2 + sum(1 - l^2)), 2)   # omega


# ----------------------------------------------------------------------
# Ejercicio 13.1
# ----------------------------------------------------------------------
# (preparación del ejercicio)
E <- read.csv("datos/escala.csv")
alfa <- function(X) { k <- ncol(X); k / (k - 1) * (1 - sum(apply(X, 2, var)) / var(rowSums(X))) }

# EJERCICIO: completa los huecos ______
alfa(E[, c("b1", "b2", "______")])


# ----------------------------------------------------------------------
# 4. ¿Cuántas dimensiones? Análisis factorial
# ----------------------------------------------------------------------
fa2 <- factanal(E, factors = 2, rotation = "promax")
print(fa2$loadings, cutoff = 0.3)


# ----------------------------------------------------------------------
# Ejercicio 13.2
# ----------------------------------------------------------------------
# (preparación del ejercicio)
E <- read.csv("datos/escala.csv")
fa2 <- factanal(E, factors = 2, rotation = "promax")
L <- unclass(fa2$loadings)

# EJERCICIO: completa los huecos ______
L["______", 2]
