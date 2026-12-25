# Four-dimensional spaces of alternating forms in five variables are not rigid

Status: written proof, audited once; not peer-reviewed.

## Summary

A subspace $S$ of the space $\Lambda(n,q)$ of alternating $n\times n$ matrices over $\mathbb F_q$ is *rigid* if the only invertible $P$ with $P^{\mathsf T}SP=S$ are the scalars. The preprint *Random alternating matrix spaces are rigid exactly from dimension three* (Hexagon 2612.04193) shows that random subspaces of dimension $3\le m\le N-3$ are rigid with high probability when $n$ is large, and asks (Question 10.3) for the exact set of small $(n,m,q)$ admitting rigid spaces.

For five variables the dimension count is balanced exactly at $m=4$: the Grassmannian of $4$-dimensional subspaces and $\mathrm{PGL}_5$ both have dimension $24$, so counting alone does not decide. We prove that for every $q\ge3$ no $4$-dimensional (and, dually, no $6$-dimensional) subspace of $\Lambda(5,q)$ is rigid. A subspace with positive-dimensional stabiliser over $\overline{\mathbb F}_q$ has a non-scalar rational automorphism, because connected groups over $\mathbb F_q$ with $q\ge3$ have non-trivial rational points. A subspace with finite stabiliser lies in the dense orbit, where the stabiliser is $S_5$ by Guralnick–Lawther, and Frobenius acts on $S_5$ by an inner automorphism, which always fixes a non-identity element. Together with an elementary count, this shows that for $q\ge3$ and $n\le5$ a rigid space can only occur for $(n,m)=(5,5)$.

## Results

| Result | Statement | Where |
|---|---|---|
| Theorem 1 (new) | For $q\ge3$, no $4$- or $6$-dimensional subspace of $\Lambda(5,q)$ is rigid | [Proof](Proof.md), §4 |
| Proposition 2 (elementary) | If $\lvert\mathrm{PGL}_n(q)\rvert$ exceeds the number of $m$-dimensional subspaces, none is rigid; this covers $n\le4$, $n=5$ with $m\ne4,5,6$, and $m\in\{1,2,N-2,N-1\}$, for every $q$ (the inequality is cited) | [Proof](Proof.md), §3 |
| Corollary 3 (new) | For $q\ge3$ and $n\le5$, rigid spaces can exist only for $(n,m)=(5,5)$ | [Proof](Proof.md), §1 |
| Lemma 2.2, Corollary 2.3 (cited) | A nontrivial connected group over $\mathbb F_q$ has a non-identity $\mathbb F_q$-point when $q\ge3$; hence a positive-dimensional stabiliser in $\mathrm{PGL}_n$ prevents rigidity | [Proof](Proof.md), §2 |

## What is new and what is known

- The generic stabiliser $S_5$ and the dense orbit for $\mathrm{SL}_5$ on $\mathrm{Gr}_4(\Lambda^2K^5)$, in every characteristic, are due to Guralnick and Lawther [GL, Proposition 6.14, Table 1.5]; in characteristic zero this is the classical prehomogeneous space underlying the parametrisation of quintic rings. Theorem 1 is a finite-field consequence that is not stated in [GL] or in the source preprint.
- Proposition 2 is an elementary count; for $m\in\{1,2,N-2,N-1\}$ non-rigidity is also proved in the source preprint. The counting inequality and the rational-point statement (Lemma 2.2, Corollary 2.3) are proved in full in the package *Nets of alternating forms in six variables are never rigid* (Theorems 3.1 and 2.3, Lemma 2.1) and are cited from there.

## Related results

- *Nets of alternating forms in six variables are never rigid*: for $q\ge3$ no $3$- or $12$-dimensional subspace of $\Lambda(6,q)$ is rigid, by an isotropic-decomposition argument; it also contains the counting criterion and the rational-point lemma used here.
- *Random alternating matrix spaces in at least fourteen variables are rigid with probability tending to one as the field grows*: for $n\ge14$ and $3\le m\le N-3$, almost all subspaces are rigid as $q\to\infty$.
- *Transvections and the exact probability that a random alternating matrix space is non-rigid*: for fixed $m\ge3$ and large $n$, the exact asymptotic probability of non-rigidity, governed by transvections.

## Open questions

- The case $q=2$ of Theorem 1: subspaces whose stabiliser has a split torus as identity component are not handled.
- The case $(n,m)=(5,5)$: for which $q$ do rigid $5$-dimensional subspaces of $\Lambda(5,q)$ exist? The generic stabiliser there is finite of order $50$ (for $p\ne5$) by [GL, Proposition 6.4], but its structure as an abstract group and the strata of smaller dimension would have to be analysed.

## References

- [R] *Random alternating matrix spaces are rigid exactly from dimension three*, Hexagon 2612.04193.
- [GL] R. M. Guralnick and R. Lawther, Generic stabilizers in actions of simple algebraic groups, *Mem. Amer. Math. Soc.* 300 (2024), no. 1502; arXiv:1904.13375.

Proof file: [Proof](Proof.md).
