#import "@preview/jilid-artikel:0.1.1" as journals

// choose jnteti, jiki, jsinbis, khazanah-informatika or cakrawala-pendidikan.
#let journal = journals.jnteti
#let english = journal in (journals.cakrawala-pendidikan, journals.jiki)

#show: journal.with(
  title: if english {
    [A Concise Article Title]
  } else {
    [Judul Artikel yang Ringkas, Spesifik, dan Informatif]
  },
  authors: (
    (
      name: "Nama Penulis Pertama",
      affiliation: [
        Departemen Pertama, Fakultas Pertama, Universitas Pertama, Kota
        Pertama, Kode Pos Pertama, Indonesia
      ],
      email: "penulis@example.com",
    ),
    (
      name: "Nama Penulis Kedua",
      affiliation: [
        Departemen Kedua, Fakultas Kedua, Universitas Kedua, Kota
        Kedua, Kode Pos Kedua, Indonesia
      ],
    ),
  ),
  abstract: (
    en: [
      Describe your research question, methods, main findings and
      conclusion in one paragraph. Omit citations and equations.
    ],
    id: [
      Abstrak diawali dengan latar belakang yang menjelaskan konteks
      penelitian dan alasan topik tersebut penting. Setelah itu, nyatakan
      masalah yang hendak dijawab dan sebutkan dampaknya pada bidang yang
      dikaji. Rumuskan tujuan penelitian agar pembaca memahami sasaran
      kajian. Ringkas metode yang digunakan, termasuk sumber data dan
      cara analisis yang berkaitan langsung dengan tujuan. Sajikan hasil
      utama dengan menyebutkan temuan yang paling relevan untuk menjawab
      masalah. Akhiri dengan simpulan yang menjelaskan jawaban atas
      masalah dan arti temuan bagi bidang tersebut. Tulis seluruh uraian
      dalam satu paragraf yang dapat dipahami secara mandiri. Abstrak
      tidak memuat sitasi atau persamaan.
    ],
  ),
  keywords: (
    en: ("Research topic", "Method", "Application"),
    id: (
      "Topik utama",
      "Objek kajian",
      "Metode penelitian",
      "Variabel utama",
      "Bidang penerapan",
    ),
  ),
  bibliography: bibliography("refs.bib"),
  // appendix: [ ... ],
  lang: if english { "en" } else { "id" },
)

#if english {
  include "english.typ"
} else {
  include "indonesian.typ"
}
