# Laporan Praktikum Arsitektur MVC dan MVVM

- **Nama**: Khairan Adiokta Arun Nugraha
- **NIM**: 362558302097
- **Kelas / Prodi**: 2C / Sarjana Terapan TRPL
- **Mata Kuliah**: Pemrograman Perangkat Bergerak (Semester 3)

---


## 1. Ringkasan Implementasi

 Pada MVC, pengelolaan logika aplikasi dilakukan oleh Controller, sedangkan tampilan diperbarui menggunakan `setState()`. Sementara itu, pada MVVM, logika dan pengelolaan data ditangani oleh ViewModel yang menggunakan `ChangeNotifier` dan `notifyListeners()` untuk memberi tahu tampilan ketika terjadi perubahan. Kedua pola tersebut diterapkan pada aplikasi daftar tugas yang memiliki fitur menambahkan tugas, memvalidasi judul, mengubah status tugas, menampilkan jumlah tugas yang selesai, serta memfilter tugas yang belum selesai. Dengan implementasi ini, dapat diketahui bahwa MVC dan MVVM memiliki cara kerja yang berbeda dalam mengelola logika dan memperbarui tampilan, tetapi keduanya dapat menghasilkan fungsi aplikasi yang sama.


## 2. Cara Menjalankan Aplikasi

Jalankan pada terminal:

```bash
flutter pub get
flutter run
```

Perintah pertama digunakan untuk mengambil dependensi yang dibutuhkan proyek, sedangkan perintah kedua digunakan untuk menjalankan aplikasi Flutter.


## 3. Bukti Tangkapan Layar (Running App)

| No. | Versi | Kondisi Filter | Bukti |
|---|---|---|---|
| 1 | MVC | Filter tidak aktif | ![MVC Filter Off](bukti/01-mvc-filter-off.png) |
| 2 | MVC | Filter aktif | ![MVC Filter On](bukti/02-mvc-filter-on.png) |
| 3 | MVVM | Filter tidak aktif | ![MVVM Filter Off](bukti/03-mvvm-filter-off.png) |
| 4 | MVVM | Filter aktif | ![MVVM Filter On](bukti/04-mvvm-filter-on.png) |


## 4. Kendala Layout yang Dihadapi & Solusinya

**Kendala**: 
- menyesuaikan kode dengan struktur proyek awal, memahami perbedaan penerapan MVC dan MVVM, serta menghubungkan fitur filter dengan tampilan aplikasi.
- sempat terjadi kesulitan saat menyimpan hasil keluaran terminal.

**Solusi**:
- melakukan penyesuaian kode pada bagian Controller, ViewModel, dan tampilan, serta memeriksa kembali setiap perubahan menggunakan flutter analyze dan flutter test. 
- ternyata belum membuat folder, jadi diatasi dengan membuat folder terlebih dahulu.


## 5. Implementasi MVC

Arsitektur MVC membagi aplikasi menjadi tiga bagian:

- Model: mengelola struktur data tugas dan repository.
- View: menampilkan antarmuka melalui `PanelTugas`.
- Controller: mengelola logika aplikasi melalui `PengendaliTugas`.

Pada MVC, perubahan tampilan dilakukan menggunakan `setState()` pada halaman `LayarMvc`. Controller mengelola proses penambahan tugas, validasi, perubahan status, dan filter tugas.


## 6. Implementasi MVVM

Arsitektur MVVM membagi aplikasi menjadi:

- Model: mengelola struktur data tugas dan repository.
- View: menampilkan antarmuka melalui `PanelTugas`.
- ViewModel: mengelola state dan logika aplikasi melalui `TugasViewModel`.

ViewModel menggunakan `ChangeNotifier` untuk mengirim notifikasi perubahan state melalui `notifyListeners()`. Tampilan mendengarkan perubahan tersebut menggunakan `ListenableBuilder`.


### 7. Implementasi Fitur Filter

Fitur filter menggunakan komponen `FilterChip` dengan label "Belum selesai". Ketika filter diaktifkan, aplikasi hanya menampilkan tugas yang belum selesai. Tugas yang telah selesai tidak dihapus dari repository, melainkan hanya disembunyikan dari daftar yang ditampilkan. Ringkasan jumlah tugas tetap menghitung seluruh tugas, termasuk tugas yang sedang disembunyikan oleh filter.


## 8. Pengujian

Pengujian dilakukan menggunakan Flutter Test.

| Jenis Pengujian | Hasil |
|---|---|
| Unit test MVC | Lulus |
| Unit test MVVM | Lulus |
| Widget test MVC | Lulus |
| Widget test MVVM | Lulus |
| Filter test MVC | Lulus |
| Filter test MVVM | Lulus |
| Smoke test | Lulus |

Total terdapat 7 test yang berhasil dijalankan.
[bukti](bukti/terminal/02-flutter-test.txt)


## 9. Eksperimen Regresi

Eksperimen dilakukan dengan menghilangkan pemanggilan `notifyListeners()` pada method `ubahStatus()` di `TugasViewModel`.
Hasilnya menunjukkan bahwa widget test MVVM gagal ketika status tugas diubah. Hal ini terjadi karena View tidak menerima notifikasi perubahan state sehingga tampilan tidak diperbarui.
[regresi](bukti/terminal/03-regresi-tanpa-notifyListeners.txt)

Sementara itu, widget test MVC tetap berhasil karena pembaruan tampilan dilakukan menggunakan `setState()`.

Setelah pemanggilan `notifyListeners()` dikembalikan, seluruh pengujian berhasil dijalankan kembali.
[dikembalikan](bukti/terminal/04-regresi-setelah-pemulihan.txt)


## 10. Tabel Perbandingan MVC dan MVVM

### 10.1 Pertanyaan yang ada di Modul
| Pertanyaan | MVC | MVVM |
|---|---|---|
| Ketika filter diketik, class mana yang menerima aksi dan menyimpan pilihan? | Class `PengendaliTugas` melalui method `ubahFilter()`. | Class `TugasViewModel` melalui method `ubahFilter()`. |
| Apa yang memicu rebuild? | Pemanggilan `setState()` pada `LayarMvc` setelah aksi pengguna mengubah data atau filter. | Pemanggilan `notifyListeners()` pada `TugasViewModel`, yang didengarkan oleh `ListenableBuilder`. |
| Apa akibatnya jika pemicu dihapus? | Tampilan tidak mendapatkan pemicu rebuild dari `setState()` setelah perubahan state. | Tampilan tidak menerima notifikasi perubahan dari ViewModel sehingga tidak diperbarui. |

### 10.2 Kapan Memilih Masing-Masing Pola?
| Aspek | MVC | MVVM |
|---|---|---|
| Skenario yang cocok | Aplikasi sederhana dengan alur aksi dan pembaruan tampilan yang mudah ditelusuri dalam satu halaman. | Aplikasi yang memiliki beberapa state tampilan, seperti daftar, filter, ringkasan, dan pesan kesalahan. |
| Kelebihan | Alur aksi pengguna dan pembaruan tampilan mudah ditelusuri melalui Controller dan `setState()`. | Pengelolaan state dan logika tampilan terpusat pada ViewModel sehingga dapat diuji tanpa harus menjalankan tampilan. |
| Biaya atau risiko | Setiap aksi yang memengaruhi tampilan perlu diikuti pemanggilan `setState()`. Jika terlewat, tampilan dapat tidak sesuai dengan data terbaru. | View harus terhubung dengan ViewModel yang benar. Pengelolaan notifikasi dan siklus hidup ViewModel juga perlu diperhatikan. |