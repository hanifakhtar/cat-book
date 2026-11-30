# Kode Pendamping Buku CAT

Contoh sederhana untuk **Computerized Adaptive Testing dalam Psikologi: Teori dan Implementasi**, Hanif Akhtar (2026).

**Mulai dari berkas 00, lalu jalankan 01, 02, dan 03. Berkas 04 bersifat opsional.** Semua skrip ada di halaman utama, tanpa subfolder dan tanpa fungsi buatan sendiri.

Seluruh data dibangkitkan melalui simulasi. Contoh ini membantu mempelajari alur IRT menuju CAT unidimensional; bukan replikasi studi empiris MID-CAT pada Bab 7–8.

## Cara menjalankan untuk pemula

1. Pastikan R dan RStudio sudah terpasang di komputer.
2. Di GitHub, klik **Code → Download ZIP**. Ekstrak ZIP terlebih dahulu.
3. Buka **cat-book.Rproj** di RStudio. Proyek ini mengatur direktori kerja agar berkas dapat ditemukan, sehingga tidak perlu menulis `setwd()` sendiri.
4. Buka **00_pasang_paket.R**, lalu klik tombol **Source** di kanan atas editor. Langkah ini memasang mirt dan mirtCAT, memerlukan internet, dan cukup dijalankan sekali.
5. Buka **01_kalibrasi_item.R** dan klik **Source**. Tunggu sampai selesai. Model yang diperlukan skrip selanjutnya tersimpan otomatis.
6. Buka **02_simulasi_CAT.R** dan klik **Source**. Simulasi dapat memerlukan beberapa menit. Ringkasan hasil muncul di Console.
7. Buka **03_grafik_hasil.R** dan klik **Source**. Grafik muncul langsung di panel **Plots**. Gunakan **Zoom** jika tampilannya terlalu kecil.
8. Untuk mencoba satu sesi CAT di peramban, jalankan **04_CAT_interaktif.R** secara terpisah. Selesaikan tes di peramban agar kontrol kembali ke Console R.

Tombol **Source** menjalankan seluruh isi berkas. Untuk belajar baris demi baris, letakkan kursor pada baris yang ingin dicoba, lalu klik **Run**. Baris yang diawali `#` merupakan penjelasan dan tidak dijalankan sebagai perintah.

## Isi setiap berkas

| Berkas | Yang dilakukan |
|---|---|
| **00_pasang_paket.R** | Memasang paket yang diperlukan |
| **01_kalibrasi_item.R** | Membuat data simulasi dan mengestimasi model IRT 2PL |
| **02_simulasi_CAT.R** | Membandingkan tes tetap 20 item, CAT 20 item, dan CAT dengan target SE 0,30 |
| **03_grafik_hasil.R** | Membuat grafik RMSE dan jumlah item menurut kelompok kemampuan |
| **04_CAT_interaktif.R** | Membuka contoh CAT lokal dengan soal penjumlahan |
| **cat-book.Rproj** | Membuka proyek RStudio dengan direktori kerja yang benar |

## Memahami contoh

- Kalibrasi menggunakan **1.000 peserta dan 100 item 2PL**. Untuk menyederhanakan langkah awal, semua peserta mengerjakan semua item; desain anchor belum dicontohkan.
- Simulasi menggunakan **500 peserta baru**. Ketiga kondisi memakai pola respons yang sama. Tes tetap menggunakan 20 item paling informatif pada θ = 0; penskoran menggunakan EAP.
- CAT berbasis presisi berhenti pada **SE ≤ 0,30**, dengan **minimal 10 dan maksimal 40 item**. Peserta dapat mencapai batas 40 item meskipun target SE belum terpenuhi.
- Angka hasil contoh dapat berbeda dari gambar dalam buku atau aplikasi karena bank item dan peserta simulasinya berbeda.
- Soal penjumlahan di berkas 04 hanya konten pengganti untuk belajar antarmuka. Parameternya bukan hasil kalibrasi soal tersebut, sehingga skornya tidak ditafsirkan sebagai kemampuan nyata.

Perintah utama yang digunakan adalah `simdata()`, `mirt()`, `coef()`, `generate_pattern()`, `mirtCAT()`, `fscores()`, dan perintah dasar R. Penjelasan setiap langkah ditulis langsung sebagai komentar di dalam skrip.

## Berkas hasil

Setelah dijalankan, skrip membuat berkas hasil pada direktori yang sama: `model_item.rds`, `data_respons_simulasi.csv`, `parameter_item.csv`, `hasil_per_peserta.csv`, `hasil_ringkasan.csv`, `hasil_bersyarat.csv`, serta objek hasil CAT berformat RDS. Berkas hasil tidak perlu dibuka untuk melanjutkan ke skrip berikutnya. CSV dapat dibuka di Excel; RDS menyimpan objek R yang dipakai kembali oleh skrip.

Grafik tidak disimpan menjadi PNG secara otomatis. Gunakan RStudio untuk tampilan langsung; Rscript tanpa perangkat grafis interaktif dapat menggunakan perangkat PDF bawaan R.

## Jika menemui masalah

| Kondisi | Yang dapat dicoba |
|---|---|
| Paket belum tersedia | Jalankan 00 dan pastikan internet tersambung |
| Berkas tidak ditemukan | Buka proyek `.Rproj`, lalu jalankan skrip sebelumnya |
| Model belum konvergen | Jangan lanjutkan ke CAT; periksa data dan hasil estimasi |
| Grafik terlalu sempit | Klik Zoom pada panel Plots atau perbesar panel |
| R tampak menunggu setelah berkas 04 | Selesaikan tes di peramban; untuk membatalkan, gunakan Stop di Console |

## Aplikasi pendamping dan dokumentasi

- [Psychometrics Learning Lab](https://hanifakhtar.github.io/psychometrics-lab/): eksplorasi IRT tanpa menulis kode.
- [CAT Teaching & Simulation Lab](https://hanifakhtar.github.io/cat-lab/): sesi CAT dan perbandingan hasil simulasi.
- [Dokumentasi mirt](https://cran.r-project.org/package=mirt) dan [mirtCAT](https://cran.r-project.org/package=mirtCAT).

Kode diuji dengan R 4.5.3, mirt 1.48, dan mirtCAT 1.14. Seed membantu pengulangan pada lingkungan yang sama; hasil dapat sedikit berbeda antarversi dan platform. Pembukaan server dan struktur konten contoh antarmuka diperiksa, tetapi penyelesaian seluruh alur oleh peserta manusia belum diuji.

Rujukan paket:

Chalmers, R. P. (2012). mirt: A multidimensional item response theory package for the R environment. *Journal of Statistical Software, 48*(6), 1–29. https://doi.org/10.18637/jss.v048.i06

Chalmers, R. P. (2016). Generating adaptive and non-adaptive test interfaces for multidimensional item response theory applications. *Journal of Statistical Software, 71*(5), 1–38. https://doi.org/10.18637/jss.v071.i05

© 2026 Hanif Akhtar.
