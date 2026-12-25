# Random alternating matrix spaces in at least fourteen variables are rigid with probability tending to one as the field grows

Status: written proof, audited once; not peer-reviewed.

## Summary

Let $\Lambda(n,q)$ be the space of $n\times n$ alternating matrices over $\mathbb F_q$ and $N=\binom n2$. A subspace $S\le\Lambda(n,q)$ is *rigid* if the only $P\in GL_n(q)$ with $P^{\mathsf T}SP=S$ are scalars. The preprint *Random alternating matrix spaces are rigid exactly from dimension three* (Hexagon 2612.04193) shows that for $n\ge400$ and $3\le m\le N-3$ a random $m$-dimensional subspace is rigid with probability at least $1-3q^{-n/40}$, for every $q$, and asks for which small $(n,m,q)$ rigidity holds with positive probability or with probability tending to one as $q\to\infty$.

We prove that for every $n\ge14$ and every $3\le m\le N-3$ a random $m$-dimensional subspace is rigid with probability $1-O_{n,m}(1/q)$, uniformly over all prime powers $q$. The proof reduces the statement, through a generic-point argument and a uniform point count, to a dimension inequality for elements of prime order in $PGL_n$ acting on the Grassmannian, and then proves that inequality for $n\ge14$ in every characteristic. A key ingredient is the identity $\dim(\Lambda^2J_a)^u=\lfloor a/2\rfloor$ for a unipotent Jordan block in odd characteristic, for which we give a short proof.

## Results

| Result | Statement | Where |
|---|---|---|
| Theorem 1.1 | For $n\ge14$, $3\le m\le N-3$: at most $C(n,m)\,q^{m(N-m)-1}$ subspaces in $\operatorname{Gr}(m,\Lambda(n,q))$ are non-rigid, for every $q$ | [Proof](Proof.md), §1, §5 |
| Proposition 2.3 | If $\dim C_g+\dim\operatorname{Fix}(g)<m(N-m)$ for all prime-order $g$ in characteristic $p$, the locus of subspaces with non-trivial stabiliser has dimension $<m(N-m)$ | [Proof](Proof.md), §2 |
| Proposition 2.4 | If the inequality holds in every characteristic, the number of non-rigid $\mathbb F_q$-points is $O(q^{m(N-m)-1})$ uniformly in $q$ | [Proof](Proof.md), §2 |
| Lemma 3.3 | Three lower bounds for the codimension of fixed loci in terms of eigenspace or Jordan layer dimensions | [Proof](Proof.md), §3 |
| Lemma 4.1 | $\dim(J_a\otimes J_b)^u=\min(a,b)$; $\dim(\Lambda^2J_a)^u=\lfloor a/2\rfloor$ in odd characteristic | [Proof](Proof.md), §4 |
| Proposition 4.2 | For prime-order $g$ with class dimension $D$, every eigenspace (or the fixed space) of $\Lambda^2 g$ has dimension $\le (n^2-D)/2$ | [Proof](Proof.md), §4 |
| Proposition 2.5 | The dimension inequality holds for $n\ge14$, $3\le m\le N-3$, in every characteristic | [Proof](Proof.md), §5 |

## What is new and what is known

- New: Theorem 1.1 for $14\le n\le399$. For $n\ge400$ the cited preprint gives a stronger statement, valid for every $q$ with an explicit error term. Our constant $C(n,m)$ is not explicit.
- The reduction in Section 2 (generic triviality of stabilisers plus Lang–Weil) is standard in spirit; the version given here handles all characteristics uniformly.
- Lemma 4.1(2) agrees with the count of Jordan blocks of exterior squares of a single unipotent block in odd characteristic studied by R. Gow and T. J. Laffey; we include a self-contained proof of the case needed.
- For $m\in\{1,2,N-2,N-1\}$ no subspace is rigid (cited preprint), so the range of $m$ is the natural one.

## Related results

- *Nets of alternating forms in six variables are never rigid* shows that for $n=6$ and $m\in\{3,12\}$ no subspace is rigid when $q\ge3$, so Theorem 1.1 fails for $(n,m)=(6,3)$ and some lower bound on $n$ is necessary. *Four-dimensional spaces of alternating forms in five variables are not rigid* shows the same for $n=5$, $m\in\{4,6\}$; for $n\le5$ the only remaining case with $3\le m\le N-3$ is $(5,5)$.
- *Transvections and the exact probability that a random alternating matrix space is non-rigid* works in the complementary regime: $m\ge3$ fixed, $n\ge n_0(m)$ (so $m\le(n-5)/4$), every $q$, with the exact asymptotic $q^{-(m-2)(n-1)+O(1)}$ for the probability of non-rigidity. In that range it is much sharper than the bound $O(1/q)$ of Theorem 1.1; Theorem 1.1 covers all $3\le m\le N-3$ and all $n\ge14$.
- Proposition 4.2 bounds eigenspaces of $\Lambda^2g$ by $(n^2-D)/2$ for elements of prime order; for arbitrary invertible $R$ the weaker bound $\delta(X_R)\ge D(R)/2-n$ (Lemma 5.3 of the last-named package, also Lemma 4.1(a) of the cited preprint) holds.

## Open questions

- The cases $7\le n\le13$, and $n=6$ with $4\le m\le11$, which the estimates of Section 5 do not reach (Remark 5.1); the case $n=6$, $m\in\{3,12\}$ is excluded for $q\ge3$ by the six-variable result above.
- Positive probability of rigidity for every $q$ (in particular $q=2,3$) when $14\le n\le 399$; this would need an explicit form of the constant $C(n,m)$.

## References

1. *Random alternating matrix spaces are rigid exactly from dimension three*, Hexagon 2612.04193.
2. A. Borel, *Linear Algebraic Groups*, 2nd ed., Graduate Texts in Mathematics 126, Springer, 1991.
3. A. Grothendieck, *Éléments de géométrie algébrique IV*, première partie, Publ. Math. IHÉS 20 (1964), Théorème 1.8.4.
4. W. Fulton, *Intersection Theory*, 2nd ed., Springer, 1998, Example 8.4.6.
5. S. Lang and A. Weil, Number of points of varieties in finite fields, *Amer. J. Math.* 76 (1954), 819–827.
6. G. Birkhoff, Subgroups of abelian groups, *Proc. London Math. Soc.* (2) 38 (1935), 385–401.
7. L. M. Butler, *Subgroup Lattices and Symmetric Functions*, Mem. Amer. Math. Soc. 112 (1994), no. 539.
8. I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed., Oxford University Press, 1995, Chapter II.
9. R. Gow and T. J. Laffey, *J. Group Theory* 9 (2006), 659–672.
