r"""W21 / T2: put paper_proof.tex into a copy of appendix_theory.tex (never into paper/).

Usage: python splice_paper.py ORIGINAL_APPENDIX PAPER_PROOF OUT_APPENDIX [--clearpage]
Replaces the subsection "Proof of Theorem 2" (from its \subsection line to the line before the
`%---` rule above "The truncated Gamma prior"), and applies the two companion edits of
PAPER_DIFF.md, section 3 (notation lines 35 and 101). With --clearpage the subsection and the
next one start on new pages, to measure its length.
"""
import io
import sys

orig, proof, out = sys.argv[1:4]
clear = '--clearpage' in sys.argv
lines = io.open(orig, encoding='utf-8').read().split('\n')
new = io.open(proof, encoding='utf-8').read().rstrip('\n').split('\n')
start = next(i for i, l in enumerate(lines)
             if l.startswith(r'\subsection{Proof of Theorem~\ref{thm:joint}}'))
prior = next(i for i, l in enumerate(lines)
             if l.startswith(r'\subsection{The truncated Gamma prior}'))
end = prior - 1
while not lines[end].startswith('%---'):
    end -= 1
head, tail = lines[:start], lines[end:]
if clear:
    new = [r'\clearpage'] + new
    k = next(i for i, l in enumerate(tail) if l.startswith(r'\subsection{The truncated Gamma'))
    tail = tail[:k] + [r'\clearpage'] + tail[k:]
text = '\n'.join(head + new + [''] + tail)

OLD35 = r'(Appendix~\ref{pf:sec:mix} and Proposition~\ref{pf:prop:proper})'
NEW35 = r'(Appendix~\ref{pf:sec:mix} and Lemma~\ref{pf:lem:tp}(d))'
OLD101 = next(l for l in lines if l.startswith(r'\item[Proof of Theorem~\ref{thm:joint}.]'))
NEW101 = (r'\item[Proof of Theorem~\ref{thm:joint}.] $g_0$, a lower bound on the separation '
          r'(Lemma~\ref{pf:lem:gap}); $s_n$, $\eta_n$, $c_{\sup}$, and $n_{\sup}$ '
          r'(Lemma~\ref{pf:lem:sup}); $\underline\kappa$ and the constants $M_{(l)}$ and $C_{(l)}$ '
          r'of level $l$ (Section~\ref{sec:joint-result}); and, for level $l$, the constant '
          r'$c_{(l)}$, the sequence $\eta_{n,l}$, the thresholds $n_0^{(l)}$ and $n_{\sup,l}$, '
          r'and the event $\Omega_{\sup,l}$ (proof of the theorem).')
if new != lines[start:end]:  # companion edits only when the proof text is the new one
    for old, rep in ((OLD35, NEW35), (OLD101, NEW101)):
        if old in text:
            assert text.count(old) == 1, old[:60]
            text = text.replace(old, rep)
        else:
            assert rep in text, rep[:60]
io.open(out, 'w', encoding='utf-8', newline='\n').write(text)
print('replaced lines %d-%d (%d lines) by %d lines' % (start + 1, end, end - start, len(new)))
