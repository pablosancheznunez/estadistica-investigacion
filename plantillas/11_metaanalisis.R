# Capítulo 11. Meta-análisis: combinar estudios
# Estadística para la investigación
# Pablo Sánchez-Núñez (UC3M) · https://doi.org/10.5281/zenodo.24534415
# Licencia del código: MIT · Libro: https://pablosancheznunez.com/estadistica-investigacion/
#
# Script con todo el código del capítulo, para ejecutarlo en RStudio o Positron.
# Los ejercicios tienen huecos (______): complétalos y compara con el libro.

# Descarga de los datos del capítulo a la carpeta datos/
dir.create("datos", showWarnings = FALSE)
if (!file.exists("datos/metaanalisis.csv")) download.file("https://pablosancheznunez.com/estadistica-investigacion/datos/metaanalisis.csv", "datos/metaanalisis.csv", mode = "wb")


# ----------------------------------------------------------------------
# 1. Por qué combinar estudios
# ----------------------------------------------------------------------
m <- read.csv("datos/metaanalisis.csv")
m


# ----------------------------------------------------------------------
# 2. Efectos fijos: una sola verdad
# ----------------------------------------------------------------------
w  <- 1 / m$var_d                           # peso = inverso de la varianza
fe <- sum(w * m$d) / sum(w)                 # efecto combinado
se <- sqrt(1 / sum(w))
round(c(efecto = fe, li = fe - 1.96 * se, ls = fe + 1.96 * se), 3)


# ----------------------------------------------------------------------
# 3. Efectos aleatorios: muchas verdades parecidas
# ----------------------------------------------------------------------
k   <- nrow(m)
Q   <- sum(w * (m$d - fe)^2)                          # heterogeneidad observada
C   <- sum(w) - sum(w^2) / sum(w)
tau2 <- max(0, (Q - (k - 1)) / C)                     # varianza entre estudios
I2  <- max(0, (Q - (k - 1)) / Q) * 100                # % de variación no debida al azar
wr  <- 1 / (m$var_d + tau2)
re  <- sum(wr * m$d) / sum(wr); se_re <- sqrt(1 / sum(wr))
round(c(Q = Q, p_Q = pchisq(Q, k - 1, lower.tail = FALSE), tau2 = tau2, I2 = I2), 3)
round(c(efecto = re, li = re - 1.96 * se_re, ls = re + 1.96 * se_re), 3)


# ----------------------------------------------------------------------
# Ejercicio 11.1
# ----------------------------------------------------------------------
# (preparación del ejercicio)
m <- read.csv("datos/metaanalisis.csv")

# EJERCICIO: completa los huecos ______
w <- 1 / m$var_d
sum(w * m$d) / ______


# ----------------------------------------------------------------------
# 4. El diagrama de bosque
# ----------------------------------------------------------------------
li <- m$d - 1.96 * sqrt(m$var_d); ls <- m$d + 1.96 * sqrt(m$var_d)
y <- rev(seq_len(k)) + 1
op <- par(mar = c(4, 7, 1, 1))
plot(m$d, y, xlim = c(-0.3, 1.3), ylim = c(0.5, k + 1.5), pch = 15, cex = 0.6 + 3 * wr / max(wr),
     yaxt = "n", ylab = "", xlab = "d de Cohen (IC 95 %)", col = "#2a78d6")
segments(li, y, ls, y, col = "#2a78d6")
axis(2, at = c(y, 1), labels = c(m$estudio, "Combinado"), las = 1, cex.axis = 0.8)
polygon(c(re - 1.96 * se_re, re, re + 1.96 * se_re, re), c(1, 1.3, 1, 0.7), col = "#eb6834", border = NA)
abline(v = 0, lty = 2); par(op)


# ----------------------------------------------------------------------
# 5. Sesgo de publicación
# ----------------------------------------------------------------------
plot(m$d, sqrt(m$var_d), ylim = rev(range(c(0, sqrt(m$var_d)))), pch = 19, col = "#2a78d6",
     xlab = "d de Cohen", ylab = "Error típico (más preciso arriba)", main = "Gráfico de embudo")
abline(v = re, lty = 2)
se_seq <- seq(0, max(sqrt(m$var_d)), length.out = 50)
lines(re - 1.96 * se_seq, se_seq, col = "grey50"); lines(re + 1.96 * se_seq, se_seq, col = "grey50")
