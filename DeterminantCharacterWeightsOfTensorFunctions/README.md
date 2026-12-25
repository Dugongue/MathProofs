# Determinant-character weights of functions and covariants of three-tensors over finite fields

Status: written proof, audited once; not peer-reviewed.

## Summary

The group $GL_n(\mathbb F_q)^3$ acts on $n\times n\times n$ tensors, and the difference between $GL$- and $SL$-isomorphism of tensors is measured by the determinants $d_1,d_2,d_3$ of the three components of a transporter, in particular by $\pi=d_1d_2d_3$ (cf. Open Question 1.9 of arXiv:2306.03135). This package collects elementary but complete statements about how functions of a tensor can depend on these determinants.

* **Weight congruences.** If an arbitrary function $f$ of a tensor over $\mathbb F_q$ transforms by $d_1^{k_1}d_2^{k_2}d_3^{k_3}$, then every monomial of its canonical polynomial form has slice degrees congruent to $k_1,k_2,k_3$ modulo $q-1$. Consequently, a function that sees more than $\pi$ has degree at least $n(q-1)/\gamma$ with $\gamma=\gcd(n,q-1)$, and none exists when $\gamma=1$. A vector-valued version shows that for $\gamma>1$ no function whatsoever produces a single covariant vector of $\mathbb F_q^n$.
* **The slice determinant $D_T(x)=\det\sum_lx_lT_{\cdot\cdot l}$.** When $\gamma=1$ the scalar $d_1d_2$ can be absorbed into a linear substitution of determinant $\pi$, so every substitution-invariant functional of $D_T$ is blind to $\pi$. A general transformation law for summed statistics shows that a statistic of $D_T$ can read $\pi$ only through a nontrivial "determinant weight" $\sigma$.
* **Algebraic covariants** (equivariant over an infinite field) have $x$-degree divisible by $n$, in every characteristic.
* **Hessian covariants.** $R_T=\det\operatorname{Hess}D_T/D_T^{n-2}$ transforms by $\pi^2$ and is not identically zero when $p\nmid n-1$; in characteristic two a Pfaffian ($n$ even) and a sub-Pfaffian ($n$ odd) construction give degree-zero covariants transforming by $\pi$ itself, again not identically zero.

## Results

| # | Result | Statement (one line) | Where |
|---|---|---|---|
| 1 | Lemma 0.1 | for tensors with stabiliser $\{(aI,bI,cI):abc=1\}$ and $\gamma=1$: $SL$-isomorphic iff $GL$-isomorphic with $\pi=1$ | [Proof](Proof.md), §0 |
| 2 | Theorem 1.2 | slice-degree congruences for any semi-invariant function; degree $\ge n(q-1)/\gamma$ for non-diagonal characters; vanishing when $\gamma=1$ | [Proof](Proof.md), §1 |
| 3 | Theorem 2.1, Cor. 2.2, 2.3 | weight congruence for vector-valued covariant functions; no covariant vector in $V_3$, $V_3^*$ when $\gamma>1$; $\gamma\mid j$ for $\wedge^j$, $\gamma\mid d$ for $S^d$ | [Proof](Proof.md), §2 |
| 4 | Lemma 3.1, Thm. 3.2, Cor. 3.3 | $\gamma=1$: $D_{gT}=D_T\circ h$ with $\det h=\pi(g)$; substitution-invariant functionals and fibre structure are blind to $\pi$ | [Proof](Proof.md), §3 |
| 5 | Theorem 3.4 | transformation law $\Phi_w(gT)=\sigma(\pi)\varepsilon(d_1d_2)\Phi_w(T)$ for summed statistics, $\varepsilon^\gamma=1$; vanishing when the scaling character is nontrivial | [Proof](Proof.md), §3 |
| 6 | Proposition 3.6 | reading $d_1d_2$ modulo $n$-th powers at a matched point, and the exact loss over $\mathbb F_{q^m}$ | [Proof](Proof.md), §3 |
| 7 | Proposition 4.1, Cor. 4.2 | algebraic covariants: $n\mid d$ in every characteristic; complete intersections of $n-1$ covariant hypersurfaces have degree $\ge n^{n-1}$ | [Proof](Proof.md), §4 |
| 8 | Theorem 5.1, Prop. 5.2 | $R_{gT}(x)=\pi^2R_T(g_3^{\mathsf T}x)$; $R\not\equiv0$ generically if $p\nmid n-1$ (**new:** nonvanishing via the diagonal tensor) | [Proof](Proof.md), §5 |
| 9 | Propositions 5.3, 5.5 | characteristic two: weight-one degree-zero covariants $\Xi_T$ ($n$ even) and $\Theta_T$ ($n$ odd), generically nonzero (**new:** nonvanishing) | [Proof](Proof.md), §5 |

## What is new and what is known

All statements are elementary consequences of the torus action, homogeneity, and the chain rule; their interest lies in the precise form of the obstructions. The transformation law of the Hessian of a form under linear substitution is classical, as are the Pfaffian identities used in §5 and Bézout's theorem. The vanishing of character sums of the determinant by homogeneity is in the same spirit as Chevalley–Warning type arguments. The weight congruences of §§1–2 for arbitrary (not necessarily algebraic) functions, the absorption lemma and its consequences in §3, and the nonvanishing proofs of §5 are presented here as new to the best of our knowledge, but they are simple and may well be folklore. The characteristic-two weight-one invariant for $n=3$ (the case $n=3$ of Proposition 5.5) is not claimed as new.

## Open questions

1. Is the degree bound $n(q-1)/\gamma$ of Theorem 1.2(3) attained by a nonzero semi-invariant function for a non-diagonal character?
2. For $q$ odd and $\gamma=1$ (so $n$ odd), $R_T$ reads only $\pi^2$, i.e. $\pi$ up to sign. Is there a degree-zero covariant, evaluable in time polynomial in $n$, whose determinant weight is odd?
3. For which $T$ does the value distribution of $R_T$ on $\mathbb P^{n-1}(\mathbb F_q)$ determine $\pi^2$ (i.e. have trivial multiplicative stabiliser)? Is this the case for almost all $T$?
4. Does $H_T\not\equiv0$ hold generically also when $p\mid n-1$, $p$ odd?

## References

* Z. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang, *On the complexity of isomorphism problems for tensors, groups, and polynomials III: actions by classical groups*, arXiv:2306.03135.
* R. Lidl, H. Niederreiter, *Finite Fields*, Cambridge University Press (canonical polynomial forms of functions on $\mathbb F_q^N$; sums of powers over $\mathbb F_q$).
* W. Fulton, *Intersection Theory*, Springer, 1984 (Bézout's theorem).

## Proof file

* [Determinant-character weights of functions and covariants of three-tensors](Proof.md)
