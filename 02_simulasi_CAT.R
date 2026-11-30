# LANGKAH 2: MEMBANDINGKAN CAT DAN TES TETAP
# Jalankan 01_kalibrasi_item.R terlebih dahulu.
# Simulasi 500 peserta dapat memerlukan beberapa menit.

library(mirt)
library(mirtCAT)
model_item <- readRDS("model_item.rds")
set.seed(2026)

# 1. Bangkitkan kemampuan dan pola respons 500 peserta baru.
# Pola respons yang sama digunakan pada ketiga kondisi agar sebanding.
jumlah_peserta <- 500
theta_benar <- matrix(rnorm(jumlah_peserta), ncol = 1)
pola_respons <- generate_pattern(model_item, Theta = theta_benar)
jumlah_item <- ncol(pola_respons)

# 2. Jalankan CAT dengan target SE 0,30, minimal 10 dan maksimal 40 item.
# MI = pemilihan item berdasarkan informasi maksimum; EAP = metode estimasi.
hasil_CAT <- mirtCAT(mo = model_item, local_pattern = pola_respons,
  method = "EAP", criteria = "MI", start_item = "MI",
  design = list(min_SEM = 0.30, min_items = 10, max_items = 40))

# 3. Jalankan CAT yang selalu berhenti pada 20 item.
hasil_CAT20 <- mirtCAT(mo = model_item, local_pattern = pola_respons,
  method = "EAP", criteria = "MI", start_item = "MI",
  design = list(min_items = 20, max_items = 20))

# 4. Pilih 20 item yang paling informatif pada theta = 0 sebagai tes tetap.
informasi_theta0 <- rep(NA_real_, jumlah_item)
for (i in seq_len(jumlah_item)) {
  item <- extract.item(model_item, i)
  informasi_theta0[i] <- iteminfo(item, Theta = matrix(0))
}
item_tetap <- order(informasi_theta0, decreasing = TRUE)[1:20]

# Item di luar tes tetap ditandai NA karena tidak disajikan, bukan salah.
respons_tetap <- pola_respons
respons_tetap[, -item_tetap] <- NA
skor_tetap <- fscores(model_item, response.pattern = respons_tetap, method = "EAP")

# 5. Gabungkan hasil setiap peserta dalam satu tabel.
hasil <- data.frame(
  peserta = seq_len(jumlah_peserta), theta_benar = theta_benar[, 1],
  theta_tetap = skor_tetap[, "F1"], theta_CAT20 = NA_real_,
  theta_CAT = NA_real_, SE_CAT = NA_real_, item_CAT = NA_integer_)

for (p in seq_len(jumlah_peserta)) {
  hasil$theta_CAT20[p] <- hasil_CAT20[[p]]$thetas[1]
  hasil$theta_CAT[p] <- hasil_CAT[[p]]$thetas[1]
  hasil$SE_CAT[p] <- hasil_CAT[[p]]$SE_thetas[1]
  hasil$item_CAT[p] <- length(hasil_CAT[[p]]$items_answered)
}

# 6. Hitung bias, RMSE, korelasi, dan rata-rata panjang tes.
bias <- c(mean(hasil$theta_tetap - hasil$theta_benar),
          mean(hasil$theta_CAT20 - hasil$theta_benar),
          mean(hasil$theta_CAT - hasil$theta_benar))
RMSE <- c(sqrt(mean((hasil$theta_tetap - hasil$theta_benar)^2)),
          sqrt(mean((hasil$theta_CAT20 - hasil$theta_benar)^2)),
          sqrt(mean((hasil$theta_CAT - hasil$theta_benar)^2)))
korelasi <- c(cor(hasil$theta_tetap, hasil$theta_benar),
              cor(hasil$theta_CAT20, hasil$theta_benar),
              cor(hasil$theta_CAT, hasil$theta_benar))
ringkasan <- data.frame(
  jenis_tes = c("Tes tetap 20 item", "CAT 20 item", "CAT target SE 0,30"),
  bias = bias, RMSE = RMSE, korelasi = korelasi,
  rata_item = c(20, 20, mean(hasil$item_CAT)))
print(ringkasan, digits = 3)

# Target SE tidak selalu tercapai karena batas maksimal 40 item tetap berlaku.
proporsi_mencapai_target <- mean(hasil$SE_CAT <= 0.30)
cat("Proporsi peserta mencapai target SE:", proporsi_mencapai_target, "\n")

# 7. Simpan hasil di direktori yang sama dengan skrip.
write.csv(hasil, "hasil_per_peserta.csv", row.names = FALSE)
write.csv(ringkasan, "hasil_ringkasan.csv", row.names = FALSE)
saveRDS(hasil_CAT, "hasil_CAT.rds")
saveRDS(hasil_CAT20, "hasil_CAT20.rds")

cat("Selesai. Lanjutkan ke 03_grafik_hasil.R.\n")
