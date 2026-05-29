// TODO 1: In my-template.typ, extend `paper` to accept a named parameter
//         `abstract: none`. When non-none, render it after the title block
//         in italic, indented with `pad(x: 2em, ...)`.


// TODO 2: Also extend `paper` to accept `keywords: ()`. When non-empty,
//         render "Keywords: a, b, c." below the abstract.


// TODO 3: Below, import the updated template and call it with:
//         - title
//         - authors (array of 1-2 strings)
//         - abstract (one paragraph)
//         - keywords (array of >=3 strings)


// TODO 4: Write two sections of dummy content using #lorem(80).


// TODO 5: Define a helper #let highlight(body) = ... that draws body with
//         a yellow background. Use it once inside one of the sections.

// Replace the line below with your own #show: paper.with(...) call.
#import "my-template.typ": paper
#show: paper.with(title: "Replace me", authors: ("Your Name",))
