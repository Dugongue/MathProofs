# Finite-field sampling consequence (review draft)

Let $n\ge3$, $d_i\ge d$, and $T=2d-n+1\ge0$. Write $N_t^{(n)}=\binom{n+t-1}{n-1}$ and let $q$ be a prime power. Sample every coefficient of every $f_i$ independently and uniformly in $\mathbb F_q$, and fix $\ell=x_n$.

**Claim.** With probability at least $1-2\binom{n+T}{n}/q$, simultaneously for $0\le t\le T$ the quotient and its hyperplane section have the characteristic-uniform Hilbert functions predicted by the parity theorem. Consequently every $\ell:A_{t-1}\to A_t$ with $1\le t\le T$ has maximal rank. If $q>2\binom{n+T}{n}$, such a tuple exists over $\mathbb F_q$.

**Proof.** For each $t$, the parity theorem over the algebraic closure of $\mathbb F_q$ supplies a nonzero maximal-rank minor of the coefficient matrix $\bigoplus_i S_{t-d_i}\to S_t$; its degree in the sampled coefficients is its size, at most $N_t^{(n)}$. The same theorem for the quotient by $x_n$ supplies a nonzero minor of size at most $N_t^{(n-1)}$ in the restricted coefficients. Each polynomial is nonzero over $\mathbb F_q$ because nonzero over its algebraic closure is equivalent. The Schwartz–Zippel bound and a union bound give failure probability at most $\sum_{t=0}^T(N_t^{(n)}+N_t^{(n-1)})/q\le2\binom{n+T}{n}/q$. If all minors remain nonzero, both ranks are maximal in the claimed dimensions; the Lefschetz deduction in `Lefschetz.md` applies. $\square$

This is an existence and sampling bound, not a claim of optimal field size or a complexity improvement. It is a routine algebraic-probability consequence and should be treated as an appendix-level extension unless stronger finite-field content is obtained.
