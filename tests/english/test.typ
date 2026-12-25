#import "/lib.typ": jnteti
#import "/tests/assets/fonts.typ": fonts

#show: jnteti.with(
  title: [Short Title],
  authors: (name: "Only Author", affiliation: [Example University]),
  abstract: lorem(60),
  issue: (first-page: 2),
  dates: (received: "January 1, 2026"),
  conflicts: lorem(12),
  bibliography: bibliography("/tests/assets/refs.bib"),
  fonts: fonts,
  lang: "en",
)

= Introduction
#lorem(80) @contoh-artikel @contoh-prosiding @contoh-situs @contoh-buku, @result

#figure(
  table(
    columns: (1fr, 2fr),
    lorem(3), lorem(8),
    lorem(4), lorem(6),
  ),
  caption: [Results],
) <result>
