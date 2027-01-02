// > Compile-only.
#import "/lib.typ": jiki, jnteti
#import "/tests/assets/fonts.typ": fonts

#let author = (name: "Penulis", affiliation: [Universitas])
#let fails-with(message, ..args) = {
  let found = catch(() => jnteti(
    ..(authors: author) + args.named(),
    [],
  ))
  assert(found != none, message: "expected an error: " + message)
  assert(
    found.contains(message),
    message: "expected " + repr(message) + " in: " + found,
  )
}

#fails-with("`lang` must be", lang: "de")
#fails-with("needs at least one author", authors: ())
#fails-with("needs at least one author", authors: "Budi")
#fails-with("`authors` expects a dictionary", authors: ("Budi",))
#fails-with("each author needs `affiliation`", authors: (name: "Budi"))
#fails-with("`authors.name` must be text", authors: (
  name: [Budi],
  affiliation: [Universitas],
))
#fails-with(
  "unknown option `authors.mail`",
  authors: author + (mail: "x"),
)
#fails-with("unknown option `issue.vol`", issue: (vol: 1))
#fails-with("unknown option `dates.sent`", dates: (sent: "x"))
#fails-with("unknown option `fonts.title`", fonts: (title: "Arial"))
#fails-with(
  "need `id`",
  abstract: (en: [Abstract]),
  fonts: fonts,
)

#assert(catch(() => jiki(lang: "id", [])).contains("English"))
#assert(catch(() => jiki(anonymous: false, [])).contains("author"))
#assert.eq(
  catch(() => jiki(fonts: (body: "Libertinus Serif"), [])),
  none,
)
