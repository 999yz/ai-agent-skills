"""Minimal pdftoppm stand-in backed by PDFium, for hosts without poppler.

Only the invocation used by create-plan is supported:
    pdftoppm -png -r <dpi> <input.pdf> <output-prefix>
which must emit <output-prefix>-<N>.png for every page. Extra poppler flags are
ignored rather than rejected so callers do not break on -f/-l style args.
"""
from __future__ import annotations

import sys

import pypdfium2 as pdfium


def main(argv: list[str]) -> int:
    dpi = 150
    first: int | None = None
    last: int | None = None
    positional: list[str] = []

    index = 0
    while index < len(argv):
        arg = argv[index]
        if arg == "-r":
            index += 1
            dpi = int(argv[index])
        elif arg == "-f":
            index += 1
            first = int(argv[index])
        elif arg == "-l":
            index += 1
            last = int(argv[index])
        elif arg.startswith("-"):
            pass
        else:
            positional.append(arg)
        index += 1

    if len(positional) < 2:
        print("usage: pdftoppm -png -r <dpi> <input.pdf> <output-prefix>", file=sys.stderr)
        return 2

    source, prefix = positional[0], positional[1]
    document = pdfium.PdfDocument(source)
    total = len(document)
    start = first or 1
    stop = min(last or total, total)
    width = max(1, len(str(total)))

    for page_number in range(start, stop + 1):
        page = document[page_number - 1]
        page.render(scale=dpi / 72).to_pil().save(
            f"{prefix}-{page_number:0{width}d}.png"
        )
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
