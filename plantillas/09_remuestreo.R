# Capítulo 9. Remuestreo: *bootstrap* y pruebas de permutación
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
# 2. *Bootstrap* en R
# ----------------------------------------------------------------------
d <- read.csv("datos/estudio.csv")
set.seed(2024)
medianas <- replicate(2000, median(sample(d$nota, replace = TRUE)))
median(d$nota)                       # estimación puntual
quantile(medianas, c(0.025, 0.975))  # intervalo percentil al 95 %
hist(medianas, main = "2000 medianas bootstrap", xlab = "Mediana de la nota", col = "#2a78d6", border = "white")


# ----------------------------------------------------------------------
# Ejercicio 9.1
# ----------------------------------------------------------------------
# (preparación del ejercicio)
d <- read.csv("datos/estudio.csv")

# EJERCICIO: completa los huecos ______
set.seed(1)
medias <- replicate(2000, mean(sample(d$horas, replace = ______)))
quantile(medias, c(0.025, 0.975))


# ----------------------------------------------------------------------
# 3. Pruebas de permutación
# ----------------------------------------------------------------------
obs <- mean(d$nota[d$grupo == "tutoria"]) - mean(d$nota[d$grupo == "control"])
set.seed(2024)
perm <- replicate(5000, {
  g <- sample(d$grupo)                       # barajar las etiquetas
  mean(d$nota[g == "tutoria"]) - mean(d$nota[g == "control"])
})
obs                       # diferencia observada
mean(abs(perm) >= abs(obs))   # valor p bilateral por permutación
t.test(nota ~ grupo, data = d)$p.value   # comparación con la prueba t


# ----------------------------------------------------------------------
# Ejercicio 9.2
# ----------------------------------------------------------------------
# (preparación del ejercicio)
d <- read.csv("datos/estudio.csv")
obs <- median(d$nota[d$grupo == "tutoria"]) - median(d$nota[d$grupo == "control"])

# EJERCICIO: completa los huecos ______
set.seed(7)
perm <- replicate(3000, {
  g <- sample(d$grupo)
  median(d$nota[g == "tutoria"]) - median(d$nota[g == "control"])
})
mean(abs(perm) >= abs(______))
