# Capítulo 10. Más allá de la recta: regresión logística y de Poisson
# Estadística para la investigación
# Pablo Sánchez-Núñez (UC3M) · https://doi.org/10.5281/zenodo.24534415
# Licencia del código: MIT · Libro: https://pablosancheznunez.com/estadistica-investigacion/
#
# Script con todo el código del capítulo, para ejecutarlo en RStudio o Positron.
# Los ejercicios tienen huecos (______): complétalos y compara con el libro.

# Descarga de los datos del capítulo a la carpeta datos/
dir.create("datos", showWarnings = FALSE)
if (!file.exists("datos/articulos.csv")) download.file("https://pablosancheznunez.com/estadistica-investigacion/datos/articulos.csv", "datos/articulos.csv", mode = "wb")
if (!file.exists("datos/estudio.csv")) download.file("https://pablosancheznunez.com/estadistica-investigacion/datos/estudio.csv", "datos/estudio.csv", mode = "wb")


# ----------------------------------------------------------------------
# 2. Regresión logística: respuestas sí/no
# ----------------------------------------------------------------------
d <- read.csv("datos/estudio.csv")
d$aprueba <- as.integer(d$nota >= 5)
m <- glm(aprueba ~ horas + grupo, data = d, family = binomial)
summary(m)$coefficients
round(exp(coef(m)), 2)                 # odds ratios
round(exp(confint.default(m)), 2)      # IC 95 % (aproximación de Wald)


# ----------------------------------------------------------------------
# Las *odds ratios* no son riesgos relativos
# ----------------------------------------------------------------------
nuevos <- data.frame(horas = c(8, 14, 20, 8, 14, 20), grupo = rep(c("control", "tutoria"), each = 3))
nuevos$prob_aprobar <- round(predict(m, newdata = nuevos, type = "response"), 2)
nuevos


# ----------------------------------------------------------------------
# Ejercicio 10.1
# ----------------------------------------------------------------------
# (preparación del ejercicio)
d <- read.csv("datos/estudio.csv")
d$aprueba <- as.integer(d$nota >= 5)
m <- glm(aprueba ~ horas + grupo, data = d, family = binomial)

# EJERCICIO: completa los huecos ______
______(coef(m)["horas"])


# ----------------------------------------------------------------------
# 3. Regresión de Poisson: recuentos
# ----------------------------------------------------------------------
a <- read.csv("datos/articulos.csv")
p <- glm(citas ~ autores + abierto + antiguedad, data = a, family = poisson)
round(exp(coef(p)), 3)          # razones de tasas


# ----------------------------------------------------------------------
# La sobredispersión
# ----------------------------------------------------------------------
c(media = mean(a$citas), varianza = var(a$citas))
sum(residuals(p, type = "pearson")^2) / p$df.residual   # dispersión: debería rondar 1

q <- glm(citas ~ autores + abierto + antiguedad, data = a, family = quasipoisson)
cbind(poisson = round(sqrt(diag(vcov(p))), 3), quasipoisson = round(sqrt(diag(vcov(q))), 3))   # errores típicos


# ----------------------------------------------------------------------
# Ejercicio 10.2
# ----------------------------------------------------------------------
# (preparación del ejercicio)
a <- read.csv("datos/articulos.csv")
p <- glm(citas ~ autores + abierto + antiguedad, data = a, family = poisson)

# EJERCICIO: completa los huecos ______
sum(residuals(p, type = "pearson")^2) / p$______
