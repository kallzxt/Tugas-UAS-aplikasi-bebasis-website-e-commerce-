# Prosedur Standar Pembayaran (SOP) - Dian's Fruits

Dokumen ini menjelaskan alur kerja dan kebijakan teknis untuk sistem pembayaran di platform Dian's Fruits.

## 1. Kebijakan Tujuan Pembayaran (Destination Policy)

Sistem diatur untuk menampilkan tujuan transfer yang berbeda berdasarkan metode pembayaran yang dipilih oleh pelanggan (Pemilik Toko).

### A. Pembayaran E-Wallet (DANA, GoPay, OVO)
- **Nomor Tujuan Utama**: `082325745017`
- **Atas Nama**: Dian's Fruits (atau nama Supplier default)
- **Aturan**: Semua pembayaran non-bank (E-Wallet) **WAJIB** diarahkan ke nomor ini secara default untuk semua supplier.

### B. Pembayaran Transfer Bank (BCA, Mandiri)
- **Nomor Tujuan**: Sesuai dengan rekening perusahaan/supplier yang terdaftar.
- **Aturan**:
    - **JANGAN** mentransfer pembayaran bank ke nomor E-Wallet (`082325745017`).
    - Sistem akan menampilkan peringatan (Alert) jika pengguna memilih Transfer Bank, mengingatkan mereka untuk tidak menggunakan nomor HP E-Wallet.

## 2. Alur Validasi Sistem

### Validasi Sisi Klien (Frontend)
Saat pengguna memilih metode pembayaran di `payment.php`:
1. **Script JS** (`updateDestination()`) mendeteksi metode yang dipilih.
2. Jika E-Wallet dipilih -> Tampilkan Nomor `082325745017`.
3. Jika Bank dipilih -> Tampilkan Nomor Rekening Bank + **Alert Peringatan**.

### Validasi Sisi Server (Backend)
Saat formulir disubmit:
1. **Validasi Nomor Pengirim**:
   - Jika E-Wallet: Input harus berupa angka 10-14 digit (format nomor HP).
   - Jika Bank: Input harus berupa angka (format nomor rekening).
2. **Validasi Nominal**: Jumlah transfer harus sama persis dengan Total Tagihan.
3. **Validasi Bukti**: File harus berupa gambar/PDF (max 2MB).

## 3. Panduan untuk Tim Keuangan/Admin

- **Perubahan Nomor E-Wallet**:
  Jika nomor E-Wallet pusat berubah, update konstanta `DEFAULT_EWALLET_NUMBER` di dalam blok `<script>` pada file `pages/pelanggan/payment.php`.

- **Verifikasi Pembayaran**:
  - Cek mutasi E-Wallet di nomor `082325745017`.
  - Cek mutasi Bank di rekening terdaftar.
  - Cocokkan dengan bukti transfer yang diupload user.
