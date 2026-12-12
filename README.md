# Demo Minggu 06 — Lubang, Skor & Giliran

Demo ini adalah **build permainan penuh** dari source repo pada commit
`c254188`. Tujuannya menunjukkan progress Minggu 6: bola masuk lubang,
skor bertambah, foul bola putih, giliran pindah, dan game over.

## Jalankan

```bash
cd demo/week-06-pockets
./run.sh
```

Atau manual:

```bash
make
./app
```

Kebutuhan: Linux dengan `g++` C++17, SFML 2.6, dan display X/Wayland.
Font sudah dibundel di `assets/fonts/font.ttf`, jadi tidak perlu font sistem.

## Kontrol

| Aksi | Tombol |
|---|---|
| Mulai / ulang | Klik **START**, tombol **ULANG**, atau `R` |
| Bidik | Gerakkan mouse |
| Tarik dan tembak | Tahan klik kiri, tarik mundur, lepas |
| Batal tarik | Klik kanan |
| Koreksi sudut | Panah kiri / kanan |
| Keluar | `Esc` atau klik **EXIT** |

## Alur demo 60 detik

1. Klik **START**.
2. Masukkan satu bola target. Skor pemain aktif bertambah 1, giliran tetap.
3. Lakukan tembakan yang tidak memasukkan bola. Giliran pindah.
4. Masukkan bola putih. Muncul foul; giliran pindah dan bola putih kembali.
5. Habiskan semua bola target. Modal **GAME OVER** muncul dengan skor akhir.
6. Tekan `R` untuk main lagi; skor kembali 0–0 dan 10 target kembali.

## Yang perlu diamati

- Skor di panel pemain bertambah hanya untuk bola target (ID 1–10).
- Bola putih (ID 0) tidak menambah skor; hanya menyalakan foul.
- Jika target masuk, pemain yang sama lanjut. Jika tidak, giliran pindah.
- Jika bola putih dan target masuk bersamaan, target tetap menambah skor,
  tetapi giliran tetap pindah karena foul.
- Game over terjadi saat tidak ada bola target aktif; pemenang dari skor
  lebih tinggi, seri jika sama.

## Peta source

| File | Isi |
|---|---|
| `src/Game.cpp` | Loop, cek lubang, giliran, game over, reset, respawn bola putih |
| `src/ScoreBoard.cpp` | Skor, foul, giliran, banner, HUD |
| `src/Table.cpp` | Meja, 6 lubang, `isBallPotted`, collision |
| `src/Ball.cpp` | Gerak, gesekan, gambar bola |
| `src/Cue.cpp` | Bidik, tarik, power, raycast |
| `src/Menu.cpp` | Menu, tombol, modal game over |
| `include/` | Deklarasi class |
| `assets/fonts/font.ttf` | Font UI yang dibundel |

## Batas demo

- Belum ada aturan 8-ball; bola 8 hanya bola target biasa.
- Foul hanya bola putih masuk.
- Skor = jumlah bola target, bukan nilai nomor bola.
- HUD sudah ada di source; pembahasan integrasi/UI di Minggu 7.

## Troubleshooting

- **SFML tidak ditemukan:** install `libsfml-dev` (Debian/Ubuntu) atau
  sesuaikan `LDFLAGS` di `Makefile`.
- **Tidak ada display:** jalankan dari sesi desktop, bukan SSH tanpa X.
- **Font tidak muncul:** pastikan dijalankan dari folder demo; `run.sh`
  sudah `cd` ke folder ini.
