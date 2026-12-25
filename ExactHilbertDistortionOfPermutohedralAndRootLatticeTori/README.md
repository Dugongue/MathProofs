# Exact Hilbert distortion of the permutohedral tori and of root lattice tori

Status: written proof, audited once; not peer-reviewed.

## Summary

A flat torus $\mathbb R^n/L$ cannot be mapped isometrically into a Hilbert space; its Hilbert distortion $c_2$ measures the least possible ratio between the largest stretching and the largest shrinking of distances. We compute $c_2$ exactly for the tori of the dual root lattices $A_n^*$ in every dimension:
$$c_2(\mathbb R^n/A_n^*)=\frac{\pi\sqrt{n(n+2)}}{\sqrt3\,(n+1)},$$
which gives $\pi/2$ for the circle, $\pi\sqrt{8/27}$ for the hexagonal torus, $\frac{\sqrt5}4\pi$ for the body-centred cubic torus, and increases to $\pi/\sqrt3$. The optimal map is the root embedding $x\mapsto(e^{2\pi i(x_a-x_b)})_{a<b}$. This confirms a conjecture of Heimendahl, Lücke, Vallentin and Zimmermann that uniform weights on the roots of $A_n$ are optimal.

The key new ingredient is an elementary inequality about $N$ points on a circle of length $1$: their intrinsic (Fréchet) variance is at most $\frac{N^2-1}{12N^2}(1-r^2)$, where $r$ is the mean resultant length, with equality exactly for the regular $N$-gon. The proof cuts the circle at a random point with density $2\sin^2(\pi(\tau-\theta))$, $\theta$ the mean direction, and computes the expected variance of the unrolled points by summation by parts.

For the root lattices themselves the picture is different. The tori $\mathbb R^n/A_n$ have unbounded distortion, at least $\sqrt{2\ln((n+1)/2)-1}$, by a Fourier argument whose optimal test measure is a Fejér kernel on the discriminant group. The face-centred cubic torus has $c_2=\pi/\sqrt3$. The tori $\mathbb R^n/D_n$ have distortion between $\pi\sqrt{(n-1)/(2n)}$ and $\pi\sqrt{(n-1)/n}$; the lower bound is exact for $n=3,4$ and fails for $n\ge256$, and exactness is equivalent to finitely many one-variable inequalities. We also give lower bounds for $D_n^*$ and $E_6$.

## Results

| Result | Statement | Where proved |
|---|---|---|
| Lemma 2.1, Propositions 2.2, 3.1, 4.1 (standard method) | Fourier identity, test-point lower bound, upper bound from weights, rigidity of optimal spectral data | [Fourier method](FourierMethod.md) |
| Theorem 1.1 (new for $N\ge4$; for $N=3$ it yields the hexagonal value of [MV]) | For $N$ points on $\mathbb R/\mathbb Z$: $V_F\le\frac{N^2-1}{12N^2}(1-r^2)$, equivalently $\min_{m\in\mathbb Z^N}\sum_{i<j}(c_i-c_j-m_i+m_j)^2\le\frac{N^2-1}{3N^2}\sum_{i<j}\sin^2\pi(c_i-c_j)$; equality only for the regular $N$-gon or coincident points | [Circle inequality](CircleInequality.md), Sections 2 to 6 |
| Theorem 1.2 (new) | For $N\ge4$ the cut at a random point with density $2\sin^2(\pi(\tau-\theta))$ already satisfies the inequality on average | [Circle inequality](CircleInequality.md), Sections 3 to 6 |
| Corollary 1.3 (new as far as we know) | For every probability measure $\mu$ on the circle: $V_F(\mu)\le(1-|\hat\mu(1)|^2)/12$ | [Circle inequality](CircleInequality.md), Section 7 |
| Theorem 2.1 (new for $n\ge3$ as a closed form; $n\le2$ known) | $c_2(\mathbb R^n/A_n^*)=\pi\sqrt{n(n+2)}/(\sqrt3(n+1))$, attained by uniform weights on the roots of $A_n$ | [Permutohedral tori](PermutohedralTori.md) |
| Theorem 2.3 (new) | $c_2(\mathbb R^n/A_n)^2\ge\pi^2\theta_{n+1}\ge2\ln((n+1)/2)-1$; in particular $c_2(\mathbb R^n/A_n)\to\infty$ | [Root lattice tori](RootLatticeTori.md), Section 2 |
| Theorem 2.4 (new) | $c_2(\mathbb R^n/A_n)=\pi\sqrt{\theta_{n+1}}$ if and only if the explicit inequality $(\star\star)_{n+1}$ holds | [Root lattice tori](RootLatticeTori.md), Section 2 |
| Theorem 3.5 (new) | $\frac{\pi^2(n-1)}{2n}\le c_2(\mathbb R^n/D_n)^2\le\frac{\pi^2(n-1)}n$ ($n\ge4$); equality on the left if and only if finitely many corner inequalities hold; equality for $n=3,4$; strict inequality for $n\ge256$ | [Root lattice tori](RootLatticeTori.md), Section 3 |
| Corollary 4.1 (new) | $c_2$ of the face-centred cubic torus is $\pi/\sqrt3$; $c_2(\mathbb R^4/D_4)=c_2(\mathbb R^4/D_4^*)=\pi\sqrt{3/8}$; $(\star\star)_N$ for $N\le4$ | [Root lattice tori](RootLatticeTori.md), Section 4 |
| Proposition 5.1 | Lower bounds for $c_2(\mathbb R^n/D_n^*)$, with equality for $n\le4$ | [Root lattice tori](RootLatticeTori.md), Section 5 |
| Proposition 6.1 | $c_2(\mathbb R^6/E_6)\ge\frac{4\sqrt2}9\pi$ | [Root lattice tori](RootLatticeTori.md), Section 6 |
| Corollary 7.1 (new) | A family of root lattices has unbounded $c_2$ if and only if its $A_k$ components have unbounded rank | [Root lattice tori](RootLatticeTori.md), Section 7 |

