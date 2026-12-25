#import "/lib.typ": jnteti
#import "/tests/assets/fonts.typ": fonts

#show: jnteti.with(
  title: [Tabel Lebar, Keterangan Panjang, dan Lampiran],
  authors: ((name: "Penulis Satu", affiliation: [Universitas Jilid]),),
  abstract: lorem(60),
  bibliography: bibliography("/tests/assets/refs.bib"),
  appendix: [#lorem(40) @tabel-lampiran

    #figure(
      table(
        columns: (1fr, 2fr),
        lorem(3), lorem(8),
        lorem(4), lorem(6),
      ),
      caption: [Data Tambahan],
    ) <tabel-lampiran>
  ],
  fonts: fonts,
)

= Hasil
#lorem(150) @tabel-lebar, @gambar-lebar, @gambar-panjang, @contoh-artikel

#figure(
  scope: "parent",
  table(
    columns: (1fr, 2fr, 2fr, 2fr),
    lorem(3), lorem(10), lorem(12), lorem(9),
    lorem(2), lorem(12), lorem(8), lorem(11),
  ),
  caption: lorem(30),
) <tabel-lebar>

#figure(
  scope: "parent",
  rect(width: 70%, height: 3cm, fill: luma(90%)),
  caption: [Gambar selebar halaman.],
) <gambar-lebar>

#figure(
  rect(width: 80%, height: 3cm, fill: luma(90%)),
  caption: lorem(35),
) <gambar-panjang>

#lorem(700)
