"""Number the chapters from the table of contents, so figures, equations and
tables read N.k, where N is the chapter.

MyST numbers figures per page and has no notion of a chapter, but a page can
set a template for its enumerators in frontmatter:

    numbering: {enumerator: "12.%s", title: {enabled: true, enumerator: "12"}}

This script derives N from the order of `toc` in myst.yml and writes that line
into each chapter's frontmatter, replacing any earlier one. Chapters are the
children of a Part (a toc entry with a file and children). Part landing pages,
the landing page, the solutions and the draft-material section get no number.

Run from WebBook/ (the pixi tasks do this before every build):
    python -I scripts/number_chapters.py
"""
import pathlib
import re

import yaml

toc = yaml.safe_load(pathlib.Path("myst.yml").read_text())["project"]["toc"]
chapters = [c["file"] for part in toc if "file" in part for c in part.get("children", []) if "file" in c]

changed = 0
for n, f in enumerate(chapters, start=1):
    p = pathlib.Path(f)
    s = p.read_text()
    line = f'numbering: {{enumerator: "{n}.%s", title: {{enabled: true, enumerator: "{n}"}}}}'
    m = re.match(r"---\n(.*?)\n---\n", s, re.S)
    if m:
        body = [l for l in m.group(1).split("\n") if not l.startswith("numbering:")]
        new = "---\n" + "\n".join(body + [line]) + "\n---\n" + s[m.end():]
    else:
        new = f"---\n{line}\n---\n\n" + s
    if new != s:
        p.write_text(new)
        changed += 1
print(f"{len(chapters)} chapters numbered, {changed} files updated")
