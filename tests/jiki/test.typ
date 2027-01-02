#import "/lib.typ": jiki

#show: jiki.with(
  title: [An English Draft for Review],
  authors: (name: "Hidden Author", affiliation: [Hidden University]),
  abstract: lorem(160),
  keywords: ("Methods", "Results", "Discussion"),
  fonts: (body: "Libertinus Serif"),
  acknowledgments: [Hidden Funder],
  contributions: [Hidden Contributor],
  bibliography: bibliography("/tests/assets/refs.bib"),
)

= Introduction
#lorem(60) @contoh-artikel

= Methods
== Analysis
#lorem(100) @results

#figure(
  table(
    columns: 2,
    lorem(5), lorem(5),
  ),
  caption: [Data],
) <results>

= Results
#lorem(240)
