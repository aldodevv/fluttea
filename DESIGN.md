# DESIGN.md — Prototipe EIS Kanwil DJBC Jakarta (v2 Dual-Theme)

Revisi sistem desain **Executive Information System (EIS) Kanwil DJBC Jakarta** berdasarkan dua referensi visual:
- **Light Mode**: Kanvas off-white bersih (`#F6F6F8`), kartu putih murni (`#FFFFFF`) ber-outline halus (`#ECECF0`), navigasi bottom dock mengambang (floating pill), dan kepadatan metrik tinggi tanpa *card-in-card*.
- **Dark Mode**: Kanvas obsidian gelap (`#0B0B0D`), permukaan kartu arang matte (`#16161A`) ber-outline tipis (`#27272D`), aksen teks eyebrow jingga hangat, serta kontrol navigasi dock gelap.
- **Warna Tombol Base (Lintas Mode)**: **Warm Vibrant Orange (`#F25C19`)** dipakai konsisten sebagai warna tombol aksi utama (*primary CTA*), indikator tab aktif di bottom dock, dan aksen fokus utama baik di **Light Mode** maupun **Dark Mode**.

---

## 1. Color Tokens

| Token | Light Mode | Dark Mode | Penggunaan |
| :--- | :--- | :--- | :--- |
| `--bg-canvas` | `#F6F6F8` | `#0B0B0D` | Latar utama layar ponsel |
| `--bg-surface` | `#FFFFFF` | `#16161A` | Kartu utama, dock bottom nav, top action pill |
| `--bg-surface-subtle` | `#F0F1F4` | `#1F1F25` | Input field, track bar, tombol sekunder netral |
| `--border-hairline` | `#E8E9EE` | `#27272E` | Garis tepi `1px` kartu & pembatas antar bagian |
| `--text-primary` | `#121316` | `#F7F7F9` | Judul, angka KPI besar, label aktif |
| `--text-secondary` | `#6B6E77` | `#9497A1` | Subjudul, metadata tanggal, label metrik |
| `--text-muted` | `#9CA0AA` | `#636670` | Placeholder, label sumbu grafik |
| `--accent-orange` | `#F25C19` | `#F25C19` | **Base Button CTA**, tab dock aktif, eyebrow, milestone |
| `--accent-orange-hover` | `#D94E10` | `#FF6F2E` | Hover/pressed state tombol utama |
| `--accent-orange-soft` | `rgba(242, 92, 25, 0.10)` | `rgba(242, 92, 25, 0.16)` | Tint lembut ikon/badge oranye |
| `--status-success` | `#16A34A` | `#22C55E` | Terverifikasi, tren positif (`+3,11 vs 2025`) |
| `--status-warning` | `#D97706` | `#F59E0B` | Sedang diperbaiki KI, Diajukan ke Kasi |
| `--status-danger` | `#DC2626` | `#EF4444` | Tertahan / Ditarik KI / Dikoreksi |

> **Aturan Keras Warna:**
> 1. **Zero Gradient Card-Slop:** Dilarang memberi gradasi pelangi atau *shadow* tebal kebiruan. Gunakan elevasi datar (`1px solid var(--border-hairline)`) + kontras permukaan.
> 2. **Tombol Base Oranye:** Semua CTA utama (`Unduh Bahan DKRO (.pptx)`, `Validasi & Setujui`, tombol `Cari` pada search bar, dan lingkaran/pil aktif di bottom nav) wajib memakai `--accent-orange` (`#F25C19`) dengan teks putih `#FFFFFF` (`font-weight: 600`).

---

## 2. Tipografi & Hierarki Angka

- **Font Family**: `Plus Jakarta Sans`, fallback `-apple-system, BlinkMacSystemFont, sans-serif`.
- **Tabular Numerals**: Wajib `font-variant-numeric: tabular-nums` pada semua nilai NKO (`119,22`), persentase (`96,59%`), jumlah pagu (`Rp 4,8M / 6,8M`), dan jam agenda (`09.00 - 11.30 WIB`).
- **Skala Minimum**: `12px` adalah ukuran minimum untuk label/badge. Angka KPI utama `28px–36px` (`700`).

---

## 3. Tata Letak & Perbaikan Anti-AI-Slop

### A. Top App Bar (Minimalis ala Referensi)
- **Kiri**: Avatar/ikon instansi (Kanwil DJBC Jakarta) + greeting 1 baris (`Kakanwil DJBC Jakarta` / `Selamat siang, Kakanwil`) atau tombol Back (`←`) pada halaman detail.
- **Kanan**: Satu grup kapsul bersih berisi tombol **Toggle Theme (Light/Dark)** dan tombol **Notifikasi** (bertitik oranye).
- **Dihapus**: Tombol Search dan Profil duplikat di header atas karena `Profil` sudah ada di bottom navigation dan `Cari IKU` ada langsung di layar IKU.

### B. Floating Pill Bottom Navigation
- Mengambang `12px` dari bawah layar (`border-radius: 9999px`), latar `var(--bg-surface)` + `1px solid var(--border-hairline)` + bayangan lembut.
- 5 Tab: `Beranda`, `IKU`, `Satker`, `Agenda`, `Profil`.
- Tab aktif memakai **pil/lingkaran solid oranye (`#F25C19`)** dengan ikon & teks putih kontras tinggi.

