/// PDF~file utilities.

/// Tries to~find the~page count of~the~PDF~document.
#let get-page-count(pdf) = {
  let data = read(pdf, encoding: none)

  let template = bytes("/Type/Pages/Count")
  for i in range(1024) {
    if data.len() < i + template.len() { return none }

    if data.slice(i, count: template.len()) == template {
      let slice = str(data.slice(i, count: template.len() + 4))
      let match = slice.match(regex("/Type/Pages/Count (\d+)"))
      let pages = int(match.captures.at(0))

      return pages
    }
  }

  return none
}
