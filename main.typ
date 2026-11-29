// import template
#import "template/template.typ": *

// import chapters
#import "chapters/intro.typ": intro
#import "chapters/i.typ": i
#import "chapters/ii.typ": ii
#import "chapters/iii.typ": iii

// stuff to put before table of contents
#let extra_pages = text[
  // dedication page
  #dedication(
    text[
      Lorem ipsum dolor sit amet consectetur adipiscing elit. Quisque faucibus
      ex sapien vitae pellentesque sem placerat. In id cursus mi pretium tellus
      duis convallis.
    ],
  )
]

#let extra_publication_info = text[
  Lorem ipsum dolor sit amet consectetur adipiscing elit. Quisque faucibus ex
  sapien vitae pellentesque sem placerat. In id cursus mi pretium tellus duis
  convallis.
]

/* main config
 *
 * - title: book title
 * - author: book author
 * - year_written: original publication year
 * - year_printed: year this edition printed
 * - year_edited: year this edition edited
 * - publisher: publisher name
 * - print_location: location of publisher
 * - extra_pages: content to put before table of contents -- set to false for
 *   none
 * - extra_publication_info: extra notes on the bottom of the publication info
 *   page -- set to false for none
 * - contents: toggle table of contents
 * - chapter_on_new_page: start chapters on new pages
 */
#show: doc => book_template(
  title: "Title",
  subtitle: "Lorem ipsum dolor sit amet",
  author: "John Doe",
  publisher: "XYZ Press",
  print_location: "Antarctica",
  year_written: "2026",
  year_edited: "2026",
  year_printed: "2026",
  extra_pages: extra_pages, // remove or set to false for no extra pages
  //contents: false, // disable table of contents
  extra_publication_info: extra_publication_info, // remove or set to false for no extra publication info
  doc,
)

// book content

// dictionary of chapters to pass to make_part or make_chapters
#let chapters = (
  // "chapter title": "content",
  "Chapter One": i,
  "Chapter Two": ii,
  "Chapter Three": iii,
)

/* part/chapter structure
 *
 * chapters are passed to make_part and make_chapters as an array structured as
 * above
 *
 * - print chapters:
 *     #make_chapters(chapters)
 *
 * - print parts:
 *     #make_part(title: "Part I", subtitle: "something or other", chapters_1)
 *     #make_part(title: "Part II", subtitle: "something or other", chapters_2)
 *   subtitle can be set to false to disable it
 *
 * - chapters and parts:
 *     #make_chapters(chapters)
 *     #make_part(title: "Part I", subtitle: "something or other", chapters_1)
 *     #make_part(title: "Part II", subtitle: "something or other", chapters_2)
 *
 * - singular chapter:
 *     #make_chapters(("Introduction": introduction))
 */

#make_chapters(("Introduction": intro))
#make_part(
  title: "Title",
  subtitle: "Lorem ipsum dolor sit amet",
  chapters,
)

#endpage // puts a logo on the last page

/* notes
 * - the logo is read from logo.png
 * - various options can be configured in template/vars.typ
 */
