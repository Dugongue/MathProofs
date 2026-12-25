# Analytic rank is at most geometric rank for tensors of geometric rank at most four with a rational top component

Status: written proof, audited once; not peer-reviewed.

## Summary

For a $3$-tensor $T$ over $\mathbb F_q$, viewed as a bilinear map $B:\mathbb F_q^a\times\mathbb F_q^b\to\mathbb F_q^c$, let $Z_T=\{B(x,y)=0\}$. The geometric rank is $\operatorname{GR}(T)=a+b-\dim Z_T$ and the analytic rank is $\operatorname{AR}_{\mathbb F_q}(T)=a+b-\log_q\#Z_T(\mathbb F_q)$. The preprint *Analytic rank oscillation of order-three tensors* (Hexagon 2612.04006) asks whether $\operatorname{AR}_{\mathbb F_q}(T)\le\operatorname{GR}(T)$ (equivalently, up to $o(1)$) for every tensor whose zero set has a top-dimensional component defined over $\mathbb F_q$ and geometrically irreducible.

We prove a stronger statement in low codimension: if $Z_T$ contains any geometrically irreducible $\mathbb F_q$-rational closed subvariety of codimension $h\le4$, then $\#Z_T(\mathbb F_q)\ge q^{a+b-h}$. In particular the question has a positive answer whenever $\operatorname{GR}(T)\le4$, over every finite field including $\mathbb F_2$. The proof combines a saturation construction (kernel bundles over projections), a Smith normal form bound on the degree of hypersurface projections, point counts of quadric cones, and the fact that Frobenius interchanges the two rulings of an elliptic quadric. We also show that quadric hypersurface projections cause no counterexample in codimension $\le7$, that the candidate counterexample suggested in the cited preprint cannot work, and we describe the two configurations to which any counterexample of geometric rank five must belong.

## Results

| Result | Statement | Where |
|---|---|---|
| Theorem 5.1 | A rational subvariety of $Z_T$ of codimension $h\le4$ forces $\#Z_T(\mathbb F_q)\ge q^{a+b-h}$ | [Proof](Proof.md), §5 |
| Corollary 5.2 | $\operatorname{GR}(T)\le4$ and a rational top component imply $\operatorname{AR}_{\mathbb F_q}(T)\le\operatorname{GR}(T)$ | [Proof](Proof.md), §5 |
| Corollary 5.3 | The bound holds if a projection of the rational subvariety spans a rational subspace of codimension $\ge h-4$ | [Proof](Proof.md), §5 |
| Proposition 4.1 | A hypersurface projection $\{H=0\}$ satisfies $(R-h+1)\deg H\le R$, so $\deg H\le(h+1)/2$ | [Proof](Proof.md), §4 |
| Corollary 4.2 | A kernel bundle over a hypersurface without non-zero rational points never violates the bound | [Proof](Proof.md), §4 |
| Lemma 4.3 | Counting criterion for hypersurface projections; elliptic cones of large rank are harmless | [Proof](Proof.md), §4 |
| Proposition 6.1 | Quadric hypersurface projections never violate the bound when $h\le7$ | [Proof](Proof.md), §6 |
| Corollary 7.1, Proposition 7.2 | A counterexample with $\operatorname{GR}=5$ is either a cubic case (format $6\times b\times6$ after reduction; over $\mathbb F_2$ it needs $b\ge9$ and all non-zero $x$-slices of full rank) or a codimension-two case | [Proof](Proof.md), §7 |

## What is new and what is known

- For $\operatorname{GR}\le2$ (all tensors) and $\operatorname{GR}\le3$ (tensors with a rational top component) the inequality $\operatorname{AR}\le\operatorname{GR}$ is proved in the preprints *Analytic, Geometric, and Slice Rank of 3-Tensors* (Hexagon 2612.04554) and *Higher-Order Slice-Rank Stability and Geometric Rank $\le 3$* (Hexagon 2612.04849); the latter lists the case $\operatorname{GR}=4$ as open. Our proof does not use these preprints and covers $\operatorname{GR}\le4$ at once.
- New: Theorem 5.1 for arbitrary rational subvarieties of codimension $\le4$, Corollary 5.2 for $\operatorname{GR}=4$, Proposition 6.1, Corollary 7.1 and Proposition 7.2.
- The product case (a top component that is a product of linear spaces) and the projection bound are known from the cited preprints; Lemmas 2.3 to 2.5 reprove what we need.

## Open questions

- (Q) for $\operatorname{GR}\ge5$. For $\operatorname{GR}=5$ the open configurations are exactly (i) and (ii) of Corollary 7.1.
- Hypersurface projections of degree $3\le\deg H\le(h+1)/2$, and quadric projections with $h\ge8$.

## References

1. *Analytic rank oscillation of order-three tensors*, Hexagon 2612.04006.
2. *Analytic, Geometric, and Slice Rank of 3-Tensors*, Hexagon 2612.04554.
3. *Higher-Order Slice-Rank Stability and Geometric Rank $\le 3$*, Hexagon 2612.04849.
4. S. Kopparty, G. Moshkovitz and J. Zuiddam, Geometric rank of tensors and subrank of matrix multiplication, *Discrete Analysis* 2023, arXiv:2002.09472.
5. R. Lidl and H. Niederreiter, *Finite Fields*, Encyclopedia of Mathematics and its Applications 20, Cambridge University Press, 1997, Chapter 6.
6. C. Chevalley, *The Algebraic Theory of Spinors*, Columbia University Press, 1954.
7. R. Elman, N. Karpenko and A. Merkurjev, *The Algebraic and Geometric Theory of Quadratic Forms*, AMS Colloquium Publications 56, 2008.
8. E. Warning, Bemerkung zur vorstehenden Arbeit von Herrn Chevalley, *Abh. Math. Sem. Univ. Hamburg* 11 (1935), 76–83.
