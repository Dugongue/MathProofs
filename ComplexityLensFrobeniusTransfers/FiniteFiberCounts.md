# Exact finite-field certificates for equality of witness counts

This applies the trace comparison from the Ramanujan–Petersson proof to a different task. The square of a witness-count difference gives an integral main term.

Let $U$ be a smooth geometrically connected affine curve over $\mathbb F_q$. Its smooth compactification has genus $g$ and $b$ geometric boundary points. Let $X,Y$ be finite étale covers of degrees $m,n$, tame at the boundary.
**Theorem.** Write $C=2g+b-1$ and $J=\max(1,m^2+n^2+mn)$. Choose a positive integer $R$ with $q^{R/2}>C(m+n)^2$. For $u\in U(\mathbb F_{q^r})$, write $w_X(u)=|X_u(\mathbb F_{q^r})|$ and similarly for $Y$. These three conditions are equivalent.

1. The counts agree at every point over every finite extension of $\mathbb F_q$.
2. They agree at every point over the $J$ fields of degrees $R,\ldots,R+J-1$.
3. The geometric fiber permutation characters are equal on their joint arithmetic monodromy group.

For a tested degree $r$ with $q^{r/2}>2C(m+n)^2$, rounding the normalized square sum
$$
q^{-r}\sum_{u\in U(\mathbb F_{q^r})}\bigl(w_X(u)-w_Y(u)\bigr)^2
$$
to the nearest integer recovers the exact mean square of the character difference on that arithmetic Frobenius coset. The degree window can be shortened to the sum of the geometric orbit counts on the three products in the proof. The test applies to finite étale witnesses and therefore certifies both exact local count agreement and agreement of existence answers. The number of points in the tested fields remains part of the cost.

**Proof.** Let $\Omega,\Xi$ be the fibers, $\Gamma$ their joint arithmetic monodromy, $G$ its geometric subgroup, and $\sigma$ a lift of geometric Frobenius in $\Gamma/G$. Put $\chi_Z(\gamma)=|Z^\gamma|$ on finite $\Gamma$-sets. For $Z=\Omega^2,\Xi^2,\Omega\times\Xi$, the associated product cover is tame finite étale of degree $|Z|$. Write $A_Z(r)$ for its aggregate point count. The compactly supported trace formula gives
$$
A_Z(r)=q^r\operatorname{tr}(\sigma^r\mid\mathbb Q_\ell[G\backslash Z])+E_Z(r),
\qquad |E_Z(r)|\le C|Z|q^{r/2}.
$$
Degree zero vanishes because the base is affine and the sheaf is lisse. Degree two gives the geometric coinvariants with a Tate twist. The weight-zero permutation sheaf has degree-one eigenvalues of modulus at most $q^{1/2}$ by Weil II. The tame Euler characteristic formula gives $b_1=b_2+(2g+b-2)|Z|$ and $b_2\le |Z|$. [Trace formula](https://stacks.math.columbia.edu/tag/03UG) · [Deligne, Weil II, §3.3](https://www.numdam.org/item/PMIHES_1980__52__137_0/) · [Curve conductor formula](https://arxiv.org/abs/math/0402010)
Averaging the permutation action over $G$ shows that the trace on geometric orbits is the mean of $\chi_Z$ over $\sigma^rG$. Products of sets multiply their fixed-point counts, so the signed sum of the three main terms divided by $q^r$ is
$$
a_r=\frac{1}{|G|}\sum_{\gamma\in\sigma^rG}
                   (\chi_\Omega(\gamma)-\chi_\Xi(\gamma))^2 .
$$
This is a nonnegative integer because each constituent trace acts on the permutation basis of geometric orbits. The corresponding signed sum of the actual counts is exactly the observed square sum. Its error from $q^ra_r$ is at most $C(m+n)^2q^{r/2}$. If $a_r=0$, each Frobenius in the coset has equal counts and the observed sum is exactly zero. If $a_r>0$, then $a_r\ge1$ and the bound for $R$ implies that the observed sum is positive. The stronger threshold gives the rounding assertion.

By Cayley–Hamilton, the sequence $a_r$ satisfies the characteristic-polynomial recurrence for the direct sum of the three Frobenius permutation matrices. The recurrence has order at most $m^2+n^2+mn$ and nonzero constant coefficient. Thus a block of that many zeros forces the whole sequence to vanish, both forwards and backwards. If the direct sum is zero both covers are empty. The powers of $\sigma$ cover the cyclic quotient $\Gamma/G$, so vanishing of the sequence implies character equality on $\Gamma$. Conversely, character equality forces agreement of all local counts, including over smaller extensions.

The test uses a window of polynomial length starting at degree of order $1+\log_q(1+C(m+n)^2)$. The earlier full histogram construction also computes these answers. The square-sum method reduces the data needed and dispenses with the factorial denominator for distinguishing positive from zero. [Axiom technical report, pp. 5–7](https://github.com/AxiomMath/RamanujanPetersson/blob/dd91d581966c5c49e9b1221afe2530e326718dba/TechnicalReport.pdf)
The same test works with wild monodromy if bounds on the wild conductors are supplied. For a product cover $T_Z$, use the total Swan conductor $S_Z$ of its permutation sheaf at the geometric boundary. The Euler characteristic formula changes the error constant from $C|Z|$ to $C|Z|+S_Z$. Thus replace $C(m+n)^2$ in the two thresholds by
$$
C(m+n)^2+S_{\Omega^2}+S_{\Xi^2}+2S_{\Omega\times\Xi}.
$$
The recurrence dimension and the equivalences are unchanged. This is the Frobenius counterpart of the Lens finite tests for witnesses assembled along finite interfaces. In that setting the finite horizon comes from the span of attainable count vectors. Here it comes from the cyclic arithmetic action on geometric orbit spaces. [Earlier finite-interface criterion](https://github.com/Dugongue/MathProofs/blob/main/ComplexityLensExactTransfer/Fibers.md)

The theorem and its conductor variant are written proofs.
