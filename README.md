# jilid-artikel

Unofficial article layouts for Indonesian university journals.

| Function | Journal | Publisher |
| --- | --- | --- |
| `jnteti` | [Jurnal Nasional Teknik Elektro dan Teknologi Informasi](https://jurnal.ugm.ac.id/v3/JNTETI) | Universitas Gadjah Mada |

No journal listed here made or approved this package. Check with your journal
whether it accepts a PDF made with Typst before you submit.

For reports, proposals and theses, use
[jilid](https://typst.app/universe/package/jilid).

## Quick start

```sh
typst init @preview/jilid-artikel
```

Typst creates a folder with a short sample article in Indonesian. Replace its
text with yours.

To use an existing file, add this at its top:

```typ no-run
#import "@preview/jilid-artikel:0.1.0": jnteti

#show: jnteti.with(
  title: [Judul Artikel],
  authors: (
    (
      name: "Nama Penulis",
      affiliation: [Departemen, Universitas, Kota, Indonesia],
      email: "penulis@example.com",
    ),
  ),
  abstract: [Isi abstrak.],
  keywords: ("Satu", "Dua", "Tiga", "Empat"),
  bibliography: bibliography("refs.bib"),
)

= Pendahuluan
```

## Options

- `title`, `short-title`: article title, and a shorter one for each footer.
- `authors`: each author's `name`, `affiliation` and optional `email`. Use a
  list for several affiliations. Numbers are added for you.
- `abstract`, `keywords`: text and list shown under your title.
- `issue`: `volume`, `number`, `date` and `first-page`.
- `dates`: `received`, `revised` and `accepted`.
- `notice`: small text above your title, such as a licence and DOI.
- `conflicts`, `contributions`, `acknowledgments`: closing sections. Headings
  are added for you.
- `bibliography`, `appendix`: references, then any extra content.
- `lang`: `"id"` for Indonesian or `"en"` for English. This changes every
  label.
- `fonts`: `body` and `heading`.

To let a table or figure span both columns, add `scope: "parent"` to its
`figure`.

## Fonts

JNTETI uses Times New Roman and Arial. Where these fonts are missing, such as
in Typst's web app, upload them to your project or choose others:

```typ no-run
#import "@preview/jilid-artikel:0.1.0": jnteti

#show: jnteti.with(
  fonts: (body: "TeX Gyre Termes", heading: "TeX Gyre Heros"),
  // add your title, authors and other options here.
)
```

## Licence

Code is [MIT](LICENSE). Files in `template/` are MIT-0, which lets you use
them without attribution.

`src/jnteti.csl` adapts
[IEEE's citation style](https://github.com/citation-style-language/styles) and
stays under [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/).
