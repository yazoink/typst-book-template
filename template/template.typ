#import "functions.typ": *

// title page
#let titlepage(
  title,
  subtitle,
  author,
  year_printed,
  print_location,
  publisher,
) = [
  #set par(justify: false)

  #pad(
    x: narrow_padding,
    y: narrow_padding / 2,
    text[
      #align(center)[
        #text(author_size)[#author]

        #text(title_size)[*#title*]

        #text(14pt)[#subtitle]
      ]

      #align(center + bottom)[
        #if paper_size == "a6" [
          #image("/logo.png", width: logo_size_a6)
        ] else [
          #image("/logo.png", width: logo_size_a5)
        ]
        #text(press_size)[#publisher]

        #text(printed_size)[Printed in #print_location, #year_printed]
      ]
    ],
  )
  #pagebreak()
  #set par(justify: true)
]

// publishing info page
#let info_page(
  year_written,
  year_printed,
  year_edited,
  author,
  extra_publication_info,
) = text(small_font_size)[
  #pad(
    x: narrow_padding / 2,
    y: narrow_padding / 2,
    [
      Written by #author in #year_written \
      #if year_printed == year_edited [
        Edited and printed in #year_edited
      ] else [
        Edited in #year_edited \
        Printed in #year_printed
      ]

      Set in #font using Typst

      #if extra_publication_info != false [
        #align(bottom)[
          #extra_publication_info
        ]
      ]
    ],
  )
  #pagebreak()
]

// table of contents
#let table_of_contents() = [
  #show outline.entry.where(
    level: 1,
  ): set block(above: 1.2em)

  #v(new_chapter_spacing)
  #pad(x: contents_padding, y: contents_padding, outline(
    title: block(width: 100%, align(center)[Contents]),
    depth: 2,
  ))
  #new_page_if_odd
  #pagebreak()
]

// first line indent
#let first_line_indent(doc) = [
  #set block(spacing: 1.2em)
  #set par(
    first-line-indent: 1.5em,
    spacing: 0.65em,
  )
  #doc
]

#let custom-heading(it, reserve: 6em) = {
  block(breakable: false, it + v(reserve))
  v(-1 * reserve)
}

// main config
#let book_template(
  title: "Title",
  subtitle: "Lorem ipsum dolor sit amet",
  author: "John Doe",
  publisher: "XYZ Press",
  year_written: "2026",
  year_printed: "2026",
  year_edited: "2026",
  extra_pages: false,
  extra_publication_info: false,
  contents: true,
  print_location: "Antarctica",
  doc,
) = [
  // formatting
  #set text(
    font: font,
    size: font_size,
    lang: language,
  )
  #set page(paper: paper_size)
  #set page(margin: page_margins)

  #show heading: custom-heading
  #show figure.caption: set text(size: small_font_size)
  #show figure: set block(inset: (
    top: figure_padding_top,
    bottom: figure_padding_bottom,
  ))
  #set quote(block: true, quotes: true)
  #show quote: set pad(x: 3em)
  #set par(justify: true)

  // numbering
  #set enum(numbering: list_numbering)
  #set figure(numbering: figure_numbering)
  //#set heading(numbering: heading_numbering) // add numbers to headings

  // first pages
  #titlepage(title, subtitle, author, year_printed, print_location, publisher)
  #info_page(
    year_written,
    year_printed,
    year_edited,
    author,
    extra_publication_info,
  )

  #if extra_pages != false [
    #extra_pages
    #pagebreak()
    #new_page_if_even
  ]

  #if contents == true [
    #table_of_contents()
  ] else [
    #new_page_if_even
  ]

  // page numbering
  #set page(numbering: "1")
  #counter(page).update(1)

  // fancy titles
  /*#show heading: it => {
    show: block.with(
  		width: 100%,
  		height: 3em,
  		above: 3em,
  		below: 1em,
  		inset: 1em,
  		stroke: (x: 2pt, y: 1pt),
    )
   
    place(dx: -1em, dy: -2.3em, top + left, {
      set text(size: 2em, weight: "regular")
      show: box.with(
        fill: white,
        outset: (x: 0.1em, bottom: 0.3em),
      )
      text(
        size: 0.6em,
        tracking: 0.01em,
        upper[],
      )
      sym.space.med
      counter(heading).display()
    })
    place(dx: 1.1em, dy: 1em, bottom + right, {
      set text(weight: "bold", tracking: 0.05em)
      show: box.with(
        fill: white,
        outset: (x: 0.2em, y: 0.3em),
      )
      upper(it.body)
    })
  }*/

  // first line indent
  #show: first_line_indent(doc)

  #doc
]

