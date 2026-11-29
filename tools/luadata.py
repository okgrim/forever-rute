"""Leser Lua-datafiler fra ForeverDB uten a kjore dem.

Filene er rene data: linjer pa formen  t[nokkel]=verdi  under  local t = D.navn.
Verdiene tolkes som tekst (tall, strenger, nil, tabeller). Ingen kode kjores.
"""
import re

_HEAD = re.compile(r"local t = D\.(\w+)")
_ROW = re.compile(r't\[(?:"((?:[^"\\]|\\.)*)"|(-?\d+))\]=')


class _P:
    def __init__(self, s, i=0):
        self.s, self.i = s, i

    def value(self):
        s, i = self.s, self.i
        c = s[i]
        if c == "{":
            return self.table()
        if c == '"':
            j = i + 1
            out = []
            while s[j] != '"':
                if s[j] == "\\":
                    j += 1
                    out.append({"n": "\n", "t": "\t"}.get(s[j], s[j]))
                else:
                    out.append(s[j])
                j += 1
            self.i = j + 1
            return "".join(out)
        m = re.compile(r"-?\d+\.?\d*(?:[eE][-+]?\d+)?|nil|true|false").match(s, i)
        if not m:
            raise ValueError("ukjent verdi ved %d: %r" % (i, s[i:i + 30]))
        self.i = m.end()
        tok = m.group()
        if tok == "nil":
            return None
        if tok in ("true", "false"):
            return tok == "true"
        return float(tok) if ("." in tok or "e" in tok or "E" in tok) else int(tok)

    def table(self):
        s = self.s
        self.i += 1
        arr, dct = [], {}
        while True:
            c = s[self.i]
            if c == "}":
                self.i += 1
                break
            if c == ",":
                self.i += 1
                continue
            if c == "[":
                self.i += 1
                k = self.value()
                assert s[self.i] == "]"
                self.i += 2  # ]=
                dct[k] = self.value()
                continue
            m = re.compile(r"([A-Za-z_]\w*)=").match(s, self.i)
            if m and m.group(1) not in ("nil", "true", "false"):
                self.i = m.end()
                dct[m.group(1)] = self.value()
                continue
            arr.append(self.value())
        if dct:
            for n, v in enumerate(arr, 1):
                dct[n] = v
            return dct
        return arr


def load(paths, wanted):
    """Returnerer {tabellnavn: {nokkel: verdi}} for tabellene i wanted."""
    out = {name: {} for name in wanted}
    for path in paths:
        cur = None
        with open(path, encoding="utf-8", errors="replace") as fh:
            for line in fh:
                h = _HEAD.search(line)
                if h:
                    cur = h.group(1) if h.group(1) in out else None
                    continue
                if cur is None or not line.startswith("t["):
                    continue
                m = _ROW.match(line)
                if not m:
                    continue
                key = m.group(1) if m.group(1) is not None else int(m.group(2))
                try:
                    out[cur][key] = _P(line, m.end()).value()
                except (ValueError, IndexError, AssertionError):
                    pass
    return out
