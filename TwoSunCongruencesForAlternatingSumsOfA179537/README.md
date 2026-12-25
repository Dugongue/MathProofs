# Two congruences of Sun for alternating sums of A179537

Status: written proof, audited once; not peer-reviewed.

## Summary

For $a(n)=\sum_k\binom nk^2\binom{n-k}k^2(-16)^k$ (OEIS A179537), Z.-W. Sun conjectured two congruences modulo $p^2$ for the alternating sums $S(p)=\sum_{k<p}(-1)^ka(k)$ and $T(p)=\sum_{k<p}(42k+37)(-1)^ka(k)$. We prove both:

- $S(p)\equiv0\pmod{p^2}$ for every prime $p$ with $\left(\frac p7\right)=-1$;
- $T(p)\equiv p\bigl(21\left(\frac p7\right)+16\bigr)\pmod{p^2}$ for every prime $p$ (including $p=7$).

The proof decomposes $a(k)$ by the identity $\binom kj\binom{k-j}j=\binom k{2j}\binom{2j}j$ and evaluates the inner alternating sums of $\binom k{2j}^2$ and $(2k+1-2j)\binom k{2j}^2$ modulo $p^2$ term by term. This gives, for every odd prime, $S(p)\equiv\sum_{j\le(p-1)/2}\binom{2j}j^3$ and $T(p)\equiv21p(-63)^{(p-1)/2}+16p$ modulo $p^2$. The congruence for $T(p)$ then follows from Euler's criterion; that for $S(p)$ from a theorem of Z.-H. Sun, for which we also include a self-contained proof via Deuring's supersingularity criterion for the CM curve with $j=-3375$.

## Results

| Result | Statement | Where |
|---|---|---|
| Lemma 2.1 | $(-16)^j\sum_{k<p}(-1)^k\binom k{2j}^2\equiv\binom{2j}j\pmod{p^2}$ | [Proof](Proof.md), §2 |
| Lemma 2.2 | Exact closed form for $\binom{2j}j\sum_{k<n}(-1)^k(2k+1-2j)\binom k{2j}^2$; it is $\equiv(-1)^jp\pmod{p^2}$ at $n=p$ | [Proof](Proof.md), §2 |
| Lemma 2.3 | $\sum_{j\le(p-1)/2}(21j+8)\binom{2j}j^3\equiv8p\pmod{p^2}$, via an exact telescoping identity | [Proof](Proof.md), §2 |
| Theorem B | $T(p)\equiv p(21(\frac p7)+16)\pmod{p^2}$ for every prime $p$ | [Proof](Proof.md), §3 |
| (4.1) | $S(p)\equiv\sum_{j\le(p-1)/2}\binom{2j}j^3\pmod{p^2}$ for odd $p$ | [Proof](Proof.md), §4 |
| Theorem A | $S(p)\equiv0\pmod{p^2}$ when $(\frac p7)=-1$ | [Proof](Proof.md), §4 |
| Remark | $S(p)\equiv4x^2-2p\pmod{p^2}$ for $p=x^2+7y^2$ (using [KLMSY]) | [Proof](Proof.md), §4 |

## What is new

Theorems A and B are, to our knowledge, not previously published. The congruence $\sum_{j\le(p-1)/2}\binom{2j}j^3\equiv0\pmod{p^2}$ for $p\equiv3,5,6\pmod7$ is due to Z.-H. Sun [ZHS] (also [KLMSY]); the split case is due to [KLMSY]. Our self-contained proof of the inert case follows the same route through Legendre polynomials, using Deuring's criterion.

## Open questions

- Theorem A does not extend to $p^3$ (already $S(3)=-63\not\equiv0\pmod{27}$). Is there a natural closed form for $S(p)$ and $T(p)$ modulo $p^3$?
- Do the termwise reductions of Lemmas 2.1 and 2.2 extend to sums $\sum_{k<n}$ with $n$ a multiple of $p$ or a power of $p$?

## References

- [Deu] M. Deuring, Die Typen der Multiplikatorenringe elliptischer Funktionenkörper, Abh. Math. Sem. Hansischen Univ. 14 (1941), 197–272.
- [KLMSY] J. Kibelbek, L. Long, K. Moss, B. Sheller and H. Yuan, Supercongruences and complex multiplication, J. Number Theory 164 (2016), 166–178; arXiv:1210.4489.
- [La] S. Lang, Elliptic Functions, 2nd ed., Springer, 1987.
- [Si] J. H. Silverman, The Arithmetic of Elliptic Curves, 2nd ed., Springer, 2009.
- [ZHS] Z.-H. Sun, Congruences concerning Legendre polynomials II, J. Number Theory 133 (2013), 1950–1976; arXiv:1012.3898.
