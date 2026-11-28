# Peta Choropleth Sumatera Barat

Peta Choropleth Sumatera Barat adalah aplikasi web interaktif untuk menampilkan indikator pembangunan dan ketenagakerjaan pada wilayah Kabupaten/Kota di Provinsi Sumatera Barat. Peta dapat mengganti indikator, menyorot wilayah melalui mouse, dan memperbesar tampilan hingga level kecamatan.

## Fitur

- Peta Kabupaten/Kota Provinsi Sumatera Barat dengan tampilan choropleth.
- Pemilihan indikator melalui panel dropdown.
- Legenda warna yang diperbarui sesuai indikator yang dipilih.
- Informasi nilai wilayah saat kursor diarahkan ke area peta.
- Detail kecamatan dengan mengeklik wilayah Kabupaten/Kota.
- Tombol untuk kembali dari tampilan kecamatan ke tampilan Kabupaten/Kota.
- Tampilan berbasis OpenStreetMap.

## Indikator

Proyek ini menyediakan tujuh indikator tahun 2024:

| Nilai dropdown | Indikator | Satuan |
|---|---|---|
| `tpt` | Tingkat Pengangguran Terbuka | Persen |
| `gini` | Gini Ratio | Rasio |
| `hls` | Harapan Lama Sekolah rata-rata | Tahun |
| `pkp` | Pengeluaran Per Kapita rata-rata | Ribuan rupiah per bulan |
| `rls` | Rata-Rata Lama Sekolah | Tahun |
| `uhh` | Umur Harapan Hidup saat Lahir rata-rata | Tahun |
| `ipm` | Indeks Pembangunan Manusia | Indeks |

Nilai HLS, PKP, RLS, dan UHH dihitung sebagai rata-rata nilai laki-laki dan perempuan yang tersedia pada masing-masing file data.

## Teknologi

- HTML5 dan JavaScript
- [Leaflet](https://leafletjs.com/) untuk rendering dan interaksi peta
- [Turf.js](https://turfjs.org/) untuk menggabungkan geometri kecamatan menjadi wilayah Kabupaten/Kota
- [OpenStreetMap](https://www.openstreetmap.org/) sebagai tile peta dasar
- GeoJSON yang disimpan sebagai JavaScript di `Sumatera_Barat.js`

## Struktur Proyek

```text
Peta-Chloropleth-Sumbar/
├── index.html
├── Sumbar.html
├── Sumatera_Barat.js
├── Tingkat Pengangguran Terbuka (TPT) Menurut Kabupaten_Kota, 2024.js
├── Angka Harapan Lama Sekolah (HLS) Menurut Jenis Kelamin dan Kabupaten_Kota ,2024.js
├── Gini Ratio Menurut Kabupaten_Kota di Sumatera Barat, 2024.js
├── Pengeluaran Per Kapita.js
├── Rata-Rata Lama Sekolah.js
├── Umur Harapan Hidup saat Lahir.js
├── Indeks Pembangunan Manusia.js
├── run-app.bat
└── README.md
```

- `Sumbar.html` berisi struktur antarmuka, konfigurasi peta, gaya, dan logika choropleth.
- `index.html` mengarahkan pengunjung dari URL utama ke aplikasi.
- `Sumatera_Barat.js` berisi GeoJSON kecamatan beserta atribut provinsi, Kabupaten/Kota, dan kecamatan.
- File-file indikator berisi data 2024 dalam bentuk array JavaScript.

## Cara Menjalankan

Disarankan menjalankan proyek melalui server lokal agar seluruh file JavaScript dapat dimuat dengan stabil.

### Menggunakan Script Windows

Di Windows, klik dua kali `run-app.bat` atau jalankan dari Command Prompt:

```bat
run-app.bat
```

Script akan:

- Mendeteksi Python yang tersedia.
- Menjalankan server lokal pada port `8000`.
- Membuka `http://localhost:8000/Sumbar.html` secara otomatis di browser.

Tekan `Ctrl+C` pada jendela terminal untuk menghentikan server.

### Menggunakan Python

```bash
cd Peta-Chloropleth-Sumbar
python -m http.server 8000
```

Buka `http://localhost:8000/` atau `http://localhost:8000/Sumbar.html` di browser.

### Menggunakan Node.js

Jika `npx` tersedia:

```bash
npx serve .
```

Kemudian buka URL yang ditampilkan oleh server tersebut dan pilih `Sumbar.html`.

## Penggunaan

1. Buka halaman peta.
2. Pilih indikator pada dropdown di pojok kanan atas.
3. Arahkan kursor ke Kabupaten/Kota untuk melihat nama dan nilainya.
4. Klik Kabupaten/Kota untuk menampilkan batas kecamatan dalam wilayah tersebut.
5. Gunakan tombol **Kembali ke Kabupaten** untuk kembali ke tampilan provinsi.

## Sumber Data

Data numerik disimpan dalam file JavaScript terpisah dan dikumpulkan berdasarkan nama Kabupaten/Kota di Provinsi Sumatera Barat untuk tahun 2024. Nama file mengikuti judul indikator dan kategori jenis kelamin/lokasi yang digunakan pada data sumber.

## Pengembangan

Untuk menambahkan indikator baru:

1. Buat file JavaScript berisi array data dengan nama Kabupaten/Kota.
2. Muat file tersebut pada tag `<script>` di `Sumbar.html`.
3. Tambahkan opsi indikator pada elemen `select#dataType`.
4. Tambahkan pembacaan nilai pada fungsi `getValue()`.
5. Tambahkan rentang warna pada fungsi `getColor()` dan `updateLegend()`.

## Batasan

- Koneksi internet diperlukan untuk memuat Leaflet, Turf.js, dan tile OpenStreetMap dari CDN.
- Nilai provinsi yang terdapat pada beberapa data tidak digunakan sebagai pembentuk warna pada level Kabupaten/Kota.
- Nilai yang tidak ditemukan berdasarkan nama Kabupaten/Kota akan ditampilkan sebagai `N/A`.
