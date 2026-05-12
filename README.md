# Task Reminder App - Flutter

Aplikasi pengelolaan tugas harian dan kuliah yang dibangun menggunakan framework Flutter. Proyek ini disusun untuk memenuhi tugas mata kuliah Pengembangan Aplikasi Mobile.

## 👤 Informasi Mahasiswa
- **Nama:** Imam Faqih Masduqi
- **NIM:** 2400016067
- **Program Studi:** Sistem Informasi
- **Instansi:** Universitas Ahmad Dahlan

---

## 🚀 Fitur Utama
Aplikasi ini melampaui persyaratan minimal dengan menambahkan fitur logika pengolahan data:
1. **Manajemen Tugas:** Menambah, melihat daftar, dan melihat detail tugas.
2. **Prioritas Tugas:** Setiap tugas memiliki tingkatan (Penting, Normal, Santai) dengan indikator warna.
3. **Pencarian Real-time:** Memudahkan mencari tugas berdasarkan judul atau deskripsi.
4. **Pengurutan Otomatis (Smart Sorting):** Daftar tugas otomatis diurutkan berdasarkan deadline terdekat.
5. **Indikator Waktu:** Status visual berubah menjadi merah jika tugas sudah melewati batas waktu (overdue).
6. **Filtering:** Memfilter daftar tugas berdasarkan status (Semua, Belum Selesai, Sudah Selesai).

## 📱 Tampilan Aplikasi (3 Screens)
- **Home Screen:** Dashboard utama dengan fitur identitas, pencarian, filter, dan list tugas terurut.
- **Add Task Screen:** Form input tugas dengan pemilihan prioritas dan date picker.
- **Detail Task Screen:** Informasi lengkap mengenai tugas tertentu beserta aksi hapus dan update status.

## 🛠️ Struktur Proyek
```text
lib/
├── models/
│   └── task_model.dart      # Blueprint data & Priority Enum
├── screens/
│   ├── home_screen.dart     # Dashboard & Filtering Logic
│   ├── add_task_screen.dart  # Form Input
│   └── detail_task_screen.dart # Detail & Action Handling
└── main.dart                # Entry point & App Routing