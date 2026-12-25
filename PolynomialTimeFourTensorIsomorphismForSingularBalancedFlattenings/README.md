# Polynomial-time isomorphism of four-tensors with singular balanced flattening

Status: written proof, audited once; not peer-reviewed.

## Summary

The group $\mathrm{GL}_n(\mathbb F_q)^4$ acts on four-tensors $T\in(\mathbb F_q^n)^{\otimes4}$. Two tensors are isomorphic if one is carried to the other by this action. Flatten $T$ into an $n^2\times n^2$ matrix $F_T$, with rows indexed by modes $\{1,2\}$ and columns by modes $\{3,4\}$. When $F_T$ is singular, it has a pair of kernel vectors $(\ell,r)$.

We push $T$ down to the quotients by the radicals of $\ell$ and $r$ and obtain a matrix $Z$. Its law, conditional on the kernel pair, is **exactly uniform** on $\mathfrak{sl}_\rho\otimes\mathfrak{sl}_\sigma$. Two partial traces, $E^{(2)}=\operatorname{Tr}(Z^2)$ and $E^{(3)}=\operatorname{Tr}(Z^3)$, are equivariant "anchors".

The main technical result is that the joint law of the two anchors is within total variation $q^{-\rho^2/9}$ of uniform. Its proof needs a fine analysis of the linear operator $C\mapsto QCX+CQX+CXQ$; that analysis includes the fact that this operator has no uniformly large rank. As a consequence the anchors pin down the action on the quotients. From there, a short linear reconstruction gives a deterministic polynomial-time algorithm. It decides isomorphism, and returns all transporters, for a $G$-invariant recognisable class of tensors. This class contains all but an $O(n^{-2})$ fraction of the tensors with singular flattening.

## Results

| Result | Statement | Where |
|---|---|---|
| Exact conditional law | Conditional on a kernel pair of profile $(\rho,\sigma)$, $Z$ is uniform on $\mathfrak z(\rho,\sigma)=\mathfrak{sl}_\rho\otimes\mathfrak{sl}_\sigma$ | [The singular-cut projection](SingularCutProjection.md), Theorem P2.3 |
| Pencil law | $\dim\ker(C\mapsto QCX+CQX+CXQ)=\sum_{i,j}\deg\gcd(d_i,f_j)$, where the $d_i$ are the invariant factors of the pencil $tX+QX+XQ$ and the $f_j$ those of $Q$ | [The cubic-anchor kernel](CubicAnchorKernel.md), Theorem K2.2 |
| Floor and ceiling | If $Q=\lambda I+Q_0$ with $3\lambda=0$ and $\operatorname{rank}Q_0=r$, the kernel dimension lies between $(\rho-r)(\rho-\operatorname{rank}N_0)$ and that quantity plus $r\rho$; for $3\lambda\ne0$ it is at most $\rho\operatorname{cork}X+3r\rho$ | Theorems K4.4, K4.5 |
| No uniform exponent | For labels of rank one (after the shift), $\mathbb E_X q^{\dim\ker}=q^{\rho^2-3\rho+O(1)}$, with explicit constants | Theorem K5.3, Corollary K5.6 |
| Rank-$r$ labels | $\mathbb E_Xq^{\dim\ker}\le2\varphi^{-2}(r+1)^2q^{\rho^2-2r\rho+5r^2+1}$ | Theorem K5.4 |
| Product bias bound | $\lvert\hat\mu(P,Q)\rvert\le(q^{2-\rho^2}\mathcal K_\rho(Q))^{\lfloor(\sigma-1)/2\rfloor}$ | [Joint mixing](JointAnchorMixing.md), Theorem M2.3 |
| Joint mixing | For $\rho\ge\rho_0$ and $\sigma\ge3\rho/4$, $(E^{(2)},E^{(3)})$ is $q^{-\rho^2/9}$-close to uniform on an explicit subgroup of index at most $q$ | Theorem M4.1 |
| Rigidity | The anchor pair has trivial common centraliser, spanning images and trivial common kernel, except with probability $q^{-\rho^2/9}+\gamma(q)q^{2-\rho}+2q^{1-\rho}$ | Corollary M5.4 |
| Algorithm | Deterministic and polynomial in $n$ and $q$ on the class $\mathcal R$; decides isomorphism and lists all transporters | [The isomorphism algorithm](IsomorphismAlgorithm.md), Theorems A2.2, A2.3 |
| Density | $\Pr[T\in\mathcal R]\ge1-c_{n^2}(q)-Cn^{-2}$, which tends to at least $1-\varphi(q)$ ($\approx0.711$ for $q=2$; at least $1/q$ in general) | Theorem A3.1 |
| Invertible cut | The anchors of the reciprocal contraction reduce to the same functions on $\mathfrak{sl}_n\otimes\mathfrak{sl}_n$; for $n=2$ they are all scalar, for every $q$ | [Anchors of the invertible cut](InvertibleCutAnchors.md), Theorems I1.3, I2.3 |

