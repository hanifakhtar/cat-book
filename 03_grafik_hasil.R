# LANGKAH 3: MENAMPILKAN GRAFIK DI RSTUDIO
# Jalankan 02_simulasi_CAT.R terlebih dahulu.

hasil <- read.csv("hasil_per_peserta.csv")

# 1. Bagi peserta berdasarkan kemampuan sebenarnya, bukan estimasi CAT.
kelompok <- cut(hasil$theta_benar, breaks = c(-Inf, -2, -1, 0, 1, 2, Inf))
bersyarat <- data.frame(
  kelompok = levels(kelompok), n = 0L,
  RMSE_tetap = NA_real_, RMSE_CAT20 = NA_real_, RMSE_CAT = NA_real_,
  item_CAT = NA_real_)

# 2. Hitung RMSE dan rata-rata jumlah item pada setiap kelompok.
# Jika tidak ada peserta dalam suatu kelompok, nilainya tetap NA.
for (k in seq_along(levels(kelompok))) {
  pilih <- kelompok == levels(kelompok)[k]
  bersyarat$n[k] <- sum(pilih)
  if (sum(pilih) > 0) {
    bersyarat$RMSE_tetap[k] <- sqrt(mean(
      (hasil$theta_tetap[pilih] - hasil$theta_benar[pilih])^2))
    bersyarat$RMSE_CAT20[k] <- sqrt(mean(
      (hasil$theta_CAT20[pilih] - hasil$theta_benar[pilih])^2))
    bersyarat$RMSE_CAT[k] <- sqrt(mean(
      (hasil$theta_CAT[pilih] - hasil$theta_benar[pilih])^2))
    bersyarat$item_CAT[k] <- mean(hasil$item_CAT[pilih])
  }
}
print(bersyarat, digits = 3)
write.csv(bersyarat, "hasil_bersyarat.csv", row.names = FALSE)

# 3. Buat dua panel. Grafik langsung tampil di panel Plots, tanpa menyimpan PNG.
# Jika panel terlalu sempit, gunakan tombol Zoom di RStudio.
par(mfrow = c(1, 2), mar = c(6, 4.5, 2.5, 1))
x <- seq_len(nrow(bersyarat))
matplot(x, bersyarat[, c("RMSE_tetap", "RMSE_CAT20", "RMSE_CAT")],
  type = "b", lty = c(3, 2, 1), pch = c(0, 2, 16), col = "black",
  xaxt = "n", xlab = expression("Kelompok" ~ theta ~ "sebenarnya"),
  ylab = "RMSE", main = "Akurasi estimasi")
axis(1, at = x, labels = bersyarat$kelompok, cex.axis = 0.7, las = 2)
legend("top", c("Tes tetap 20 item", "CAT 20 item", "CAT SE <= 0,30"),
  lty = c(3, 2, 1), pch = c(0, 2, 16), col = "black", bty = "n", cex = 0.7)
barplot(bersyarat$item_CAT, names.arg = bersyarat$kelompok, cex.names = 0.7, las = 2,
  col = "grey70", border = "black", ylab = "Rata-rata jumlah item",
  xlab = expression("Kelompok" ~ theta ~ "sebenarnya"),
  main = "Panjang CAT (SE <= 0,30)")
par(mfrow = c(1, 1))
