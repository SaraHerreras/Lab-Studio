#Paso 1: configuración inicial
energia <- c("renovable","renovable","renovable", "renovable", "renovable", "renovable","renovable", "renovable", "renovable","renovable","no renovable", "no renovable", "no renovable","no renovable", "no renovable", "no renovable", "no renovable", "no renovable","no renovable","no renovable")
consumo <- c(23, 45, 34, 87, 100, NA, NA, 120, 56, 34, 23, 14, 40, 33, 55, NA, NA, NA, 34, 45)
costo_kwh <- c(0.12, 0.15, 0.10, 0.3, 0.4, 0.17, 0.18, 0.16, 0.24, 0.25, 0.11, 0.1, 0.167, 0.22, 0.09, 0.115, 0.109, 0.183, 0.221, 0.136)

#Paso 2: limpieza de datos
consumo[is.na(consumo)] <- median(consumo, na.rm = TRUE)

#Paso 3: creación del dataframe
df_consumo <- data.frame(energia = energia, consumo = consumo, costo_kwh = costo_kwh)

#Paso 4: cálculos
costo_total <-c(consumo * costo_kwh)
df_consumo <- cbind(df_consumo, costo_total)

total_consumo_rev <- sum(df_consumo$consumo[df_consumo$energia == "renovable"])
total_consumo_norev <- sum(df_consumo$consumo[df_consumo$energia == "no renovable"])
costo_total_rev <- sum(df_consumo$costo_total[df_consumo$energia == "renovable"])
costo_total_norev <- sum(df_consumo$costo_total[df_consumo$energia == "no renovable"])

costo_medio_rev <- mean(df_consumo$consumo[df_consumo$energia == "renovable"])
costo_medio_norev <- mean(df_consumo$consumo[df_consumo$energia == "no renovable"])

ganancia <-c(df_consumo$costo_total * 1.1)
df_consumo <- cbind(df_consumo, ganancia)

#Paso 5: resumen
ordenado <- order(df_consumo$costo_total, decreasing = TRUE)
top_3_costos <- head(ordenado, 3)

resumen_energia <- list(ordenado, total_consumo_rev, total_consumo_norev, costo_total_rev, costo_total_norev, top_3_costos)
