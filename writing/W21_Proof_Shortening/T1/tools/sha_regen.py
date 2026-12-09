"""Regenerate lean/SHA256SUMS.txt from the committed (LF) blobs at HEAD, then verify every entry.

Run from anywhere inside the repository, after the Lean files are committed:
    python writing/W21_Proof_Shortening/T1/tools/sha_regen.py           # regenerate and verify
    python writing/W21_Proof_Shortening/T1/tools/sha_regen.py --check   # verify only

The hash of each file is that of `git show HEAD:lean/<file>`, so it does not depend on the line endings
of the working tree. The file list is `git ls-files '*.lean'` under lean/, sorted bytewise.
"""
import hashlib
import subprocess
import sys


def git(*args, cwd=None):
    return subprocess.run(['git', *args], cwd=cwd, check=True, capture_output=True).stdout


def main():
    check_only = '--check' in sys.argv
    root = git('rev-parse', '--show-toplevel').decode().strip()
    files = sorted(f[len('lean/'):] for f in git('ls-files', 'lean/*.lean', 'lean/**/*.lean', cwd=root).decode().split('\n')
                   if f.endswith('.lean'))
    files = sorted(set(files), key=lambda s: s.encode())
    sums = {f: hashlib.sha256(git('show', 'HEAD:lean/' + f, cwd=root)).hexdigest() for f in files}
    path = root + '/lean/SHA256SUMS.txt'
    if not check_only:
        with open(path, 'w', encoding='ascii', newline='\n') as out:
            for f in files:
                out.write(f'{sums[f]} *{f}\n')
    listed = {}
    for line in open(path, encoding='ascii').read().split('\n'):
        if line:
            h, f = line.split(' ', 1)
            listed[f.lstrip('*')] = h
    bad = [f for f in files if listed.get(f) != sums[f]]
    extra = [f for f in listed if f not in sums]
    print(f'entries: {len(listed)}; Lean files at HEAD: {len(files)}')
    print(f'mismatches against HEAD blobs: {len(bad)}' + (': ' + ', '.join(bad) if bad else ''))
    print(f'entries without a file: {len(extra)}' + (': ' + ', '.join(extra) if extra else ''))
    eol = [ln for ln in git('ls-files', '--eol', 'lean', cwd=root).decode().split('\n')
           if ln.rstrip().endswith('.lean') and 'w/lf' not in ln]
    print(f'working-tree Lean files that are not LF: {len(eol)}')
    for ln in eol:
        print('  ' + ln)
    sys.exit(1 if bad or extra else 0)


if __name__ == '__main__':
    main()
