# Categorical symmetric powers and integral linear actions

The derived categories of [Ganz’s specified discriminant-eleven pair](https://hexagonmath.org/pdf/2612.01162v1#page=83) are inequivalent. One might try to distinguish their Bondal–Larsen–Lunts classes by first taking categorical symmetric powers and then using additive invariants. The following obstruction includes all permutation groups and some actions for which the argument with ordinary symmetric powers does not apply.

**Proposition.** Suppose $\operatorname{End}(A)=O$ is a maximal order in a definite quaternion algebra $B/\mathbf Q$, let $A_I$ be a Serre twist by a nonzero right ideal, and let $G\leq\mathrm{GL}_r(\mathbf Z)$ be finite. Work over the complex numbers and let $G$ act on $A^r$ and $A_I^r$ by its integral matrices. In integral equivariant noncommutative Chow motives,
$$
 U^G(A_I^r)\oplus U^G(A^r)\simeq U^G(A^r)^{\oplus 2}.
$$
The same identity holds in ordinary integral noncommutative Chow motives for the perfect categories of the quotient stacks $[A_I^r/G]$ and $[A^r/G]$. For $G=S_r$ this includes the usual categorical symmetric powers. The assertion is about the stable additive motives of the equivariant categories. It leaves the original semiorthogonal-decomposition relation undecided.

By [Tabuada, Theorem 7.3 and Corollary 7.9](https://arxiv.org/pdf/1511.05501#page=20), for the varieties in question equivariant morphisms are $K_0^G(X\times Y)$ with diagonal action and convolution. Applying [the additive functor (6.13) and Example 6.4(i)](https://arxiv.org/pdf/1511.05501#page=17) takes $U^G(X)$ to $U(\operatorname{Perf}_{\mathrm{dg}}^G(X))$. It therefore suffices to prove the first assertion.

## A local isogeny calculation

Let $f:C\to D$ be an isogeny of complex abelian varieties of degree $d$ coprime to $|G|$. Write $F=f^r$, $X=C^r$, $Y=D^r$, and $K=\ker F$. Use $P=[\mathcal O_{\Gamma_F}]$ with canonical equivariance, and $Q$ its transpose. We show $P$ invertible with coefficients $\mathbf Z[1/d]$. The representation
$$
 V=\mathbf C[K]
$$
is a unit in $R(G)[1/d]$. Indeed, over $\mathbf C$ the eigenvalues of multiplication by $V$ on the character ring are $|K^s|$, one for each conjugacy class represented by $s$. Each is the order of a subgroup of $K$, hence divides $d^r$. The integral multiplication matrix has determinant invertible after adjoining $1/d$.

**The composite on $X$.** By flat base change the kernel for $QP$ is the disjoint union of the graphs of translations by elements of $K$. For each orbit representative $k$, write $H=\operatorname{Stab}_G(k)$. The corresponding summand is induced from the $H$-equivariant translation graph for $k$. The image $D_H$ of the endomorphism $\sum_{h\in H}h$ of $X$ is a connected abelian subvariety fixed pointwise by $H$. It contains $|H|k$, so it contains $k$ since $dk=0$ and $(d,|H|)=1$.

By [Ganz, Lemma 7.4](https://hexagonmath.org/pdf/2612.01162v1#page=76), the difference of the point cycles at $k$ and $0$ on $D_H$ is killed by $d$. Pass to skyscraper classes in $K_0(D_H)$ and give them trivial $H$-equivariance. Taking the exterior product with $\mathcal O_X$ and pushing along $(t,x)\mapsto(x,x+t)$ gives equality of the translation and diagonal classes in $K_0^H(X\times X)[1/d]$. Inducing to $G$ and summing yields
$$
 QP=V\cdot 1_X.
$$

**The composite on $Y$.** The projection formula gives $PQ=\Delta_{Y*}[E]$ for the equivariant vector bundle $E=F_*\mathcal O_X$. At every closed $y\in Y$, its stabilizer $H=G_y$ fixes a point of $F^{-1}(y)$. In fact, for $x$ in that fiber and $b|H|\equiv1\bmod d$, put $x'=x+b\sum_{h\in H}(hx-x)$. Each difference belongs to $K$ and $s x'-x'=(1-b|H|)(s x-x)=0$ for $s\in H$. After choosing $x'$, the fiber is the $H$-set $K$. Thus $E_y$ is the restriction of $V$ to $H$.

This gives an equivariant isomorphism of $E$ and $\mathcal O_Y\otimes V$ on an invariant neighborhood of every orbit. Indeed, prescribe compatible isomorphisms on the finite orbit, choose an affine neighborhood of that orbit, and intersect its translates to make it invariant. Such a neighborhood exists since $Y$ is projective and separated. Extend the fiber maps as a section of the Hom bundle, average over $G$ over $\mathbf C$, and restrict to the open invertibility locus.

Consequently $a=[E]-V$ is nilpotent in $K_0^G(Y)$. Here are details that avoid any assumption that the equivariant rank ideal is nilpotent. Take a finite covering by the invariant opens just obtained. For each open, equivariant coherent localization expresses $a$ as the class of a virtual complex supported on its complement. Smoothness and the equivariant resolution property identify coherent and perfect $K_0$. The product of one such representative per open has empty support, since derived tensor products have support in the intersection. This gives the desired nilpotence. Alternatively, the local isomorphism on each open can be used to lower the support filtration successively.

It follows that $[E]$ is invertible over $\mathbf Z[1/d]$, since $V$ is. Hence $PQ$ is a unit by the diagonal ring map, and $QP$ is a unit by the first calculation. This proves the local claim.

## Choosing all denominators away from the group order

Write $n=\operatorname{nrd}(I)$, after replacing $I$ by an integral representative. Let $T$ contain the primes dividing $|G|$ and those ramified in $B$. Choose a rational quaternion $\phi$ of norm $n$ which generates $I_\ell$ at every $\ell\in T$. Such a choice follows from the local unit norm calculation, the Hasse–Schilling theorem and weak approximation on $\mathrm{SL}_1(B)$, as in the [isometry argument](../StablePoincareIsometryOfQuaternionicTwists/). Explicitly, local generators can be adjusted to have norm $n$ by a unit of $O_\ell$. After dividing by any rational element of norm $n$, approximate simultaneously using the rational Cayley parametrization of the norm-one group. See [Voight, Lemma 13.4.9 and Main Theorem 14.7.4](https://jvoight.github.io/quat-book.pdf#page=246).

If $m$ clears $\phi$ in $I$ and avoids $T$, the isogenies $m\phi$ and $[m]$ have common degree $m^{2\dim A}$ by [Ganz, Theorem 7.5 and proof](https://hexagonmath.org/pdf/2612.01162v1#page=77). Therefore $\phi$ acts by a rational isomorphism $e=P_{m\phi}P_{[m]}^{-1}$, where $P_a$ denotes the graph kernel of the $r$-fold map. This is independent of denominator by composition of graphs. The same construction is multiplicative on the subgroup of rational norm-one elements integral at $T$. It uses only isogenies of degree prime to $|G|$.

For primes $p\nmid m$ take the same isomorphism over $\mathbf Z_{(p)}$. At each $p\mid m$, $B_p$ splits, and $\mathrm{SL}_2(\mathbf Q_p)$ is perfect. It is generated by elementary matrices, each a commutator using conjugation by $\operatorname{diag}(2,1/2)$. The rational norm-one subgroup integral at $T$ is dense at $p$, by weak approximation with the extra open conditions at $T$. Its commutator subgroup is therefore dense at $p$. Choose $\beta_p$ in that commutator subgroup such that $\phi\beta_p$ generates $I_p$. It still generates the local ideal at all primes in $T$. Clearing denominators away from both $T$ and $p$ gives a genuine isomorphism $e_p$ over $\mathbf Z_{(p)}$ by the local calculation. The rational ratio $e^{-1}(e_p)_{\mathbf Q}$ lies in the commutator subgroup of rational equivariant endomorphism units by multiplicativity. The [elementary patching lemma](../StableIntegralMotivesOfAbelianVarieties/) now gives the asserted integral isomorphism. $\square$

The prime avoidance is substantive. With $G=\{\pm1\}$ acting by inversion and $f=[2]$, no nonzero point of order two has a lift fixed by inversion. At such a point the nonidentity character value of $E_y$ is zero. The above local proof cannot be applied to that isogeny.

**Status.** Written proof without formal verification.