## What is new and what is known

- The Fourier method (Lemma 2.1 of [Fourier method](FourierMethod.md)) goes back to Khot and Naor [KN]. The semidefinite programming formulation of least distortion embeddings of flat tori, the lower bound $c_2(\mathbb R^n/L)\ge\pi\lambda(L^*)\mu(L)/\sqrt n$ and the optimality of uniform root weights for $D_n^*$ (with the value given as a maximum over the Voronoi cell) are due to Heimendahl, Lücke, Vallentin and Zimmermann [HLVZ, Theorems 5.1 and 7.1]. Our propositions are self-contained and do not use their results.
- Known exact values: rectangular lattices ($\pi/2$), the hexagonal lattice ($\pi\sqrt{8/27}$, Moustrou and Vallentin [MV]) and $E_8$ ([MV]); see the list in [BDMQV]. The case $n=2$ of Theorem 2.1 is therefore known, and $n=1$ is classical. Theorem 2.1 for $n\ge3$ confirms the conjecture of [HLVZ, Remark 7.2]; the case $n=3$ also follows from [HLVZ, Theorem 7.1] through $A_3^*\cong D_3^*$, but there the value is left as a maximum, which Theorem 2.1 evaluates.
- The circle inequality (Theorem 1.1) for $N=2$ is Jordan's inequality. We have not found Theorem 1.1 for $N\ge3$, Theorem 1.2 or Corollary 1.3 in the literature; Corollary 1.3 is elementary in form and might be known in directional statistics.
- We have not found the unboundedness of $c_2(\mathbb R^n/A_n)$, the value for the face-centred cubic torus, or the results on $D_n$ in the literature. For $A_n$ the general bound of [HLVZ, Theorem 5.1] gives at most $\pi/2$.
- The preprint *Sharp Hilbert distortion of flat tori and their finite subgroups* (Hexagon 2612.01888) states that every $n$-dimensional flat torus has distortion of order at most $\sqrt n$, matching the lower bound of Khot and Naor [KN] for suitable lattices. The present results give exact constants for very symmetric lattices; Theorem 2.3 shows that the root lattices $A_n$ already have distortion tending to infinity, at least like $\sqrt{2\ln n}$.

## Related results

- *The hexagonal torus maximises the Hilbert distortion among flat 2-tori* proves that $\pi\sqrt{8/27}$, the case $n=2$ of Theorem 2.1, is the largest distortion of any flat 2-torus, attained only by the hexagonal one. Its main lemma (Lemma 6.2 there) is a weighted form of the case $N=3$ of Theorem 1.1, valid with the same constant $\frac8{27}$ for arbitrary non-negative weights on the three differences; this is relevant to the second part of the last open question below. Both packages prove the hexagonal value by self-contained arguments; the Fourier identity is standard and appears in both.

## Open questions

- Does $(\star\star)_N$ hold for every $N$, so that $c_2(\mathbb R^n/A_n)=\pi\sqrt{\theta_{n+1}}$, of order $\sqrt{2\ln n}$? It is proved here for $N\le4$. Even the true order of growth of $c_2(\mathbb R^n/A_n)$ is open.
- For which $n$ is $c_2(\mathbb R^n/D_n)=\pi\sqrt{(n-1)/(2n)}$? It holds for $n=3,4$ and fails for $n\ge256$; the cases $5\le n\le255$ are open (by Theorem 3.5(c) each is equivalent to finitely many one-variable inequalities). For $n\ge256$ the exact value is open; it lies in $(\pi\sqrt{(n-1)/(2n)},\pi\sqrt{(n-1)/n}]$.
- Is Proposition 5.1 sharp for every $n$, that is, does the point $x^*$ maximise the ratio of [HLVZ, Theorem 7.1]?
- Is $c_2(\mathbb R^6/E_6)=\frac{4\sqrt2}9\pi$? What is $c_2(\mathbb R^7/E_7)$?
- Is the face-centred cubic torus the hardest flat $3$-torus, that is, $c_2(\mathbb R^3/L)\le\pi/\sqrt3$ for every lattice $L\subset\mathbb R^3$?
- Does Theorem 1.2 hold for $N=3$? (Our two regimes do not overlap there.) Is there a sharp weighted version of Theorem 1.1?

## References

- [BDMQV] B. Blum-Smith, H. Derksen, D. G. Mixon, Y. Qaddura, B. Vose, *Estimating the Euclidean distortion of an orbit space*, arXiv:2506.04425 (2025).
- [HLVZ] A. Heimendahl, M. Lücke, F. Vallentin, M. C. Zimmermann, *A semidefinite program for least distortion embeddings of flat tori into Hilbert spaces*, Math. Programming Ser. B, to appear; arXiv:2210.11952.
- [KN] S. Khot, A. Naor, *Nonembeddability theorems via Fourier analysis*, Math. Ann. 334 (2006).
- [MV] P. Moustrou, F. Vallentin, *Least distortion Euclidean embeddings of flat tori*, Proceedings of ISSAC 2023.
- [SPLAG] J. H. Conway, N. J. A. Sloane, *Sphere Packings, Lattices and Groups*, 3rd ed., Springer, 1999.
- *Sharp Hilbert distortion of flat tori and their finite subgroups*, Hexagon preprint 2612.01888.
