// > Compile-only.
#import "/lib.typ" as journals
#import "/tests/assets/fonts.typ": fonts

#let author = (name: "Penulis", affiliation: [Universitas])
#let pick(..keys) = keys.pos().map(key => (key, fonts.body)).to-dict()
#let layouts = (
  (journals.jnteti, fonts),
  (journals.jsinbis, pick("body", "header")),
  (journals.khazanah-informatika, pick("body", "header")),
  (journals.cakrawala-pendidikan, pick("body")),
)

#for (journal, fonts) in layouts {
  for options in (
    (:),
    (
      lang: "en",
      abstract: (id: [Abstrak.], en: [Abstract.]),
      keywords: ("One",),
    ),
  ) {
    journal(title: [Judul], authors: author, fonts: fonts, ..options)[
      = Hasil
      #figure(rect(), caption: [Tanpa nomor], numbering: none)
      #figure(table[A], caption: [Tanpa nomor], numbering: none)
    ]
  }
}
