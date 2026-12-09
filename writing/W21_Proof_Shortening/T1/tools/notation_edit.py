"""The edits that T1's paper_proof.tex needs in the shared notation section (pf:sec:notation).

Applied by build_paper.sh to a copy of lines 1-105 of paper/sections/appendix_theory.tex; paper/ itself is
never written. Both edits are agreed with the T2 lead (COORDINATION.md: N1 in C3, N2 in C4) and are
listed in PAPER_DIFF.md as N1 and N2. Each replacement must match exactly once, or the script stops.

usage: python notation_edit.py HEAD_FILE
"""
import sys

EDITS = [
    # N1 (line 100): the constants A_0 and lambda_0 no longer exist.
    (r"$B_2$, $A_0$, $\lambda_0$, $C_f$, and $M_1$ in \eqref{pf:eq:M1}",
     r"$B_2$, $C_f$, and $M_1$ in \eqref{pf:eq:M1}"),
    # N2 (lines 51-60): the posterior at a given penalty, Pi_lambda, and its formula pf:eq:post are not used
    # by either proof; Lemma pf:lem:coord(b) no longer states the identity Pi_lambda = N_lambda/N_lambda(R^n).
    (r"""For $\lambda>0$, the posterior of $\theta$ given the penalty $\lambda$, at $\sigma=1$, is, for Borel $B\subset\R^n$,
\begin{equation}\label{pf:eq:post}
\Pi_\lambda(B\mid y)=\frac{\int_B\exp\{-\sum_{i}\rho_\tau(y_i-\theta_i)-\lambda\|\Dr\theta\|_1\}\,d\theta}
{\int_{\R^n}\exp\{-\sum_{i}\rho_\tau(y_i-\theta_i)-\lambda\|\Dr\theta\|_1\}\,d\theta}.
\end{equation}
The posterior \eqref{eq:post-random} of Theorem~\ref{thm:contraction} is not $\Pi_\lambda$ at a given $\lambda$: at $\sigma_0=1$ it integrates the numerator and the denominator of \eqref{pf:eq:post}, each multiplied by $\lambda^{m}$, over the prior $G_n$ of the penalty. Appendix~\ref{pf:sec:reduction} reduces a general $\sigma_0$ to this case. We write $\Pi(\cdot\mid y)$ for the posterior \eqref{eq:post-random} and, for Borel $B\subset\R^n$,
\[
\Nl(B)=\int_Be^{-\Lh(\theta-\thetas)}\,d\nul(\theta),
\]
so that $\Pi_\lambda(B\mid y)=\Nl(B)/\Nl(\R^n)$ (Lemma~\ref{pf:lem:coord}(b)) and, at $\sigma_0=1$, $\Pi$ is the mixture \eqref{pf:eq:mix}. From the end""",
     r"""We write $\Pi(\cdot\mid y)$ for the posterior \eqref{eq:post-random} of Theorem~\ref{thm:contraction}, in which the penalty is integrated over its prior $G_n$; Appendix~\ref{pf:sec:reduction} reduces a general $\sigma_0$ to $\sigma_0=1$. For $\lambda>0$ and Borel $B\subset\R^n$ let
\[
\Nl(B)=\int_Be^{-\Lh(\theta-\thetas)}\,d\nul(\theta).
\]
At $\sigma_0=1$, $\Pi$ is the mixture \eqref{pf:eq:mix}. From the end"""),
]


def main(path):
    s = open(path, encoding='utf-8', newline='').read()
    for old, new in EDITS:
        if s.count(old) != 1:
            sys.exit('notation_edit.py: expected exactly one match for: ' + old[:60])
        s = s.replace(old, new)
    open(path, 'w', encoding='utf-8', newline='').write(s)


if __name__ == '__main__':
    main(sys.argv[1])
