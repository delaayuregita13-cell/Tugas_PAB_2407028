# Laporan Tugas Praktikum 2 : Navigasi dan Rute
**Mata Kuliah: Pemrograman Aplikasi Bergerak**

| Data Mahasiswa |  Detail |
| :--- | :--- |
| **Nama** | Dela Ayu Regita |
| **NIM** | 2407027 |
| **Kelas** | SIKC 2C |

---

## Ringkasan Tugas
Praktikum ini berfokus pada pengembangan antarmuka aplikasi belanja menggunakan Flutter dengan penekanan pada perpindahan halaman (navigasi) dan pengaturan tata letak (layout).

---

## Dokumentasi Hasil Pekerjaan (Soal 1 - 6)

### 1. Implementasi Pengiriman Data menggunakan Navigator
Pada tahap awal, dilakukan implementasi pengiriman data antar halaman dengan memanfaatkan parameter arguments pada fungsi Navigator.

* **Main.dart:** Pendefinisian rute '/' untuk Home dan '/item' untuk Detail.
* **Home_page.dart:** Mekanisme pengiriman data ibarat "Menitipkan Barang" saat pindah tempat.
  - **InkWell:** Membuat list bisa diklik (ada efek sentuhan).
  - **Navigator.pushNamed:** Perintah untuk pindah ke alamat '/item'.
  - **Arguments:** Cara menitipkan data objek (Gula/Garam) ke halaman tujuan.

---

### 2. Pengiriman Data dengan ModalRoute
Soal nomor 2 mewajibkan pengambilan data yang telah dikirim dari halaman sebelumnya agar bisa ditampilkan di `ItemPage`.

* **Kode Utama:** `final itemArgs = ModalRoute.of(context)!.settings.arguments as Item;`

| Screenshot Hasil 1 | Screenshot Hasil 2 |
| :---: | :---: |
| ![Jawaban No 2](ss/jawab%20soal2.jpeg) | ![Jawaban Noo 2](ss/ss%20jawab%20soal2.jpeg) |

*Keterangan: Screenshot menunjukkan data produk berhasil ditangkap dan ditampilkan di halaman ItemPage.*

---

### 3. Menambahkan atribut foto produk,  stok, dan rating. serta mengubah tampilan menjadi GridView seperti apk marketplace pada umumnya.
Saya memodifikasi tampilan daftar produk yang awalnya berupa list menjadi **GridView** 2 kolom. Saya juga menambahkan atribut `imageUrl`, `stock`, dan `rating` pada model produk agar tampilan menyerupai marketplace.

| Screenshot Hasil jawaban | Screenshot Hasil no3 |
| :---: | :---: |
| ![ss jwb soal 3 ](ss/jawab%20soal3.jpeg) | ![ss hasil No 3](ss/jwb%20soal3.jpeg) |

*Keterangan: Tampilan produk lebih menarik dengan informasi stok dan rating.*

---

### 4. Hero Animation
Agar perpindahan antar halaman terasa lebih halus, saya menerapkan widget **Hero**.
* **Penjelasan:** Widget `Hero` membungkus gambar produk pada halaman daftar dan halaman detail. Dengan menggunakan `tag` yang sama (yaitu nama produk), gambar akan terlihat seolah "terbang" dan membesar saat diklik.

| Screenshot hasil no4 | Screenshot Hasil no4 |
| :---: | : :---: |
| ![ss hasil no 4](ss/jwb%20no%204.png) | ![ss Hasil No 4](ss/jwb%20soal4.png) |

*Keterangan: Efek animasi pada gambar produk saat diklik menuju halaman detail berhasil.*

---

### 5. Refactoring Widget & Footer Identitas
Soal nomor 5 berfokus pada kerapihan kode (*Clean Code*) dan penambahan identitas.
* **Penjelasan:** Saya memecah widget besar menjadi fungsi yang lebih kecil seperti `_buildDetailRow` agar kode lebih mudah dibaca. Di bagian bawah `ItemPage`, saya menambahkan footer yang berisi **Nama: Dela Ayu Regita** dan **NIM: 2407027**.

| Screenshot |
| :---: |
| ![ss jawab no 5](ss/jwb%20no5.jpeg) |

*Keterangan: Bagian footer yang menampilkan Nama (Dela Ayu Regita) dan NIM (2407027) berhasil ditampilkan*

---

### 6. Modifikasi menggunakan plugin go_router
Sebagai tahap akhir, saya mengganti sistem navigasi standar dengan library pihak ketiga, yaitu `go_router`.

| Screenshot Kodingan | Screenshot Hasil Running |
| :---: | :---: |
| ![Jawab No 6](ss/jwb%20no%206.png) | ![Hasil No 6](ss/jwb%20no6.jpeg) |

*Keterangan: Aplikasi berhasil berjalan.*

---
© 2026 Dela Ayu Regita - Politeknik Negeri Indramayu
