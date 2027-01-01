// > Compile-only.
#import "/lib.typ": jnteti
#import "/tests/assets/fonts.typ": fonts

#show: jnteti.with(
  title: [Tables],
  authors: ((name: "Author", affiliation: [University]),),
  fonts: fonts,
)

#figure(
  table(
    columns: (1fr, 1fr),
    ..range(160).map(i => [#metadata(i) #i #lorem(8)]),
  ),
  caption: [Long table],
)

#context {
  let cells = query(metadata).filter(it => type(it.value) == int)
  assert.eq(cells.map(it => it.value), range(160))
  assert(
    cells.last().location().page() > cells.first().location().page(),
  )
}
