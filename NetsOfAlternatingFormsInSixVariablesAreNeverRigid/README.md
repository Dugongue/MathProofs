# Nets of alternating forms in six variables are never rigid

Status: written proof, audited once; not peer-reviewed.

## Summary

Let $\Lambda(n,q)$ be the space of $n\times n$ alternating matrices over $\mathbb F_q$ and $N=\binom n2$. A subspace $S\le\Lambda(n,q)$ is *rigid* if the only $P\in GL_n(q)$ with $P^{\mathsf T}SP=S$ are the scalars. The preprint *Random alternating matrix spaces are rigid exactly from dimension three* (Hexagon 2612.04193) proves that for large $n$ random subspaces of dimension $3\le m\le N-3$ are rigid with high probability, and asks for the exact set of small $(n,m,q)$ where rigid spaces exist. A dimension count suggested that $m=3$ should already work for $n\ge 6$.

We show that this fails at $n=6$: for every prime power $q\ge 3$ no $3$-dimensional (and, dually, no $12$-dimensional) subspace of $\Lambda(6,q)$ is rigid. The reason is geometric: a general net of alternating forms on a $6$-dimensional space is congruent to a net of block forms $\begin{pmatrix}0&X\\-X^{\mathsf T}&0\end{pmatrix}$, so every such net is stabilised by a $2$-dimensional torus, and over any field with at least three elements a positive-dimensional stabiliser modulo scalars always has a non-scalar rational point. We also record the elementary counting criterion that rules out all other small cases below the dimension threshold.

## Results

| Result | Statement | Where |
|---|---|---|
| Lemma 2.1 | A connected affine algebraic group of positive dimension over $\mathbb F_q$, $q\ge 3$, has a non-trivial $\mathbb F_q$-point | [Proof](Proof.md), §2 |
| Theorem 2.3 | If $q\ge3$ and the stabiliser of $S$ in $GL_n$ (over $\overline{\mathbb F}_q$) has dimension $\ge2$, then $S$ is not rigid | [Proof](Proof.md), §2 |
| Theorem 3.1 | If $m(N-m)<n^2-1$ then no $m$-dimensional subspace of $\Lambda(n,q)$ is rigid, for every $q$ | [Proof](Proof.md), §3 |
| Theorem 4.1 | A general $3$-dimensional space of alternating forms on $K^6$ ($K$ algebraically closed, any characteristic) has an isotropic decomposition $K^6=V_1\oplus V_2$ | [Proof](Proof.md), §4 |
| Corollary 4.4 | Every $3$-dimensional space of alternating forms on $K^6$ has stabiliser of dimension $\ge 2$ in $GL_6$ | [Proof](Proof.md), §4 |
| Theorem 5.1 | For every $q\ge3$, no $3$- or $12$-dimensional subspace of $\Lambda(6,q)$ is rigid | [Proof](Proof.md), §5 |

## What is new and what is known

- Theorem 3.1 is an elementary count. For $n\ge 6$ it excludes exactly $m\in\{1,2,N-2,N-1\}$, which the source preprint already treats; for $n\le 5$ it excludes every $m$ except $(n,m)\in\{(5,4),(5,5),(5,6)\}$. Lemma 2.1 collects standard consequences of Lang's theorem.
- Theorem 4.1 is closely related to the determinantal (Hessian) representations of plane cubics that appear in the study of class-two $p$-groups of order $p^9$ (du Sautoy and Vaughan-Lee; Stanojkovski and Voll). We did not find the statement that the $(6,3)$ case is never rigid over any field with $q\ge3$, which answers in the negative the dimension-count expectation of the source preprint for $n=6$, $m=3$. The proof of Theorem 4.1 given here is a short tangent-space argument valid in every characteristic.
- The source preprint explains how, for odd $p$, rigidity of $S$ translates through the Baer correspondence into minimality of the automorphism group of a class-two group of exponent $p$; Theorem 5.1 therefore rules out such minimal groups with $|G:G'|=p^6$ and $|G'|\in\{p^3,p^{12}\}$.

## Related results

- *Four-dimensional spaces of alternating forms in five variables are not rigid* treats the balanced case $(n,m)=(5,4)$ (and dually $(5,6)$) for $q\ge3$, citing Theorems 2.3 and 3.1 of this package; with Theorem 3.1 this leaves $(5,5)$ as the only small case where rigid spaces can exist for $q\ge3$.
- *Random alternating matrix spaces in at least fourteen variables are rigid with probability tending to one as the field grows* proves that for $n\ge14$ and every $3\le m\le N-3$ almost all subspaces are rigid as $q\to\infty$. Theorem 5.1 shows that some lower bound on $n$ is necessary there: at $n=6$, $m=3$ the probability of rigidity is $0$ for every $q\ge3$.
- *Transvections and the exact probability that a random alternating matrix space is non-rigid* determines the asymptotic probability of non-rigidity for fixed $m\ge3$ and large $n$.

## Open questions

- The case $q=2$ of Theorem 5.1. The argument fails there because a split torus has a single $\mathbb F_2$-point.
- The case $(5,5)$ for every $q$, and $(5,4)$, $(5,6)$ for $q=2$; and the existence of rigid spaces for $n\in\{6,7\}$ and $4\le m\le N-4$ (resp. $3\le m\le N-3$), with probability tending to one as $q\to\infty$.

## References

1. *Random alternating matrix spaces are rigid exactly from dimension three*, Hexagon 2612.04193.
2. A. Borel, *Linear Algebraic Groups*, 2nd ed., Graduate Texts in Mathematics 126, Springer, 1991.
3. S. Lang, Algebraic groups over finite fields, *Amer. J. Math.* 78 (1956), 555–563.
4. R. Hartshorne, *Algebraic Geometry*, Graduate Texts in Mathematics 52, Springer, 1977 (Exercise II.3.22).
5. R. W. Carter, *Finite Groups of Lie Type: Conjugacy Classes and Complex Characters*, Wiley, 1985.
6. A. Grothendieck, *Éléments de géométrie algébrique IV*, Publ. Math. IHÉS 28 (1966), Théorème 13.1.3.
7. M. du Sautoy and M. Vaughan-Lee, Non-PORC behaviour of a class of descendant $p$-groups, *J. Algebra* 361 (2012), 287–312; arXiv:1106.5530.
8. M. Stanojkovski and C. Voll, Hessian matrices, automorphisms of $p$-groups, and torsion points of elliptic curves, arXiv:1912.09860.
