# LANGKAH 1: MEMBUAT DATA SIMULASI DAN MENGKALIBRASI ITEM
# Buka cat-book.Rproj terlebih dahulu agar direktori kerja sudah benar.
# Jalankan seluruh berkas ini dengan tombol Source di RStudio.

library(mirt)
set.seed(123)

# 1. Tentukan jumlah peserta dan item.
jumlah_peserta <- 1000
jumlah_item <- 100

# 2. Buat parameter item dan kemampuan peserta simulasi.
# a = daya beda, b = kesulitan, dan d = intersep dalam parameterisasi mirt.
# Untuk model 2PL dengan D = 1, d = -a * b.
a <- runif(jumlah_item, min = 0.8, max = 1.8)
b <- seq(-3, 3, length.out = jumlah_item)
d <- -a * b
theta <- matrix(rnorm(jumlah_peserta), ncol = 1)

# 3. Bangkitkan respons: 1 = benar dan 0 = salah.
# Pada contoh sederhana ini, semua peserta mengerjakan semua item.
jawaban <- simdata(a = matrix(a, ncol = 1), d = d,
                  N = jumlah_peserta, itemtype = "2PL", Theta = theta)
colnames(jawaban) <- paste0("Item_", seq_len(jumlah_item))
head(jawaban[, 1:6])

# 4. Estimasikan model IRT unidimensional 2PL.
# Angka 1 pada model berarti satu dimensi kemampuan.
model_item <- mirt(jawaban, model = 1, itemtype = "2PL", verbose = FALSE)

if (!extract.mirt(model_item, "converged")) {
  stop("Model belum konvergen. Periksa hasil estimasi sebelum melanjutkan.")
}

# 5. Lihat parameter hasil estimasi pada skala a dan b yang dibahas di buku.
parameter_item <- coef(model_item, IRTpars = TRUE, simplify = TRUE)$items
print(head(round(parameter_item, 3)))

# 6. Simpan model untuk dipakai pada skrip berikutnya.
# Parameter disimpan dengan presisi penuh; pembulatan hanya untuk tampilan.
saveRDS(model_item, "model_item.rds")
write.csv(jawaban, "data_respons_simulasi.csv", row.names = FALSE)
write.csv(parameter_item, "parameter_item.csv")

cat("Selesai. Lanjutkan ke 02_simulasi_CAT.R.\n")
