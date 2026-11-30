"""Build the teaching decks in Slides/ with MkSlides (reveal.js).

    pixi run slides     # decks only, into Slides/_build
    pixi run build      # the book, then the decks into WebBook/_build/html/slides

Every *.md in Slides/ is a deck, and NAME.md is built to slides/NAME/, so its
URL does not change as decks are added. (MkSlides names a lone deck index.html
and several decks NAME.html; building each on its own avoids that.)

Decks use the book's figures by name, `figures/NAME.svg`. Those are copied from
WebBook/Images/Diagrams into a staging folder with the deck and Slides/css, so
the figures exist in one place only.
"""
import pathlib
import re
import shutil
import subprocess
import sys
import tempfile

ROOT = pathlib.Path(__file__).resolve().parent.parent
SLIDES = ROOT / "Slides"
DIAGRAMS = ROOT / "WebBook" / "Images" / "Diagrams"


MATH = re.compile(r"\$\$(.+?)\$\$|\$([^$\n]+?)\$", re.S)


def protect_math(md: str) -> str:
    """Let decks hold maths written as plain LaTeX.

    reveal.js runs markdown before KaTeX, so markdown would eat the LaTeX:
    `\\,` and `\\\\` lose a backslash, `_..._` becomes italics, and inside a
    display block a line of `=` or `- ...` turns into a heading or a list. Each
    display block is joined onto one line, and \\ _ * inside the maths are
    escaped so that markdown hands them back to KaTeX unchanged.
    """
    def esc(s: str) -> str:
        return s.replace("\\", "\\\\").replace("_", "\\_").replace("*", "\\*")

    def sub(m: re.Match) -> str:
        if m.group(1) is not None:
            return "$$" + esc(" ".join(line.strip() for line in m.group(1).strip().splitlines())) + "$$"
        return "$" + esc(m.group(2)) + "$"

    return MATH.sub(sub, md)


def build_deck(deck: pathlib.Path, out: pathlib.Path) -> None:
    with tempfile.TemporaryDirectory() as tmp:
        stage = pathlib.Path(tmp)
        (stage / deck.name).write_text(protect_math(deck.read_text()))
        shutil.copytree(SLIDES / "css", stage / "css")
        (stage / "figures").mkdir()
        for name in sorted(set(re.findall(r"figures/([\w.-]+)", deck.read_text()))):
            src = DIAGRAMS / name
            if not src.exists():
                sys.exit(f"{deck.name}: figures/{name} is not in {DIAGRAMS.relative_to(ROOT)}")
            shutil.copy2(src, stage / "figures" / name)
        subprocess.run(["mkslides", "build", str(stage), "-f", str(SLIDES / "mkslides.yml"), "-d", str(out)],
                       check=True, capture_output=True)
    print(f"built {out.relative_to(ROOT)}/")


def main(out: pathlib.Path) -> None:
    if out.exists():
        shutil.rmtree(out)
    for deck in sorted(SLIDES.glob("*.md")):
        build_deck(deck, out / deck.stem)


if __name__ == "__main__":
    main(ROOT / (sys.argv[1] if len(sys.argv) > 1 else "Slides/_build"))
