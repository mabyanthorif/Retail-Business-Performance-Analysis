# Retail Business Performance Analysis (SQL Server & Power BI)

Proyek simulasi ini menganalisis data penjualan ritel menggunakan SQL Server dan Power BI. Prosesnya mencakup *data exploration*, validasi data, penulisan query SQL, *data modeling*, kalkulasi DAX, dan pengembangan *dashboard*.

## Ringkasan Eksekutif
- **Total Revenue:** $1.64M
- **Total Orders:** 4,000
- **Unique Customers:** 1,200
- **Kategori Teratas:** Home ($473,002.14) dan Sports ($403,963.89)
- **Kota dengan Pesanan Terbanyak:** Sheffield (555) dan Birmingham (554)

## Tujuan Bisnis
1. Menganalisis performa penjualan berdasarkan kategori produk dan kota.
2. Mengidentifikasi pelanggan dengan total belanja tertinggi untuk potensi program retensi.
3. Memahami preferensi pelanggan terhadap metode pembayaran.
4. Membangun *dashboard* interaktif untuk memantau performa bisnis dan melihat detail transaksi.

## Tools & Sumber Data
- **Database:** Microsoft SQL Server (T-SQL) untuk eksplorasi data, validasi, agregasi, dan operasi JOIN.
- **Visualisasi:** Microsoft Power BI untuk *data modeling*, kalkulasi DAX, dan pengembangan *dashboard*.
- **Dataset:** [Kaggle – Public Retail SQL Dataset](https://www.kaggle.com/datasets/nudratabbas/sql-practice-dataset-1-easy-queries). Dataset publik yang digunakan untuk proyek analisis ini.

## Struktur Repositori

    ├── query_retail_sales.sql
    ├── Dashboard_Performa_Bisnis_Retail.pbix
    ├── Overview Page.jpeg
    ├── Details Page.jpeg
    └── README.md

## Alur Kerja Proyek

### 1. Eksplorasi Data dan Analisis SQL
- **Inspeksi Data:** Meninjau tabel `customers`, `orders`, dan `products` menggunakan `SELECT TOP 10`. Memeriksa keberadaan *missing values* dan data duplikat.
- **Agregasi Data:** Menggunakan `GROUP BY` dan `COUNT` untuk menganalisis pesanan berdasarkan kota, metode pembayaran, dan kelompok usia pelanggan.
- **Analisis Pelanggan:** Menggabungkan tabel transaksi dan tabel master untuk menghitung total belanja pelanggan dan mengidentifikasi 5 pelanggan dengan pengeluaran tertinggi.

### 2. Pemodelan Data dan DAX
- **Pemodelan Data:** Menghubungkan tabel `orders` dengan `customers` dan `products` menggunakan relasi *One-to-Many*.
- **DAX Measures:** Membuat *measures* untuk metrik utama, termasuk *Total Revenue*, *Total Orders*, *Total Customers*, dan *Total Quantity*.

### 3. Dashboard Power BI
*Dashboard* ini menggunakan tema gelap (*dark theme*) dan terdiri dari dua halaman:

#### Overview Page
Menampilkan metrik bisnis utama, pendapatan berdasarkan kategori produk, volume pesanan berdasarkan kota, dan *slicer* untuk filter interaktif.

![Overview Page](./Overview%20Page.jpeg)

#### Details Page
Menyediakan tabel di level transaksi tempat pengguna dapat melihat dan memfilter catatan setiap pesanan secara individu.

![Details Page](./Details%20Page.jpeg)

## Insight Utama & Rekomendasi

1. **Pendapatan berdasarkan Kategori Produk**
   - **Temuan:** Home menghasilkan pendapatan tertinggi sebesar $473,002.14, diikuti oleh Sports sebesar $403,963.89. Electronics mencatatkan pendapatan terendah di antara ketiganya, yaitu $208,470.02.
   - **Rekomendasi:** Tinjau kembali lini produk, penetapan harga, dan ketersediaan stok pada kategori Electronics. Promosi *cross-selling* juga dapat diuji coba kepada pelanggan yang membeli produk Home dan Sports.

2. **Pesanan berdasarkan Kota**
   - **Temuan:** Sheffield dan Birmingham memiliki volume pesanan tertinggi, masing-masing sebanyak 555 dan 554 pesanan.
   - **Rekomendasi:** Pertimbangkan kedua kota ini saat merencanakan inventaris dan promosi lokal. Pendapatan dan *Average Order Value (AOV)* juga perlu ditinjau untuk mendapatkan gambaran performa penjualan yang lebih baik di tiap kota.

3. **Distribusi Metode Pembayaran**
   - **Temuan:** Distribusi pesanan di berbagai metode pembayaran relatif seimbang:
     - Cash: 1,362 pesanan (34.1%)
     - Card: 1,345 pesanan (33.6%)
     - Online: 1,293 pesanan (32.3%)
   - **Rekomendasi:** Pertahankan dukungan untuk ketiga metode pembayaran tersebut. Promosi pembayaran digital juga dapat diuji coba untuk melihat apakah pelanggan bersedia lebih sering menggunakan pembayaran Card atau Online.

4. **Pelanggan dengan Belanja Tertinggi**
   - **Temuan:** Pelanggan C0299 dari Birmingham memiliki total belanja kumulatif tertinggi, yaitu sebesar $5,124.21.
   - **Rekomendasi:** Pertimbangkan manfaat loyalitas atau penawaran yang dipersonalisasi bagi pelanggan dengan pengeluaran tertinggi. Analisis lanjutan menggunakan *RFM segmentation* dapat membantu mengidentifikasi pelanggan bernilai tinggi lainnya.

## Kontak
Terbuka untuk peluang di posisi Data Analyst serta Reporting & Operations Analyst.
- **LinkedIn:** [linkedin.com/in/mabyanthorif](https://www.linkedin.com/in/mabyanthorif/)
