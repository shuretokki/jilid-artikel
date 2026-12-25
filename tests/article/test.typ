#import "/lib.typ": jnteti
#import "/tests/assets/fonts.typ": fonts

#let informatics = [Program Studi Informatika, Universitas Jilid Indonesia]
#let electrical = [Program Studi Teknik Elektro, Universitas Jilid Indonesia]

#show: jnteti.with(
  title: [Judul Artikel dalam Dua Belas Kata yang Ditulis Rata Kiri],
  short-title: [Judul Singkat…],
  authors: (
    (name: "Penulis Satu", affiliation: informatics),
    (
      name: "Penulis Dua",
      affiliation: (electrical, informatics),
      email: "penulis@example.com",
    ),
    (name: "Penulis Tiga", affiliation: electrical),
  ),
  abstract: lorem(120),
  keywords: ("Lorem", "Ipsum", "Dolor", "Amet"),
  issue: (
    volume: 15,
    number: 4,
    date: "November 2026",
    first-page: 285,
  ),
  dates: (
    received: "1 Januari 2026",
    revised: "1 Februari 2026",
    accepted: "1 Maret 2026",
  ),
  notice: [Baris pertama \ Baris kedua],
  conflicts: lorem(12),
  contributions: lorem(20),
  acknowledgments: lorem(15),
  bibliography: bibliography("/tests/assets/refs.bib"),
  fonts: fonts,
)

= Pendahuluan
#lorem(180) @contoh-artikel @contoh-prosiding @contoh-situs @contoh-buku

= Metodologi
#lorem(60)

== Pengumpulan Data
#lorem(80)

=== Data Latih
#lorem(60)

$ E = m c^2 $

#lorem(200)
