// Collect all Typst code blocks in README.md preceded by `<!-- TEST: test/name -->`,
#let examples = {
  read("/README.md")
    .matches(regex("<!-- TEST: (.+) -->\n```typ\n([\s\S]+?\n)```"))
    .map(((captures: (test, code))) => (test: test, code: code))
}

// Test that all the examples match code in the specified test.
// Tests against code between `/* TEST:SNIP */` marks or the whole file if the marks are not found.
// The marks can be in an indented block in which case the indentation in front of the start mark
// is removed from the lines of the test code.
#for example in examples {
  let test-code = read("/tests/" + example.test + "/test.typ")
  let extracted-code = {
    let match = test-code.match(
      regex("([^\n\S]*)/\* TEST:SNIP \*/\n([\s\S]+?\n[^\n\S]*)/\* TEST:SNIP \*/"),
    )
    if match == none { test-code } else {
      let (indent, code) = match.captures
      code.split("\n").map(it => it.trim(indent, at: start, repeat: false)).join("\n")
    }
  }

  assert.eq(example.code, extracted-code)
}
