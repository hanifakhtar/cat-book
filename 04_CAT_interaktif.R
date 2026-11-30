# LANGKAH 4 (OPSIONAL): MENCOBA CAT DI PERAMBAN
# Jalankan 01_kalibrasi_item.R terlebih dahulu.
# Contoh ini dijalankan dari Console RStudio dengan tombol Source.

library(mirt)
library(mirtCAT)
model_item <- readRDS("model_item.rds")
jumlah_item <- extract.mirt(model_item, "nitems")
set.seed(7)

# 1. Buat soal penjumlahan sederhana sebagai konten pengganti.
# Parameter simulasi bukan hasil kalibrasi soal-soal penjumlahan ini.
# Skor dari contoh antarmuka ini tidak digunakan untuk mengukur kemampuan nyata.
x <- sample(10:60, jumlah_item, replace = TRUE)
y <- sample(10:60, jumlah_item, replace = TRUE)
kunci <- x + y
konten <- data.frame(
  Question = paste0(x, " + ", y, " = ?"),
  Option.1 = as.character(kunci), Option.2 = as.character(kunci - 1),
  Option.3 = as.character(kunci + 1), Option.4 = as.character(kunci + 10),
  Answer = as.character(kunci), Type = "radio", stringsAsFactors = FALSE)

# Acak posisi jawaban benar agar tidak selalu menjadi pilihan pertama.
for (i in seq_len(jumlah_item)) {
  konten[i, 2:5] <- sample(as.character(c(kunci[i], kunci[i] - 1,
                                        kunci[i] + 1, kunci[i] + 10)))
}
rownames(konten) <- rownames(coef(model_item, simplify = TRUE)$items)

# 2. Jalankan CAT. Peramban terbuka dan R menunggu sampai tes selesai.
hasil_langsung <- mirtCAT(df = konten, mo = model_item,
  method = "EAP", criteria = "MI", start_item = "MI",
  design = list(min_SEM = 0.30, min_items = 10, max_items = 40),
  shinyGUI = list(title = "Contoh CAT Penjumlahan", authors = "Hanif Akhtar",
    firstpage = list(shiny::h3("Selamat datang"),
      shiny::p("Ini contoh pembelajaran CAT, bukan tes yang sudah tervalidasi.")),
    instructions = c("Kerjakan setiap soal sebaik mungkin.", "Lanjut"),
    begin_message = "Klik Lanjut untuk mulai mengerjakan."))

# 3. Setelah tes selesai, lihat dan simpan hasilnya.
print(hasil_langsung)
summary(hasil_langsung)
plot(hasil_langsung)
saveRDS(hasil_langsung, "hasil_CAT_interaktif.rds")