### C. Pengurangan *Card-in-Card* & Pemadatan Konten
1. **Beranda**:
   - Strip chip status yang terpotong (`2 A...`) diganti ringkasan status 1 baris rapi (`CEISA 4.0 · Live · 8 Satker Aktif · Audit Sinkron`).
   - Kartu utama **Nilai Kinerja Organisasi (NKO)** memakai nilai konsisten `119,22` (`+3,11 vs 2025`), *progress bar* berpola arsir halus seperti referensi Light Mode, dan grafik batang Jan–Des (`A: 119`, `S: 116`) tanpa banner instruksi klise (*"Ketuk batang bulan..."* dihapus).
   - Grid `2×2` **Kinerja Kunci Triwulan III** tampil datar tanpa pill bersarang di dalam kartu.
   - **Perhatian Khusus Pimpinan (2)**: Judul maksimal 2 baris penuh agar tidak terpotong (`Menunggu Verifik...` diperbaiki menjadi `Ditarik KI · Menunggu Verifikasi`), deskripsi singkat padat 2 baris.
2. **IKU Kinerja**:
   - Angka konsisten: `119,22` (selaras dengan Beranda).
   - Search bar menyatu dengan tombol CTA oranye di sisi kanan (mengadopsi pola *Track* pada referensi Dark Mode).
   - Filter kategori (`Semua (21)`, `Stakeholder`, `Customer`, `Internal Process`) memakai *horizontal scroll* bersih dengan padding kanan agar tidak terpotong kasar.
   - Setiap kartu IKU memakai **layout atas-bawah** (baris 1: Kode `1a` + 1 status badge di kiri, Skor `120` + periode di kanan; baris 2: Judul IKU lebar penuh maks 2 baris). **FAB melayang di pojok kanan bawah dihapus** agar tidak menutupi daftar.
3. **Agenda**:
   - Kartu Hero **Rapat DKRO** tampil bersih dengan tipografi tegas, detail hari/jam/lokasi/peserta rata rapi, serta tombol utama **Orange Base** `Unduh Bahan DKRO (.pptx)` + tombol lonceng pengingat.
   - Daftar agenda di bawah **tidak menduplikasi** Rapat DKRO 30 Nov (hanya memuat agenda pelengkap: 27 Nov Persiapan DKRO, 28 Nov Anggaran & RPD, 29 Nov Sosialisasi KMK 127/2026, 30 Nov Verifikasi IKU Okt, 01 Des Pembinaan Mental).
   - Ikon kecil warna-warni dihilangkan; metadata lokasi & peserta memakai ikon monokrom halus.
4. **Detail Capaian IKU** (sebelumnya *Detail Realisasi Penerimaan*):
   - Breadcrumb unit `6a-N · Bidang Kepabeanan dan Cukai` tampil bersih tanpa menimpa teks lain.
   - Mengganti 3 lapis *card-in-card* menjadi 1 kartu informasi terstruktur dengan garis pemisah `1px`.
   - Catatan PIC ditulis natural seperti laporan pejabat fiskal nyata (bukan bahasa AI *"Dari data grafik, terlihat bahwa..."*).
   - Bar aksi sticky bawah: tombol sekunder `Kembalikan ke PIC` + tombol utama **Orange Base** `Validasi & Setujui`.

---

## 4. Prompt Siap Tempel untuk Google Stitch (Jika Sinkronisasi ke Canvas Stitch)

```text
Redesign all 4 mobile screens of Prototipe EIS Kanwil DJBC Jakarta (Beranda, IKU Kinerja, Agenda, Detail Capaian IKU) to support both Light Mode and Dark Mode with a consistent Vibrant Orange (#F25C19) primary button color.

Visual Style & Tokens:
- Light Mode: #F6F6F8 canvas, #FFFFFF pure cards, 1px #E8E9EE hairline borders, #121316 text, diagonal hatched progress tracks, floating white pill bottom navigation dock.
- Dark Mode: #0B0B0D obsidian canvas, #16161A charcoal cards, 1px #27272E borders, #F7F7F9 text, warm orange eyebrow labels (#F25C19), floating dark pill bottom navigation dock.
- Primary Base Buttons (BOTH themes): Solid #F25C19 orange with white bold text, 14px radius, used on primary CTAs ("Unduh Bahan DKRO (.pptx)", "Validasi & Setujui", search submit button) and the active tab pill in the floating bottom navigation.
- Typography: Plus Jakarta Sans, tabular-nums on all metrics, minimum 12px font size.

Layout & Content Fixes:
1. Top Bar: Minimalist single-row header with user greeting/title on left and compact Theme Toggle + Notification Bell on right. Remove duplicate Search and Profile buttons from top bar.
2. Beranda: Consistent NKO 119.22 (+3,11 vs 2025), clean monthly bar chart Jan-Dec without helper banner, crisp 2x2 KPI grid without nested inner pills, and clean 2-line titles on "Perhatian Khusus Pimpinan (2)" with zero text truncation.
3. IKU Kinerja: Unify NKO score to 119.22. Search bar with right-aligned orange "Cari" button. Card layout stacked vertically: top row = code + single status badge (left) and big score + month (right); bottom row = full-width IKU title (2 lines max, never clipped). Remove overlapping bottom-right FAB.
4. Agenda: Hero DKRO card with orange CTA button "Unduh Bahan DKRO (.pptx)". Do NOT duplicate the 30 Nov DKRO item in the chronological list below. Clean monochrome metadata icons.
5. Detail Capaian IKU: Rename header from "Detail Realisasi Penerimaan" to "Detail Capaian IKU". Clean breadcrumb strip without overlap. Flatten nested cards using 1px dividers. Replace robotic PIC note with concise fiscal auditor wording. Sticky footer with secondary "Kembalikan ke PIC" and primary orange "Validasi & Setujui" button.
```