## New and known

- **New, to our knowledge:**
  - the exact conditional law;
  - the pencil law and its consequences (floor and ceiling, the rank-one theorem, the rank-$r$ bound);
  - the joint mixing theorem;
  - the algorithm together with its density bound;
  - the $n=2$ degeneracy of the invertible cut.
- **Not new, and stated precisely to keep the package self-contained:**
  - the bound $\dim C(P)\le\rho^2-2\rho+2$ for non-scalar $P$;
  - the rank counts over $\mathbb F_q$;
  - the inversion bound for total variation.
- **Cited:** the generating function for commuting pairs, due to Feit and Fine. It is used only through the bound $\#\{(A,B):AB=BA\}\le\gamma(q)q^{\rho^2+\rho}$.
- **Related work:**
  - *Source of the mechanism.* The idea of recovering mode maps from the common centraliser of partial traces of powers of a contraction is that of *Invariants versus Canonical Forms* (Hexagon 2612.00981), §10.4, Theorem II.4. There it is a worst-case sufficient condition for even-order tensors with invertible balanced flattening; the contraction of [Anchors of the invertible cut](InvertibleCutAnchors.md) is the order-four case of that construction.
  - *What is new here.* The singular-cut projection replaces the invertibility requirement by a kernel pair of the flattening, and it is this replacement that makes an exact law, and hence a density theorem, available.
  - *Earlier average-case results.* Li and Qiao gave average-case algorithms for alternating matrix spaces. Li, Li, Qiao, Tao and Wang studied the average-case landscape for tensor-isomorphism-complete problems over finite fields, including four-tensors through kernels of the balanced flattening that contain an invertible matrix; the projection used here needs no invertible kernel element.

## Open questions

1. **Invertible flattenings.** Is the pair $(\operatorname{Tr}_{V_3}C^2,\operatorname{Tr}_{V_3}C^3)$ rigid with probability $1-o(1)$ for uniform invertible $F$ and $n\ge3$? A positive answer would extend the density to $1-o(1)$. Theorem I1.3 shows this is the same algebraic question as in the singular case, but with a different and unknown law.
2. **True order of the kernel.** Find the order of $\mathbb E_Xq^{\dim\ker(QCX+CQX+CXQ)}$ for $Q=\lambda I+Q_0$ with $3\lambda=0$ and $2\le\operatorname{rank}Q_0\le\rho/2$. The proved bounds are $q^{\rho^2-3r\rho+2r^2}$ (below) and $q^{\rho^2-2r\rho+O(r^2)}$ (above).
3. **Explicit constants.** Find an explicit $\rho_0$ in Theorem M4.1, and the best exponent in place of $\rho^2/9$.

## References

- W. Feit and N. J. Fine, *Pairs of commuting matrices over a finite field*, Duke Math. J. 27 (1960), 91–94.
- *Invariants versus Canonical Forms*, Hexagon 2612.00981.
- Y. Li and Y. Qiao, *Linear algebraic analogues of the graph isomorphism problem and the Erdős–Rényi model*, Proc. 58th IEEE FOCS (2017); arXiv:1708.04501.
- T. Li, Y. Li, Y. Qiao, D. Tao and Y. Wang, *On the average-case complexity landscape for Tensor-Isomorphism-complete problems over finite fields*, arXiv:2604.00591.
