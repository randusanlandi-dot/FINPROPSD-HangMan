# Final Project Perancangan Sistem Digital — Kelompok 06

## Hangman FPGA Zybo Z7-10 (HDMI)

### Deskripsi

Proyek ini membuat game tebak kata **Hangman** pada board **Digilent Zybo Z7-10** menggunakan VHDL-2008.

Tampilan game memiliki resolusi 640×480 dan ditampilkan ke monitor melalui port HDMI TX dengan bantuan IP `rgb2dvi` dari Digilent. Pemain mengontrol game menggunakan tiga tombol yang dirangkai pada breadboard (next, previous, dan confirm), serta satu tombol reset (BTN0).

### Anggota Kelompok

- Nadzira Aqila Daviana — 2506548124
- Kanissa Phoebe Prameswari — 2406544441
- Hakki Randu Sanlandi — 2506645586
- Raisa Siti Hapsari
- Najwan Fathan Rinandri

### Lokasi Source Code

Seluruh file proyek berada di folder `finpropsd-hangman/finpropsd-hangman.srcs/`.

**1. Kode VHDL** — `sources_1/new/`

| File | Fungsi |
|---|---|
| `hangman_top.vhd` | Modul utama untuk PLL, integrasi modul, HDMI, dan LED. |
| `hangman_pkg.vhd` | Berisi kamus 15 kata dan konstanta permainan. |
| `hangman_fsm.vhd` | Mengatur alur permainan dan skor. |
| `button_1key_ctrl.vhd` | Mengolah input dan debounce tiga tombol. |
| `vga_timing_640x480.vhd` | Mengatur pewaktuan tampilan 640×480. |
| `font5x7_pkg.vhd` | Menyimpan pola font bitmap 5×7. |
| `hangman_renderer.vhd` | Menggambar tampilan game pada layar. |

**2. Pinout / XDC** — `constrs_1/new/`

- `zybo_z7_10_hangman.xdc`

**3. Simulasi** — `sim_1/new/`

- `tb_hangman.vhd`

### Pinout Tombol (Pmod JE)

| Tombol | Pin | Keterangan |
|---|---|---|
| `btn_next` | JE1 (V12) | Memindahkan pilihan huruf ke berikutnya. |
| `btn_prev` | JE2 (W16) | Memindahkan pilihan huruf ke sebelumnya. |
| `btn_confirm` | JE3 (J15) | Memilih huruf. |
| `rst_btn` | BTN0 (K18) | Reset permainan. |

Kaki lainnya dari ketiga tombol dihubungkan ke GND (JE5 / JE11).

### Cara Menjalankan di Vivado

1. Buka project `finpropsd-hangman.xpr`.
2. Pastikan seluruh file `.vhd` menggunakan standar **VHDL-2008**.
3. Tambahkan IP `rgb2dvi` dari Digilent `vivado-library`.
4. Untuk menjalankan simulasi, gunakan testbench `tb_hangman`.
5. Untuk mengunggah desain ke board Zybo Z7-10, jalankan **Generate Bitstream**.
