#import "vars.typ": *

// if page number is odd, add a pagebreak
#let new_page_if_odd = text[
  #context if calc.odd(here().position().page) == true [
    #hide[a]
    #pagebreak()
  ]
]

// if page number is even, add a pagebreak
#let new_page_if_even = text[
  #context if calc.even(here().position().page) == true [
    #hide[a]
    #pagebreak()
  ]
]

#let dedication(content) = [
  #pad(
    x: narrow_padding * 2,
    y: narrow_padding * 2,
    align(left + horizon)[
      #text(small_font_size)[#content]
    ],
  )
]

// part chapters
#let part_chapter(title, content) = [
  #set par(justify: false)
  #if chapter_on_new_page == true [
    #v(new_chapter_spacing)
    #pad(x: narrow_padding, align(center)[== #title])
  ] else [
    #linebreak()
    #pad(left: narrow_padding, align(right)[== #title])
  ]
  #set par(justify: true)
  #content
]

// chapters
#let chapter(title, content) = [
  #set par(justify: false)
  #if chapter_on_new_page == true [
    #v(new_chapter_spacing)
    #if chapter_titles_bold == true [
      #pad(x: narrow_padding, align(center)[= *#title*])
    ] else [
      #pad(x: narrow_padding, align(center)[= #title])
    ]
  ] else [
    #linebreak()
    #if chapter_titles_bold == true [
      #pad(left: narrow_padding, align(right)[= *#title*])
    ] else [
      #pad(left: narrow_padding, align(right)[= #title])
    ]
  ]
  #set par(justify: true)
  #content
]

// fancy figures
#let fancy_figure(img, caption, size) = [
  #pad(
    x: narrow_padding,
    y: narrow_padding,
    text[
      align(center + horizon)[
      #figure(
        rect(image(img), width: size),
        caption: [#caption],
      )
      ]
    ],
  )
]

// print out chapters
#let make_chapters(chapters) = [
  #let i = counter("i")
  #let n = counter("n")

  #counter("i").update(0)
  #counter("n").update(chapters.len())

  #for (k, v) in chapters.pairs() [
    #i.step()
    #chapter(k, v)
    #if chapter_on_new_page == true [
      #context if i.get() != n.get() [
        #pagebreak()
      ]
    ]
  ]
]

/* print part with chapters
 *
 * set subtitle to false for no subtitle
 */
#let make_part(
  title: "Part I",
  subtitle: "Something or other",
  title_page: true,
  chapters,
) = [
  #if title_page == true [
    #set page(numbering: none)
    #new_page_if_even

    #align(right + horizon)[
      #pad(left: narrow_padding, align(right)[= *#title*])
      #if subtitle != false [
        #subtitle
      ]
    ]

    #pagebreak()
    #hide[a]

    // chapters
    #set page(numbering: "1")
  ] else [
    #pagebreak()
    #hide[= #title]
  ]

  #let i = counter("i")
  #let n = counter("n")

  #counter("i").update(0)
  #counter("n").update(chapters.len())

  #for (k, v) in chapters.pairs() [
    #i.step()
    #part_chapter(k, v)
    #if chapter_on_new_page == true [
      #context if i.get() != n.get() [
        #pagebreak()
      ]
    ]
  ]
]

#let endpage = [
  #set page(numbering: none)
  #new_page_if_odd
  #align(center + horizon)[
    #if paper_size == "a6" [
      #image("/logo.png", width: logo_size_a6)
    ] else [
      #image("/logo.png", width: logo_size_a5)
    ]
  ]
]

#let blank_page = [
  #hide[a]
  #pagebreak()
  #hide[a]
  #pagebreak()
]
