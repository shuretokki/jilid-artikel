// > Compile-only.
#import "/lib.typ": (
  cakrawala-pendidikan, jnteti, jsinbis, khazanah-informatika,
)

#for journal in (
  cakrawala-pendidikan,
  jnteti,
  jsinbis,
  khazanah-informatika,
) {
  journal(
    title: [Draft],
    authors: (name: "Author", affiliation: [University]),
    fonts: "bundled",
    lorem(60),
  )
}
