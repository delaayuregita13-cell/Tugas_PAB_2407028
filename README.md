# Tugas Praktikum Dasar Layout Flutter - Dela Ayu Regita (2407027)

Tugas ini mengimplementasikan konsep dasar layout di Flutter seperti Row, Column, Container, dan ListView.
## Hasil Praktikum
### 1. Praktikum 1: Title Section
Membuat bagian judul dengan widget Row, Column, dan Icon. Saya menggunakan widget **Row** sebagai pembungkus utama. Di dalamnya terdapat widget **Column** untuk menyusun teks "Wisata Gunung Gede" dan lokasi secara vertikal. Saya menggunakan widget **Expanded** agar teks mengambil ruang maksimal, sehingga widget **Icon** bintang dan angka rating tetap berada di sisi kanan layar.
![Praktikum 1](screenshots/ss1.jpeg)

### 2. Praktikum 2: Button Section
Menambahkan baris tombol aksi (Call, Route, Share). Saya mengimplementasikan fungsi pembantu `_buildButtonColumn` untuk merampingkan kode (reusable code). Widget utama yang digunakan adalah **Row** dengan properti `mainAxisAlignment: MainAxisAlignment.spaceEvenly` agar jarak antar tombol terbagi rata secara horizontal.
![Praktikum 2](screenshots/ss2.jpeg)

### 3. Praktikum 3: Text Section
Menambahkan deskripsi teks dengan padding yang rapi.
![Praktikum 3](screenshots/ss3.jpeg)

### 4. Praktikum 4: Final Layout
Hasil akhir lengkap dengan gambar dan nama di AppBar.
![Praktikum 4](screenshots/ss4.jpeg)