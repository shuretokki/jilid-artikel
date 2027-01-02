#import "article.typ": (
  affiliation-lines, author-line, below-baseline, closing,
  header-rule-tables, in-language, prepare,
)
#import "labels.typ"

/// Prepare an unofficial English draft for Jurnal Ilmu Komputer dan Informasi.
///
/// Authors must submit Word or LaTeX. Check identifying details in prose.
/// See https://jiki.cs.ui.ac.id/index.php/jiki/about/submissions
///
/// -> content
#let jiki(
  /// Hide author details and identifying end matter for review. -> bool
  anonymous: true,
  /// Article title. -> content
  title: [],
  /// Accepted for all journals. This one prints no short title.
  /// -> auto | content
  short-title: auto,
  /// Authors in order, each with `name`, `affiliation` and an optional
  /// `email`. For several affiliations, pass a list. Equal affiliations
  /// share one mark. An article's contact is its first author with an
  /// email. -> array | dictionary
  authors: (),
  /// Abstract as one paragraph, or one for each language as
  /// `(id: [...], en: [...])`. -> content | dictionary
  abstract: [],
  /// Keywords, or a list for each language. -> array | dictionary
  keywords: (),
  /// Issue options. Only `first-page` affects drafts.
  /// -> dictionary
  issue: (:),
  /// Editorial dates, omitted from drafts. -> dictionary
  dates: (:),
  /// Conflict of interest statement. -> none | content
  conflicts: none,
  /// Role of each author. -> none | content
  contributions: none,
  /// Thanks to funders and helpers. -> none | content
  acknowledgments: none,
  /// References, as `bibliography("refs.bib")`. -> none | content
  bibliography: none,
  /// Content after all references. -> none | content
  appendix: none,
  /// Font for `body`. -> dictionary
  fonts: (:),
  /// Article language. JIKI requires English. -> str
  lang: "en",
  /// Article text. -> content
  body,
) = {
  assert(lang == "en", message: "jiki: write your draft in English")
  let article = prepare(
    anonymous: anonymous,
    labels: labels.closing,
    lang: lang,
    authors: authors,
    issue: issue,
    dates: dates,
    fonts: fonts,
    default-fonts: (body: "Times New Roman"),
  )
  let (words, authors, issue, fonts, contact) = article
  let terms = in-language(keywords, lang)
  set document(title: title, author: authors.map(a => a.name))
  set text(font: fonts.body, size: 11pt, lang: lang)
  set par(justify: true, leading: below-baseline(12.65pt, 11pt))
  let margin = 2.5cm
  let gutter = 0.8cm
  set columns(gutter: gutter)
  set page(
    paper: "a4",
    margin: margin,
    columns: 2,
    footer: context align(center, str(
      here().page() - 1 + issue.first-page,
    )),
  )
  set heading(numbering: "1.1")
  show heading: set text(size: 11pt, weight: "bold")
  show heading: set par(justify: false)
  set math.equation(numbering: "(1)")
  set figure(placement: top)
  set figure.caption(separator: [. ])
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: table): set block(breakable: true)
  show figure.where(kind: table): it => context {
    if it.placement != none {
      let width = page.width - 2 * margin
      if it.scope == "column" { width = (width - gutter) / 2 }
      assert(
        measure(it, width: width).height <= page.height - 2 * margin,
        message: "jiki: split this table into shorter tables",
      )
    }
    it
  }
  show: header-rule-tables
  show table: set text(size: 8pt)
  show table: set par(justify: false)
  show figure.caption: set text(size: 8pt)
  place(top, float: true, scope: "parent", clearance: 1em, {
    align(center, {
      text(size: 16pt, weight: "bold", title)
      if not anonymous {
        v(1em)
        author-line(article)
        v(0.5em)
        affiliation-lines(article)
        if contact != none [\ #authors.at(contact).email]
      }
    })
    v(1em)
    [*Abstract.* #in-language(abstract, lang)]
    if terms.len() > 0 {
      v(0.5em)
      [*Keywords:* #terms.join[, ]]
    }
  })
  set std.bibliography(title: none, style: "ieee")
  body
  closing(
    words,
    (
      conflicts: conflicts,
      contributions: if not anonymous { contributions },
      acknowledgments: if not anonymous { acknowledgments },
    ),
    bibliography,
    appendix,
  )
}
