# Capítulo 8. Datos categóricos: tablas, riesgos y odds
# Estadística para la investigación
# Pablo Sánchez-Núñez (UC3M) · https://doi.org/10.5281/zenodo.24534415
# Licencia del código: MIT · Libro: https://pablosancheznunez.com/estadistica-investigacion/
#
# Script con todo el código del capítulo, para ejecutarlo en RStudio o Positron.
# Los ejercicios tienen huecos (______): complétalos y compara con el libro.

# Descarga de los datos del capítulo a la carpeta datos/
dir.create("datos", showWarnings = FALSE)
if (!file.exists("datos/estudio.csv")) download.file("https://pablosancheznunez.com/estadistica-investigacion/datos/estudio.csv", "datos/estudio.csv", mode = "wb")


# ----------------------------------------------------------------------
# 1. De los datos a la tabla
# ----------------------------------------------------------------------
d <- read.csv("datos/estudio.csv")
d$resultado <- ifelse(d$nota >= 5, "aprueba", "suspende")
tabla <- table(grupo = d$grupo, resultado = d$resultado)
tabla

round(prop.table(tabla, margin = 1), 2)   # margin = 1: proporciones por fila


# ----------------------------------------------------------------------
# 3. ¿Puede deberse al azar? Chi-cuadrado y Fisher
# ----------------------------------------------------------------------
prueba <- chisq.test(tabla)
prueba$expected   # lo que esperaríamos si la tutoría no influyera
prueba

prop.test(x = c(51, 45), n = c(60, 60))   # diferencia de proporciones con su IC 95 %


# ----------------------------------------------------------------------
# Ejercicio 8.1
# ----------------------------------------------------------------------
# (preparación del ejercicio)
d <- read.csv("datos/estudio.csv")
d$resultado <- ifelse(d$nota >= 5, "aprueba", "suspende")
tabla <- table(grupo = d$grupo, resultado = d$resultado)
p_tut <- tabla["tutoria", "aprueba"] / sum(tabla["tutoria", ])
p_con <- tabla["control", "aprueba"] / sum(tabla["control", ])

# EJERCICIO: completa los huecos ______
p_tut / ______


# ----------------------------------------------------------------------
# Ejercicio 8.2
# ----------------------------------------------------------------------
# (preparación del ejercicio)
d <- read.csv("datos/estudio.csv")
d$resultado <- ifelse(d$nota >= 5, "aprueba", "suspende")
tabla <- table(grupo = d$grupo, resultado = d$resultado)

# EJERCICIO: completa los huecos ______
odds_tut <- tabla["tutoria", "aprueba"] / tabla["tutoria", "suspende"]
odds_con <- tabla["control", "aprueba"] / tabla["control", "suspende"]
odds_tut / ______
