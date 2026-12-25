# The near-two limit for the Lovász theta number of generalized Mycielskians

Status: written proof, audited once; not peer-reviewed.

## Summary

For a graph $G$ with an edge, Traverso Gianini [TG] showed that the complementary Lovász number of the generalized Mycielskian $M_r(G)$ depends only on that of $G$: $\bar\vartheta(M_r(G))=F_r(\bar\vartheta(G))$, where $F_r$ is defined by a small two-block semidefinite program. At $t=2$ one has $F_r(2)=1+\sec\frac{\pi}{2r+1}$, so $F_r(2)-2\sim\frac{\pi^2}{8}r^{-2}$. [TG, §5.1] asks whether, for fixed $\lambda>0$, the limit of $r^2\bigl(F_r(t)-t\bigr)$ along $t=2+\lambda/r^2$ exists and how it depends on $\lambda$.

We prove that the limit exists for every $\lambda\ge0$ and equals $\Phi(\lambda)$, the unique positive solution of

$$\int_0^{\pi/2}\frac{du}{\sqrt{2(\lambda\sin^2u+\Phi)}}=1 .$$

In terms of complete elliptic integrals, $\lambda=\frac12k^2K(k)^2$ and $\Phi=\frac12(1-k^2)K(k)^2$ for a modulus $k\in[0,1)$. We also find the next term: the problem behaves as if the height were $r+\frac12$, and

$$r^2\bigl(F_r(t)-t\bigr)=\Phi(\lambda)\Bigl(1-\frac{K(k)}{E(k)\,r}\Bigr)+O_\lambda(r^{-2}),\qquad t=2+\lambda/r^2 .$$

The proof turns the program into a chain of $r$ angle constraints, rewrites each constraint in a symmetric midpoint form, and measures progress along the chain by the time function $\int d\theta/\sqrt{2(\eta\sin^2\theta+\delta)}$. Each step advances this time by $1+O(r^{-2})$, uniformly near $t=2$, and the first angle contributes $\frac12+O(r^{-2})$.

## Results

| Result | Statement | Where |
|---|---|---|
| Lemma 2.1 | Scalar criterion: (P) is feasible iff a chain of angles $\theta_0,\dots,\theta_r=\pi/2$ satisfies $2\sin\frac{\lvert\Delta\rvert}2\sqrt{1-\eta/2}\le\sqrt{2(\eta\sin^2m+\delta)}$ at each link | [Proof](Proof.md), §2 |
| Proposition 2.5 | Two-sided bracket for feasibility in terms of the time function | [Proof](Proof.md), §2 |
| Theorem 3.1 (new) | $\lim_{r\to\infty}r^2(F_r(2+\lambda/r^2)-2-\lambda/r^2)=\Phi(\lambda)$ for every $\lambda\ge0$ | [Proof](Proof.md), §3 |
| Theorem 3.2 (new) | $r^2(F_r(t_r)-t_r)=(r/(r+\frac12))^2\,\Phi(\lambda(1+\frac1{2r})^2)+O_\lambda(r^{-2})$ | [Proof](Proof.md), §3 |
| Theorem B (new) | Parametric elliptic form of $\Phi$; $\Phi(0)=\pi^2/8$, $\Phi'(0)=-\frac12$, $-1<\Phi'<0$; $\Phi'=-(1-k^2)(K-E)/(k^2E)$; $\lambda\Phi'-\Phi=-\Phi K/E$; $\Phi(\lambda)\sim16\lambda e^{-2\sqrt{2\lambda}}$ | [Proof](Proof.md), §4 |
| Theorem A (new) | The $1/r$ coefficient is $-\Phi(\lambda)K(k)/E(k)<0$: convergence from below at exact rate $1/r$ | [Proof](Proof.md), §§1, 3 |
| Proposition 5.1 (known) | $F_r(2)=1+\sec\frac{\pi}{2r+1}$ | [Proof](Proof.md), §5 |

## What is new and what is known

- Known: the function $F_r$, the identity $\bar\vartheta(M_r(G))=F_r(\bar\vartheta(G))$ and the scalar criterion (an equivalent form of Lemma 2.1) are due to [TG], which also gives asymptotics for fixed $t>2$ and the value $\pi^2/8$ at $\lambda=0$. The question that $\bar\vartheta(M_r(G))$ is determined by $\bar\vartheta(G)$ was posed by Csonka and Simonyi [CS]. Lemma 2.1 is reproved here so that the package is self-contained.
- New: Theorems 3.1, 3.2, A and B, which answer the question of [TG, §5.1]. The closed forms for $\Phi'$ and for the second-order coefficient $-\Phi K/E$ are, as far as we know, not in the literature.
- The large-$\lambda$ rate $\Phi(\lambda)\approx16\lambda e^{-2\sqrt{2\lambda}}$ is compatible with the exponential decay in $r$ that [TG] prove for fixed $t>2$, but our results are not uniform as $\lambda\to\infty$ and we do not deduce one statement from the other.

## Open questions

- Uniformity: the $O_\lambda(r^{-2})$ terms depend on $\lambda$. Is there an expansion valid uniformly for $\lambda$ in $[0,\infty)$, matching the fixed-$t$ regime of [TG]?
- Higher-order terms: is there a full asymptotic expansion in powers of $1/r$ along $t=2+\lambda/r^2$, and is the effective height $r+\frac12$ exact to all orders?

## References

- [TG] J. P. Traverso Gianini, *The Lovász theta number of generalized Mycielski graphs*, Zenodo preprint, 2026, Zenodo record 24749843.
- [CS] B. Csonka and G. Simonyi, Shannon capacity, Lovász theta number and the Mycielski construction, *IEEE Trans. Inform. Theory* 70 (2024); arXiv:2312.09224.
- [L] L. Lovász, On the Shannon capacity of a graph, *IEEE Trans. Inform. Theory* 25 (1979), 1–7.
- [DLMF] NIST Digital Library of Mathematical Functions, Chapter 19 (Elliptic integrals), §19.4 (derivatives) and §19.12 (asymptotics as $k\to1$).

Proof file: [Proof](Proof.md).
