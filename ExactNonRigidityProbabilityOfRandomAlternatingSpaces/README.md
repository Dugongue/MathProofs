# Transvections and the exact probability that a random alternating matrix space is non-rigid

Status: written proof, audited once; not peer-reviewed.

## Summary

Let $S$ be a uniformly random $m$-dimensional subspace of the space $\Lambda(n,q)$ of alternating $n\times n$ matrices
over $\mathbb F_q$, with $\mathrm{GL}_n(q)$ acting by congruence $M\mapsto P^TMP$. The preprint *Random alternating
matrix spaces are rigid exactly from dimension three* (Hexagon 2612.04193) proves that for $3\le m\le N-3$ the
automorphism group of $S$ is the group of scalars with probability at least $1-3q^{-n/40}$, and asks (its
Question 10.2) whether, for fixed $m\ge3$, the failure probability is $q^{-(m-2)(n-1)+O(1)}$, suggesting maps
conjugate to $\mathrm{diag}(a,\dots,a,b)$ as the extremal event.

We answer the question positively and with the exact constant: the failure probability is
$M(n,m,q)\,(1+O(q^{-(m-2)n+m^2+5m+8}))$ for an explicit $M\asymp q^{-(m-2)(n-1)+m-1}$. The extremal event is,
however, a different one. Non-rigidity is governed by *near-radical vectors*: nonzero $v$ such that the
functionals $\omega(v,\cdot)$, $\omega\in S$, span at most a line. Such a $v$ yields a whole root group of
transvections fixing $S$ pointwise. The diagonal-type event of the question has probability only
$\asymp q^{-(m-1)(n-1)}$. We also obtain the second-order term of the enumeration of congruence classes, the typical
automorphism group of a non-rigid space (scalars times one root group, of order $q(q-1)$), and the corresponding
statement for $p$-groups of class two and exponent $p$.

## Results

All results are proved in [Exact non-rigidity probability](Proof.md). Here $m\ge3$ and $n\ge n_0(m)$, an explicit
threshold with $n_0(3)=104$ and $n_0(m)=4m+5$ for $m\ge7$; $q$ is an arbitrary prime power.

| Result | Statement | Where proved |
|---|---|---|
| Theorem 1 (new) | $\Pr[\mathrm{Aut}(S)\ne\mathbb F_q^\times I] = M(n,m,q)(1+\theta)$, $\lvert\theta\rvert\le q^{-(m-2)n+m^2+5m+8}$, with $M = [n]_q\,r(n-1)\,q^{-m(n-1)}$; the same holds for the near-radical event | Section 8 |
| Theorem 2 (new) | Exact first-order value of the correction $\eta$ in $g(n,m) = (1+\eta)\binom Nm_q/\lvert\mathrm{PGL}_n(q)\rvert$; transvections and diagonal-type maps both contribute | Section 8 |
| Theorem 3 (new) | Conditionally on non-rigidity, $\mathrm{Aut}(S) = \mathbb F_q^\times\cdot\{I+c\,vf^T\}$ with $f(v)=0$, with probability $\ge1-q^{-n+m^2+5m+11}$ | Section 8 |
| Proposition 4 (new) | For $q\ge3$, the probability that $\mathrm{Aut}(S)$ contains a conjugate of $\mathrm{diag}(a,\dots,a,b)$, $a\ne b$, is $[n]_q q^{-m(n-1)}(1+O(q^{-2n+2m}))$, a factor $\asymp q^{-(n+m-2)}$ below $M$ | Section 8 |
| Corollary 5 (new) | For odd $p$, the class-two exponent-$p$ group $G_S$ has $\lvert\mathrm{Aut}(G_S)\rvert\ne(p-1)p^{nm}$ with probability $M(n,m,p)(1+\theta)$, and then typically $\lvert\mathrm{Aut}(G_S)\rvert=(p-1)p^{nm+1}$ | Section 9 |
| Remark (new) | Theorems 1–3 hold for subspaces of codimension $m$ | Section 9 |
| Lemmas 5.2, 5.3, 9.1 (known) | Fixed forms of unipotent maps; $\delta(X_R)\ge D(R)/2-n$; $\lvert\mathrm{Aut}(G_S)\rvert = p^{nm}\lvert\mathrm{Aut}(S)\rvert$ | Sections 5, 9 (proofs included) |

