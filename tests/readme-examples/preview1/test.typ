// NOTE: This example won't compile without a PDF file.
//       Keep the test for formatting and other checks.
#assert-panic(() => [
  /* TEST:SNIP */
  #import "@preview/pocket8zines:0.1.0": preview

  #set page(margin: 10mm, flipped: true)

  #preview(
    pdf: (
      path: path("document.pdf"),
      start: 1,
      fit: "contain",
    ),
  )
  /* TEST:SNIP */
])
