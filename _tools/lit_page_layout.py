#!/usr/bin/env python3
"""lit_page_layout.py - layout pass for the literature digest pages of the knowledge repo (owner's request 2026-12-04:
papers visually separated by a faint line, and an index of works on the page).

On a markdown page whose sources are '### ' headings under '## ' section headings it
  1. puts <hr class="entry-sep" id="src-N"> before every '### ' entry (faint line; also the jump target);
  2. writes an "Index of works" block before the first '## ' heading: one list per section that has entries,
     one line per source ("First author et al. year - title" when the heading reads "Authors (year). Title. ...",
     else the heading itself), each linking to #src-N.
Idempotent: earlier separators and the earlier index (between the marker comments) are removed first.
The CSS for both is in assets/css/site.css (hr.entry-sep, .lit-index).
Usage: python lit_page_layout.py PAGE.md [PAGE.md ...]     (or import and call layout(text))"""
import html, re, sys

START, END = "<!-- lit-index:start -->", "<!-- lit-index:end -->"
SEP = re.compile(r'^<hr class="entry-sep"[^>]*>\s*$')


def label(head):
    """'Galli G, Hofstetter H, Birnstiel ML (1981). Two conserved ... elements. Nature 294' -> 'Galli et al. 1981 - Two ...'"""
    m = re.match(r"(.+?)\s*\((\d{4}[a-z]?)\)\.?\s*(.*)$", head)
    if not m:
        return head
    auth, year, rest = m.groups()
    names = [a.strip() for a in re.split(r",|&|\band\b", auth) if a.strip()]
    names = [" ".join(w for w in a.split() if not re.fullmatch(r"[A-Z]{1,3}\.?", w)) or a for a in names]
    names = [a for a in names if a not in ("et al.", "et al")]
    who = names[0] if len(names) == 1 else f"{names[0]} & {names[1]}" if len(names) == 2 else f"{names[0]} et al."
    t = re.match(r"(.*?[A-Za-z0-9)]{2}\**[.?])(?:\s|$)", rest)          # title = up to the first sentence end (not "S.")
    return f"{who} {year} - {t.group(1).rstrip('.') if t else rest}"


def inline(md):
    s = html.escape(md, quote=False)
    return re.sub(r"\*([^*]+)\*", r"<em>\1</em>", s)


def layout(text):
    # strip the earlier index and separators
    text = re.sub(re.escape(START) + r".*?" + re.escape(END) + r"\n*", "", text, flags=re.S)
    lines = [l for l in text.split("\n") if not SEP.match(l)]
    out, sections, fence, n, prev = [], [], False, 0, ""
    first_h2 = None
    for l in lines:
        if l.startswith("```"):
            fence = not fence
        if not fence and l.startswith("## "):
            if first_h2 is None:
                first_h2 = len(out)
            sections.append([l[3:].strip(), []])
        if not fence and l.startswith("### ") and sections:
            n += 1
            while out and out[-1] == "":
                out.pop()
            out += ["", f'<hr class="entry-sep" id="src-{n}">', ""]
            sections[-1][1].append((n, l[4:].strip()))
        out.append(l)
    if first_h2 is None or n == 0:
        return "\n".join(out)
    idx = [START, '<nav class="lit-index" markdown="0">', f'<h2 id="index-of-works">Index of works ({n})</h2>']
    for title, ents in sections:
        if ents:
            idx.append(f'<p class="lit-index-sec">{inline(title)}</p>')
            idx.append("<ol>" + "".join(f'<li value="{k}"><a href="#src-{k}">{inline(label(h))}</a></li>' for k, h in ents) + "</ol>")
    idx += ["</nav>", END, ""]
    out[first_h2:first_h2] = idx
    return "\n".join(out)


if __name__ == "__main__":
    for p in sys.argv[1:]:
        t = open(p, encoding="utf-8").read()
        new = layout(t)
        open(p, "w", encoding="utf-8", newline="\n").write(new)
        print(p, new.count('class="entry-sep"'), "entries", file=sys.stderr)
