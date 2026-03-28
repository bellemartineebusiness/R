# ============================================================
# Restaurang Demo - En enkel demonstration i R
# ============================================================
# Detta skript visar grundläggande R-funktioner med ett
# restaurangexempel på svenska.
# ============================================================

# --- Meny ---

meny <- data.frame(
  rätt       = c("Köttbullar med potatismos", "Laxfilé med dillsås",
                 "Vegetarisk lasagne", "Pannkakor med sylt",
                 "Ostkaka med hjortronsylt"),
  kategori   = c("Huvudrätt", "Huvudrätt", "Huvudrätt",
                 "Dessert",   "Dessert"),
  pris_kr    = c(145, 185, 135, 75, 85),
  stringsAsFactors = FALSE
)

cat("=== MENY ===\n")
print(meny)

# --- Beställningar under en vecka ---

dagar <- c("Måndag", "Tisdag", "Onsdag", "Torsdag", "Fredag",
           "Lördag", "Söndag")

beställningar <- data.frame(
  dag             = dagar,
  antal_gäster    = c(32, 28, 35, 40, 55, 78, 60),
  stringsAsFactors = FALSE
)

cat("\n=== ANTAL GÄSTER PER DAG ===\n")
print(beställningar)

# --- Enkla statistikberäkningar ---

cat("\n=== STATISTIK ===\n")
cat(sprintf("Snitt antal gäster per dag : %.1f\n",
            mean(beställningar$antal_gäster)))
cat(sprintf("Max antal gäster (en dag)  : %d\n",
            max(beställningar$antal_gäster)))
cat(sprintf("Min antal gäster (en dag)  : %d\n",
            min(beställningar$antal_gäster)))
cat(sprintf("Totalt antal gäster i veckan: %d\n",
            sum(beställningar$antal_gäster)))

# --- Omsättningsuppskattning ---
# Antar att varje gäst i snitt beställer en huvudrätt + en dessert

snitt_pris_huvudrätt <- mean(meny$pris_kr[meny$kategori == "Huvudrätt"])
snitt_pris_dessert   <- mean(meny$pris_kr[meny$kategori == "Dessert"])
snitt_per_gäst       <- snitt_pris_huvudrätt + snitt_pris_dessert

beställningar$omsättning_kr <- beställningar$antal_gäster * snitt_per_gäst

cat("\n=== UPPSKATTAD OMSÄTTNING PER DAG (kr) ===\n")
print(beställningar[, c("dag", "antal_gäster", "omsättning_kr")])

cat(sprintf("\nTotal veckoomsättning: %.0f kr\n",
            sum(beställningar$omsättning_kr)))

# --- Stapeldiagram över antal gäster ---

diagramfil <- paste0("gäster_per_dag_", format(Sys.time(), "%Y%m%d_%H%M%S"), ".png")
png(diagramfil, width = 700, height = 450)
barplot(
  beställningar$antal_gäster,
  names.arg = beställningar$dag,
  col       = "steelblue",
  main      = "Antal gäster per dag",
  xlab      = "Dag",
  ylab      = "Antal gäster",
  las       = 2
)
dev.off()
cat(sprintf("\nDiagram sparat som '%s'\n", diagramfil))

cat("\nDemon är klar. Välkommen till vår restaurang!\n")
