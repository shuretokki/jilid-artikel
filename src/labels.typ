// wording follows published articles and official templates, see
// https://jurnal.ugm.ac.id/v3/JNTETI
// https://ejournal.undip.ac.id/index.php/jsinbis
// https://journals2.ums.ac.id/khif
// https://journal.uny.ac.id/index.php/cp
#let _closing = (
  id: (
    conflicts: "Konflik Kepentingan",
    contributions: "Kontribusi Penulis",
    acknowledgments: "Ucapan Terima Kasih",
    references: "Daftar Pustaka",
    appendix: "Lampiran",
    figure: "Gambar",
    table: "Tabel",
  ),
  en: (
    conflicts: "Conflicts of Interest",
    contributions: "Authors’ Contributions",
    acknowledgments: "Acknowledgment",
    references: "References",
    appendix: "Appendix",
    figure: "Figure",
    table: "Table",
  ),
)

#let jnteti = (
  id: _closing.id
    + (
      page: "ID",
      volume: "Volume",
      number: "Nomor",
      received: "Diserahkan",
      revised: "Direvisi",
      accepted: "Diterima",
      contact: "Penulis Korespondensi",
      abstract: "INTISARI",
      keywords: "KATA KUNCI",
      references: "Referensi",
    ),
  en: _closing.en
    + (
      page: "EN",
      volume: "Volume",
      number: "Number",
      received: "Received",
      revised: "Revised",
      accepted: "Accepted",
      contact: "Corresponding Author",
      abstract: "ABSTRACT",
      keywords: "KEYWORDS",
    ),
)

#let jsinbis = (
  id: _closing.id
    + (
      received: "Naskah Diterima",
      accepted: "Diterima Publikasi",
      abstract: "Abstrak",
      keywords: "Kata kunci",
    ),
  en: _closing.en
    + (
      received: "Received",
      accepted: "Accepted",
      abstract: "Abstract",
      keywords: "Keywords",
    ),
)

#let khazanah-informatika = (
  id: _closing.id
    + (
      received: "submitted",
      revised: "revised",
      accepted: "accepted",
      contact: "korespondensi",
      keywords: "Kata Kunci",
    ),
  en: _closing.en
    + (
      received: "submitted",
      revised: "revised",
      accepted: "accepted",
      contact: "correspondence",
      keywords: "Keywords",
      acknowledgments: "Acknowledgement",
      references: "Reference",
    ),
)

#let cakrawala-pendidikan = (
  id: _closing.id
    + (
      received: "Masuk",
      revised: "Direvisi",
      accepted: "Diterima",
      published: "Terbit",
      history: "Riwayat Artikel",
      contact: "Penulis Korespondensi",
      abstract: "Abstrak",
      keywords: "Kata Kunci",
    ),
  en: _closing.en
    + (
      received: "Received",
      revised: "Revised",
      accepted: "Accepted",
      published: "Published",
      history: "Article history",
      contact: "Corresponding Author",
      abstract: "Abstract",
      keywords: "Keywords",
    ),
)
