"""Count Lean source size for W21 (T1).

For each file: raw lines, code lines (non-blank, after removing `--` and `/- -/` comments),
code characters (non-whitespace characters of the code lines), and the longest raw line.
Usage: python leancount.py FILE.lean [FILE.lean ...]
"""
import os
import re
import sys


def strip_comments(s):
    out, i, depth = [], 0, 0
    while i < len(s):
        if s.startswith('/-', i):
            depth += 1
            i += 2
            continue
        if depth > 0 and s.startswith('-/', i):
            depth -= 1
            i += 2
            continue
        if depth == 0 or s[i] == '\n':
            out.append(s[i])
        i += 1
    return '\n'.join(re.sub(r'--.*$', '', ln) for ln in ''.join(out).split('\n'))


def main(paths):
    tot = [0, 0, 0]
    print('| File | Raw lines | Code lines | Code chars | Longest line |')
    print('|---|---|---|---|---|')
    for p in paths:
        s = open(p, encoding='utf-8').read()
        code = [ln for ln in strip_comments(s).split('\n') if ln.strip()]
        raw = s.count('\n')
        chars = sum(len(re.sub(r'\s', '', ln)) for ln in code)
        longest = max((len(ln) for ln in s.split('\n')), default=0)
        tot[0] += raw
        tot[1] += len(code)
        tot[2] += chars
        print(f'| `{os.path.basename(p)}` | {raw} | {len(code)} | {chars} | {longest} |')
    print(f'| **Total** | {tot[0]} | {tot[1]} | {tot[2]} | |')


if __name__ == '__main__':
    main(sys.argv[1:])
