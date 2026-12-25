/// Build one article that uses every shared option, to compare journals.
///
/// - journal (function): Journal layout to apply.
/// - fonts (dictionary): Bundled fonts for that layout.
/// - lang (str): Article language.
/// -> content
#let article(journal, fonts, lang) = {
  let first = [Program Studi Informatika, Universitas Jilid Indonesia]
  let second = [Program Studi Sistem Informasi, Universitas Jilid Indonesia]
  show: journal.with(
    title: [Judul Artikel yang Cukup Panjang untuk Mengisi Dua Baris Judul],
    short-title: [Judul Artikel],
    authors: (
      (
        name: "Penulis Satu",
        affiliation: first,
        email: "penulis@example.com",
      ),
      (name: "Penulis Dua", affiliation: (second, first)),
    ),
    abstract: (id: lorem(60), en: lorem(70)),
    keywords: (id: ("Satu", "Dua", "Tiga"), en: ("One", "Two")),
    issue: (
      volume: 16,
      number: 3,
      date: "2026",
      first-page: 98,
      doi: "10.0000/contoh",
    ),
    dates: (
      received: "1 Januari 2026",
      revised: "1 Februari 2026",
      accepted: "1 Maret 2026",
      published: "1 April 2026",
    ),
    conflicts: lorem(12),
    contributions: lorem(20),
    acknowledgments: lorem(15),
    bibliography: bibliography("/tests/assets/refs.bib"),
    appendix: lorem(30),
    fonts: fonts,
    lang: lang,
  )

  [
    = Pendahuluan
    #lorem(110) @contoh-artikel @contoh-prosiding @contoh-dua

    #lorem(60) @contoh-situs @contoh-buku

    = Metode
    #lorem(40)

    == Pengumpulan Data
    #lorem(50)

    === Data Latih
    #lorem(40)

    $ E = m c^2 $

    #lorem(40) @gambar, @tabel-lebar

    #figure(
      rect(width: 80%, height: 3cm, fill: luma(90%)),
      caption: lorem(20),
    ) <gambar>

    #figure(
      placement: top,
      scope: "parent",
      table(
        columns: (1fr, 2fr, 2fr),
        table.header([*Kolom 1*], [*Kolom 2*], [*Kolom 3*]),
        lorem(3), lorem(9), lorem(7),
        lorem(2), lorem(6), lorem(11),
      ),
      caption: lorem(8),
    ) <tabel-lebar>

    = Hasil
    #lorem(260)
  ]
}
