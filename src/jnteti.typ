#import "labels.typ": labels
#import "validate.typ": check-authors, check-group

#let _blue = rgb(0, 112, 192)
#let _gray = luma(25%)
#let _journal = "Jurnal Nasional Teknik Elektro dan Teknologi Informasi"
#let _issn = [p-ISSN 2301–4156 | e-ISSN 2460–5719]

/// Lay out an article for JNTETI, a journal of Universitas Gadjah Mada.
///
/// This layout is unofficial. Apply it with a show rule.
///
/// -> content
#let jnteti(
  /// Article title. -> content
  title: [],
  /// Title in each footer. `auto` repeats `title`. -> auto | content
  short-title: auto,
  /// Authors in order, each with `name`, `affiliation` and an optional
  /// `email`. For several affiliations, pass a list. Equal affiliations
  /// share one number. An article's contact is its first author with an
  /// email.
  /// -> array | dictionary
  authors: (),
  /// Abstract as one paragraph. -> content
  abstract: [],
  /// Four to eight keywords. -> array
  keywords: (),
  /// Issue details: `volume`, `number`, `date` and `first-page`.
  /// -> dictionary
  issue: (:),
  /// Editorial dates: `received`, `revised` and `accepted`. -> dictionary
  dates: (:),
  /// Small text above `title` for a licence and DOI. -> none | content
  notice: none,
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
  /// Fonts for `body` and `heading`. -> dictionary
  fonts: (:),
  /// Article language, `"id"` or `"en"`. -> str
  lang: "id",
  /// Article text. -> content
  body,
) = {
  assert(
    lang in labels,
    message: "jilid-artikel: `lang` must be \"id\" or \"en\"",
  )
  let words = labels.at(lang)
  let authors = check-authors(authors)
  let issue = check-group("issue", issue, (
    volume: none,
    number: none,
    date: none,
    first-page: 1,
  ))
  let dates = check-group("dates", dates, (
    received: none,
    revised: none,
    accepted: none,
  ))
  let fonts = check-group("fonts", fonts, (
    body: "Times New Roman",
    heading: "Arial",
  ))

  let page-number() = here().page() - 1 + issue.first-page
  let outer-row(inner, outer) = context {
    let cells = (inner, outer)
    grid(
      columns: (1fr, auto),
      align: (left, right),
      ..if calc.odd(page-number()) { cells } else { cells.rev() },
    )
  }

  set document(title: title, author: authors.map(a => a.name))
  set text(font: fonts.body, size: 10pt, lang: lang)
  set par(
    justify: true,
    leading: 0.495em,
    spacing: 0.495em,
    first-line-indent: 0.51cm,
  )
  set columns(gutter: 0.71cm)
  set page(
    paper: "a4",
    margin: (top: 2.3cm, bottom: 1.8cm, x: 1.3cm),
    columns: 2,
    header-ascent: 0pt,
    footer-descent: 0pt,
    header: {
      set text(font: fonts.heading)
      set par(leading: 0.4em)
      place(top, dy: 0.78cm, {
        set text(size: 9pt, weight: "bold")
        outer-row(
          text(fill: _blue, _journal),
          [#words.page\-#context page-number()],
        )
        v(0.17cm, weak: true)
        set text(size: 7pt, weight: "regular")
        outer-row(
          (
            if issue.volume != none [#words.volume #issue.volume],
            if issue.number != none [#words.number #issue.number],
            issue.date,
          )
            .filter(part => part != none)
            .join[ ],
          [],
        )
      })
      place(top, dy: 1.7cm, line(length: 100%, stroke: 0.5pt))
    },
    footer: place(top, dy: 0.76cm, {
      set text(font: fonts.heading, size: 8pt)
      outer-row(
        [#authors.first().name: #if short-title == auto {
            title
          } else { short-title }],
        _issn,
      )
    }),
  )

  set heading(numbering: (..nums) => numbering(
    ("I.", "A.", "1)").at(calc.min(nums.pos().len(), 3) - 1),
    nums.pos().last(),
  ))
  show heading: it => block(
    above: (13.2pt, 11.7pt, 10.2pt).at(calc.min(it.level, 3) - 1),
    below: 4.65pt,
    sticky: true,
    {
      set par(justify: false, first-line-indent: 0pt)
      set text(
        font: fonts.heading,
        size: 9pt,
        weight: if it.level < 3 { "bold" } else { "regular" },
        style: if it.level == 2 { "italic" } else { "normal" },
        fill: if it.level == 1 { _blue } else { _gray },
      )
      if it.numbering != none [#counter(heading).display(it.numbering) ]
      upper(it.body)
    },
  )

  set figure(placement: top, gap: 0.6em)
  set place(clearance: 1.2em)
  show figure.where(kind: table): set figure(
    numbering: "I",
    supplement: words.table,
  )
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: image): set figure(supplement: words.figure)
  show figure.caption: it => context {
    let number = it.counter.display(it.numbering)
    set par(first-line-indent: 0pt)
    if it.kind == table {
      set text(size: 8pt)
      set par(justify: false)
      align(center, smallcaps[#it.supplement #number \ #it.body])
    } else {
      set text(font: fonts.heading, size: 7pt)
      let caption = [*#it.supplement #number.* #it.body]
      layout(area => align(
        if measure(caption).width <= area.width { center } else {
          left
        },
        caption,
      ))
    }
  }
  set table(stroke: 0.5pt, inset: 4pt)
  show table: set text(size: 9pt)
  show table: set par(justify: false)
  set math.equation(numbering: "(1)")
  show math.equation.where(block: true): set block(spacing: 0.9em)

  place(top, scope: "parent", float: true, clearance: 0.82cm, {
    set par(first-line-indent: 0pt, justify: false)
    if notice != none {
      pad(left: 0.09cm, text(size: 6pt, notice))
      v(0.46cm, weak: true)
    }
    {
      set par(leading: 0.44em)
      set text(font: fonts.heading, size: 20pt, weight: "bold")
      text(fill: _blue, title)
    }
    v(0.46cm, weak: true)

    let places(author) = if type(author.affiliation) == array {
      author.affiliation
    } else { (author.affiliation,) }
    let affiliations = authors.map(places).flatten().dedup()
    {
      set text(font: fonts.heading, size: 9pt, weight: "bold")
      authors
        .map(author => {
          let marks = places(author).map(p => {
            str(affiliations.position(a => a == p) + 1)
          })
          [#author.name#super(marks.join(","))]
        })
        .join[, ]
    }
    v(0.33cm, weak: true)
    set text(size: 7pt)
    affiliations
      .enumerate(start: 1)
      .map(((i, place)) => [#super[#i] #place])
      .join(linebreak())
    v(0.28cm, weak: true)
    let history = dates.pairs().filter(((_, date)) => date != none)
    if history.len() > 0 [
      \[#(
        history.map(((key, date)) => [#words.at(key): #date]).join[, ]
      )\] \
    ]
    let contact = authors.find(author => "email" in author)
    if contact != none [
      #words.contact: #contact.name (email: #contact.email)
    ]
    v(0.64cm, weak: true)

    set text(size: 10pt)
    set par(justify: true)
    let label = text.with(
      font: fonts.heading,
      size: 9pt,
      weight: "bold",
      fill: _blue,
    )
    pad(x: 0.5cm, {
      [#label(words.abstract) — #abstract]
      if keywords.len() > 0 {
        v(0.52cm, weak: true)
        [#label(words.keywords) — #keywords.join[, ].]
      }
    })
  })

  body

  set heading(numbering: none)
  for (name, statement) in (
    (words.conflicts, conflicts),
    (words.contributions, contributions),
    (words.acknowledgments, acknowledgments),
  ) {
    if statement != none {
      heading(name)
      statement
    }
  }
  if bibliography != none {
    heading(words.references)
    set std.bibliography(title: none, style: "jnteti.csl")
    set text(size: 8pt)
    set par(first-line-indent: 0pt)
    bibliography
  }
  if appendix != none {
    heading(words.appendix)
    appendix
  }
}