## What is new and what is known

* The question answered is Question 10.2 of [R]. Lemmas 5.2 and 5.3 are Lemma 3.1 and Lemma 4.1(a) of [R], and
  Lemma 9.1 is Lemma 9.1 of [R], a standard consequence of Baer's correspondence [B]; we give complete proofs so that
  nothing depends on [R]. The first-moment bound over the group (Lemma 4.1) is the standard method.
* New, as far as we know: the identification of near-radical vectors and transvections as the dominant mechanism;
  the exact asymptotics of Theorems 1 and 2; the structure statement of Theorem 3; and Proposition 4, which shows
  that the diagonal-type event suggested in [R] has the wrong order. The one-eigenspace bound Lemma 5.1 is
  elementary and may be folklore.
* In the linear range $m=\Theta(n)$, Bläser, Li, Qiao and Rogovskyy [BLQR] bound the average order of the
  automorphism group; their error $q^{-\Omega(n^2)}$ is consistent with Theorem 1. Earlier results on the
  automorphism groups of random alternating spaces are due to Li and Qiao [LQ] and to Brooksbank, Li, Qiao and
  Wilson [BLQW]. None of these treats fixed $m$ or identifies the extremal event.

## Related results

* *Random alternating matrix spaces in at least fourteen variables are rigid with probability tending to one as the
  field grows* treats the complementary regime: fixed $n\ge14$, every $3\le m\le N-3$, and $q\to\infty$, with a
  non-explicit bound $O_{n,m}(1/q)$ for the probability of non-rigidity. Its Proposition 4.2 sharpens the bound of
  Lemma 5.3 for elements of prime order.
* *Nets of alternating forms in six variables are never rigid* and *Four-dimensional spaces of alternating forms in
  five variables are not rigid* treat small $n$: for $q\ge3$ there are no rigid subspaces for $(n,m)=(6,3)$, $(6,12)$,
  $(5,4)$, $(5,6)$, and for $n\le5$ none except possibly for $(5,5)$.
* The duality $S\mapsto S^\perp$ of Section 9 also appears, in an equivalent form, in §1 of the six-variable package;
  it is a standard fact and is proved in both places for self-containedness.

## Open questions

* **Larger $m$.** The proofs cover $3\le m\le(n-5)/4$ (and the dual range). The restriction $n\ge4m+5$ is used to make
  the event "$S$ contains a nonzero decomposable form $f\wedge g$" and the non-injectivity terms negligible. Is $M$
  still the right asymptotic for $(n-5)/4<m\le N/2$?
* **Small $n$.** The threshold $n_0(m)$ is not optimised (Question 10.3 of [R] concerns small $n$). For which $n$
  does the transvection event begin to dominate?
* **Symmetric and general bilinear analogues** (Question 10.4 of [R]). For symmetric forms the condition for a
  transvection to fix $S$ also involves $\omega(v,v)$; the dominant event and the constant may differ.
* **Random isomorphism classes.** Corollary 5 is stated for a random presentation; the analogue for a random
  isomorphism class should follow from Theorem 2 but is not written out here.

## References

[R] *Random alternating matrix spaces are rigid exactly from dimension three*, Hexagon 2612.04193.

[B] R. Baer, *Groups with abelian central quotient group*, Trans. Amer. Math. Soc. 44 (1938), 357–386.

[BLQR] M. Bläser, Y. Li, Y. Qiao, A. Rogovskyy, *On average orders of automorphism groups of bilinear maps over
finite fields*, arXiv:2503.07299 (2025).

[BLQW] P. A. Brooksbank, Y. Li, Y. Qiao, J. B. Wilson, *Improved algorithms for alternating matrix space isometry:
from theory to practice*, 28th Annual European Symposium on Algorithms (ESA 2020), LIPIcs 173, 26:1–26:15.

[LQ] Y. Li, Y. Qiao, *Linear algebraic analogues of the graph isomorphism problem and the Erdős–Rényi model*,
58th IEEE Symposium on Foundations of Computer Science (FOCS 2017), 463–474; arXiv:1708.04501.
