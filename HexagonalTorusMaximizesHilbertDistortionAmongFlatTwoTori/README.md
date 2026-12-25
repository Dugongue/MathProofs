# The hexagonal torus maximises the Hilbert distortion among flat 2-tori

Status: written proof, audited once; not peer-reviewed.

## Summary

A flat 2-torus $\mathbb R^2/\Lambda$ carries its own flat metric, in which the distance between two points is the length of a shortest straight path between them on the torus. Every such torus can be mapped into a Hilbert space, but never isometrically. The Hilbert distortion $c_2$ is the smallest possible ratio between the largest stretching and the largest shrinking of distances.

We prove that every flat 2-torus satisfies
$$\frac{\pi}{2}\le c_2(\mathbb R^2/\Lambda)\le\pi\sqrt{\frac{8}{27}}\approx1.7101,$$
and that the upper bound is attained exactly by the hexagonal torus. So among all flat 2-tori the hexagonal one is the unique hardest to put into Hilbert space. The upper bound is achieved for every lattice by one explicit map into $\mathbb C^3$, built from an obtuse superbase of the lattice. Its distortion is controlled by a lemma that compares the distance on the torus with a trigonometric sum, proved by choosing one of three nearby lattice points at random with suitable probabilities. The lower bound for the hexagonal torus comes from a Fourier argument tested at a deep hole of the lattice.

## Results

| Result | Statement | Where proved |
|---|---|---|
| Theorem 1 (new) | For every lattice $\Lambda\subset\mathbb R^2$: $\pi/2\le c_2(\mathbb R^2/\Lambda)\le\pi\sqrt{8/27}$, with equality on the right if and only if $\Lambda$ is hexagonal; the Selling embedding $F_\Lambda$ attains the upper bound only for hexagonal $\Lambda$ | [Proof](Proof.md), Sections 4 to 8 |
| Lemma 2.1 (standard) | Fourier identity for maps of a flat torus into Hilbert space | [Proof](Proof.md), Section 2 |
| Proposition 3.1 (elementary, folklore) | $c_2(\mathbb R^n/\Lambda)\ge\pi/2$ for every lattice in every dimension | [Proof](Proof.md), Section 3 |
| Lemma 6.2 (new) | For $q\in[0,\infty)^3$ and $\theta_0+\theta_1+\theta_2=0$: $\min_{n}\sum_kq_k(\theta_k-n_k)^2\le\frac{8}{27}\sum_kq_k\sin^2(\pi\theta_k)$, the minimum over integer $n$ with $\sum n_k=0$ | [Proof](Proof.md), Section 6 |
| Proposition 7.1 (value known, short proof) | $c_2$ of the hexagonal torus is at least $\pi\sqrt{8/27}$ | [Proof](Proof.md), Section 7 |

## What is new and what is known

- The value $c_2(\mathbb R^2/A_2)=\pi\sqrt{8/27}$ for the hexagonal torus is due to Moustrou and Vallentin [MV]; see also [BDMQV]. Our proof of it (Lemma 6.2 together with the one-point Fourier bound of Proposition 7.1) is short and self-contained.
- Heimendahl, Lücke, Vallentin and Zimmermann [HLVZ, Theorem 8.3] determine least distortion embeddings of all flat 2-tori: $c_2^2$ is the value of an explicit maximisation problem over the Voronoi cell. They write that, apart from the standard torus, they do not know how to evaluate it explicitly, and in their Section 9 they ask which $n$-dimensional lattices maximise the distortion. Theorem 1 answers this question for $n=2$, and gives the uniform explicit upper bound $\pi\sqrt{8/27}$. The embedding $F_\Lambda$ is of the same type as the embeddings of [HLVZ, Section 8], which use an obtuse superbase.
- The lower bound $\pi/2$ is elementary: a flat torus contains an isometric copy of a circle of length equal to its shortest lattice vector, and the circle has distortion $\pi/2$. We give a direct Fourier proof.
- The general lower bound $c_2(\mathbb R^n/L)\ge\pi\lambda(L^*)\mu(L)/\sqrt n$ of [HLVZ, Theorem 5.1] improves an earlier bound of Haviv and Regev [HR]. For $L=A_2$ (with $\lambda(A_2^*)^2=4/3$ and $\mu(A_2)^2=1/3$) it gives $c_2^2\ge2\pi^2/9$, which Proposition 7.1 improves to the sharp $8\pi^2/27$.
- The upper growth of $\sup_L c_2(\mathbb R^n/L)$ in high dimension is of a different nature: Khot and Naor [KN] found $n$-dimensional flat tori with $c_2$ of order $\sqrt n$, and the preprint *Sharp Hilbert distortion of flat tori and their finite subgroups* (Hexagon 2612.01888) states a matching upper bound of order $\sqrt n$ for all $n$-dimensional flat tori. Theorem 1 is the exact answer in dimension two.

## Related results

- *Exact Hilbert distortion of the permutohedral tori and of root lattice tori* computes $c_2(\mathbb R^n/A_n^*)=\pi\sqrt{n(n+2)}/(\sqrt3(n+1))$ in every dimension, which for $n=2$ is the hexagonal value of Theorem 1, and finds $c_2=\pi/\sqrt3$ for the face-centred cubic torus. Its circle inequality for three points (Theorem 1.1 there with $N=3$) is the unweighted case $q=(1,1,1)$ of Lemma 6.2.

## Open questions

- Is $c_2(\mathbb R^2/\Lambda)=\pi/2$ only for rectangular $\Lambda$? The proof of Proposition 3.1 does not show this.
- Which lattices maximise $c_2$ in dimension $3$? The face-centred cubic lattice, with $c_2=\pi/\sqrt3$ (see the related package above), is a natural candidate.
- Is $c_2(\mathbb R^2/\Lambda)$ monotone along natural one-parameter families of lattices that interpolate between the square and the hexagonal lattice?

## References

- [BDMQV] B. Blum-Smith, H. Derksen, D. G. Mixon, Y. Qaddura, B. Vose, *Estimating the Euclidean distortion of an orbit space*, arXiv:2506.04425 (2025).
- [HLVZ] A. Heimendahl, M. Lücke, F. Vallentin, M. C. Zimmermann, *A semidefinite program for least distortion embeddings of flat tori into Hilbert spaces*, Math. Programming Ser. B, to appear; arXiv:2210.11952.
- [HR] I. Haviv, O. Regev, *The Euclidean distortion of flat tori*, J. Topol. Anal. 5 (2013).
- [KN] S. Khot, A. Naor, *Nonembeddability theorems via Fourier analysis*, Math. Ann. 334 (2006).
- [MV] P. Moustrou, F. Vallentin, *Least distortion Euclidean embeddings of flat tori*, Proceedings of ISSAC 2023.
- *Sharp Hilbert distortion of flat tori and their finite subgroups*, Hexagon preprint 2612.01888.
