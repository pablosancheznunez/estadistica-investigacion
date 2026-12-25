# Capítulo 14. Tiempo hasta un evento: análisis de supervivencia
# Estadística para la investigación
# Pablo Sánchez-Núñez (UC3M) · https://doi.org/10.5281/zenodo.24534415
# Licencia del código: MIT · Libro: https://pablosancheznunez.com/estadistica-investigacion/
#
# Script con todo el código del capítulo, para ejecutarlo en RStudio o Positron.
# Los ejercicios tienen huecos (______): complétalos y compara con el libro.

# Descarga de los datos del capítulo a la carpeta datos/
dir.create("datos", showWarnings = FALSE)
if (!file.exists("datos/tesis.csv")) download.file("https://pablosancheznunez.com/estadistica-investigacion/datos/tesis.csv", "datos/tesis.csv", mode = "wb")


# ----------------------------------------------------------------------
# 1. Preguntas sobre «cuándo»
# ----------------------------------------------------------------------
d <- read.csv("datos/tesis.csv")
head(d)
table(defendida = d$defendida)
tapply(d$meses[d$defendida == 1], d$beca[d$defendida == 1], median)   # ¡sesgado!


# ----------------------------------------------------------------------
# 2. La curva de Kaplan-Meier
# ----------------------------------------------------------------------
km <- function(t, e) {
  ts <- sort(unique(t[e == 1])); s <- 1; S <- numeric(length(ts))
  for (i in seq_along(ts)) {
    n <- sum(t >= ts[i]); di <- sum(t == ts[i] & e == 1)
    s <- s * (1 - di / n); S[i] <- s
  }
  data.frame(meses = ts, sin_defender = S)
}
k_si <- km(d$meses[d$beca == "si"], d$defendida[d$beca == "si"])
k_no <- km(d$meses[d$beca == "no"], d$defendida[d$beca == "no"])
plot(stepfun(k_si$meses, c(1, k_si$sin_defender)), do.points = FALSE, col = "#2a78d6", lwd = 2,
     xlim = c(0, 72), ylim = c(0, 1), xlab = "Meses desde el inicio", ylab = "Proporción sin defender", main = "")
lines(stepfun(k_no$meses, c(1, k_no$sin_defender)), do.points = FALSE, col = "#eb6834", lwd = 2)
abline(h = 0.5, lty = 2); legend("bottomleft", c("Con beca", "Sin beca"), col = c("#2a78d6", "#eb6834"), lwd = 2, bty = "n")


# ----------------------------------------------------------------------
# Ejercicio 14.1
# ----------------------------------------------------------------------
# (preparación del ejercicio)
d <- read.csv("datos/tesis.csv")
km <- function(t, e) {
  ts <- sort(unique(t[e == 1])); s <- 1; S <- numeric(length(ts))
  for (i in seq_along(ts)) { n <- sum(t >= ts[i]); di <- sum(t == ts[i] & e == 1); s <- s * (1 - di / n); S[i] <- s }
  data.frame(meses = ts, sin_defender = S)
}
k_si <- km(d$meses[d$beca == "si"], d$defendida[d$beca == "si"])

# EJERCICIO: completa los huecos ______
k_si$meses[which(k_si$sin_defender <= ______)[1]]


# ----------------------------------------------------------------------
# Ejercicio 14.2
# ----------------------------------------------------------------------
# (preparación del ejercicio)
d <- read.csv("datos/tesis.csv")
km <- function(t, e) {
  ts <- sort(unique(t[e == 1])); s <- 1; S <- numeric(length(ts))
  for (i in seq_along(ts)) { n <- sum(t >= ts[i]); di <- sum(t == ts[i] & e == 1); s <- s * (1 - di / n); S[i] <- s }
  data.frame(meses = ts, sin_defender = S)
}
k_si <- km(d$meses[d$beca == "si"], d$defendida[d$beca == "si"])

# EJERCICIO: completa los huecos ______
k_si$sin_defender[max(which(k_si$meses <= ______))]
