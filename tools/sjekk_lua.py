"""Enkel strukturkontroll av Lua-filene (PC-en har ingen Lua-tolk).

Kontrollerer at blokker (function/if/for/while/do ... end, repeat ... until),
parenteser, klammer og strenger gar opp. Finner ikke alle feil, men de vanligste.
"""
import re
import sys
from pathlib import Path

TOKEN = re.compile(r'--\[\[.*?\]\]|--[^\n]*|"(?:[^"\\\n]|\\.)*"|\'(?:[^\'\\\n]|\\.)*\'|\[\[.*?\]\]'
                   r'|[A-Za-z_]\w*|[(){}\[\]]|\n|"|\'', re.S)
OPEN = {"(": ")", "{": "}", "[": "]"}


def check(path):
    text = Path(path).read_text(encoding="utf-8")
    line, stack, errors = 1, [], []
    pending_do = 0  # for/while venter pa sin "do"
    for m in TOKEN.finditer(text):
        t = m.group()
        if t == "\n":
            line += 1
            continue
        if t.startswith("--") or (len(t) > 1 and t[0] in "\"'") or t.startswith("[["):
            line += t.count("\n")
            continue
        if t in ('"', "'"):
            errors.append("%s:%d: streng er ikke avsluttet" % (path, line))
            continue
        if t in OPEN:
            stack.append((OPEN[t], line))
        elif t in ")}]":
            if not stack or stack[-1][0] != t:
                errors.append("%s:%d: uventet %s" % (path, line, t))
            else:
                stack.pop()
        elif t in ("function", "if"):
            stack.append(("end", line))
        elif t in ("for", "while"):
            pending_do += 1
            stack.append(("end", line))
        elif t == "do":
            if pending_do:
                pending_do -= 1
            else:
                stack.append(("end", line))
        elif t == "repeat":
            stack.append(("until", line))
        elif t in ("end", "until"):
            if not stack or stack[-1][0] != t:
                errors.append("%s:%d: uventet %s" % (path, line, t))
            else:
                stack.pop()
    for want, ln in stack:
        errors.append("%s:%d: mangler %s for blokken som starter her" % (path, ln, want))
    return errors


if __name__ == "__main__":
    bad = []
    for p in sys.argv[1:]:
        bad += check(p)
    print("\n".join(bad) if bad else "ok: %d filer" % len(sys.argv[1:]))
    sys.exit(1 if bad else 0)
