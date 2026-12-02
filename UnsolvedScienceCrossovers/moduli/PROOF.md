# Rank-one sheaves on the split quadric

The [Unsolved Science FORM-21049 audit](https://github.com/Okidoki9903/unsolved-science/blob/3924a870f2e90afc335a10e943d37cfaca94fcdc/submissions/solutions/FORM-21049/jakeybakeypants-spec-audit-form-21049-hilbert-polynomial-component-switch.json) exhibited a Hilbert polynomial shared by fixed-Chern components of different dimensions. The first theorem classifies the full dimension multiset for every polarization and Hilbert polynomial on the split quadric. The second combines that classification with the finite-field counting perspective of [Perfect Evolution Algebras PORC](https://github.com/Dugongue/MathProofs/blob/main/HigherOrderMeasurementsAndAlgebra/PerfectEvolutionAlgebrasPORC.lean). One finite-field point count recovers the geometric dimension multiset exactly.

## 1. Components for arbitrary polarization

Let $X=\mathbb P^1_k\times\mathbb P^1_k$ over any field and take $H=\mathcal O(u,v)$ with $u,v>0$. Fix $P(t)=uvt^2+Bt+C$ for integers $B,C$. The geometric connected components of the moduli of rank-one torsion-free sheaves with Hilbert polynomial $P$ are indexed by the solutions $x$ of

$$x\equiv0\pmod v,\qquad x\equiv B\pmod u,\qquad (2x-B)^2\le B^2-4uvC.$$

For each such $x$, the component is a copy of $\operatorname{Hilb}^{n_x}(X)$, with

$$n_x=\frac{x(B-x)}{uv}-C,\qquad \dim \operatorname{Hilb}^{n_x}(X)=2n_x.$$

In particular every geometric component is defined over $k$. Each dimension appears at most twice. The formula decides nonemptiness by exact integer operations. When $B^2-4uvC\ge0$, intersect the closed interval $[(B-\sqrt{B^2-4uvC})/2,(B+\sqrt{B^2-4uvC})/2]$ with the two congruences. If these congruences are compatible, their solutions form one arithmetic progression modulo $\operatorname{lcm}(u,v)$. The integer in that intersection nearest to $B/2$ gives the maximum dimension. For $u=v=1$ and $P=t^2+4t+3$, this gives two points and one surface, as in the audit.

**Proof.** A rank-one torsion-free sheaf has invertible double dual on the smooth surface $X$. Its inclusion into that double dual has zero-dimensional cokernel, so it is $\mathcal O(a,b)\otimes I_Z$ for a unique pair $(a,b)$ and subscheme $Z$. Every such sheaf is Gieseker stable. A nonzero proper subsheaf has rank one and nonzero torsion quotient, whose Hilbert polynomial is eventually positive. On each fixed determinant, the standard rank-one moduli identification with the Hilbert scheme sends $Z$ to $\mathcal O(a,b)\otimes I_Z$. The determinant map separates those moduli pieces because the Picard scheme of the split quadric is the constant lattice $\mathbb Z^2$. Fogarty's theorem gives geometric irreducibility and dimension $2n$ for $\operatorname{Hilb}^n(X)$, with $n=0$ a point. [Rank-one sheaves and stable pairs on surfaces](https://doi.org/10.1016/j.aim.2022.108322) · [Fogarty, Theorem 2.4](https://doi.org/10.2307/2373541)

The Euler characteristic of $\mathcal O(a+ut,b+vt)$ is $(a+ut+1)(b+vt+1)$. The subscheme subtracts its length. Set $x=v(a+1)$ and $y=u(b+1)$. The linear coefficient gives $x+y=B$ and the constant gives $xy=uv(C+n)$. The congruences characterize exactly the integral $a,b$. The square inequality is the identity $4x(B-x)=B^2-(2x-B)^2$ applied to $n\ge0$. Every nonnegative length occurs over an algebraic closure, for example using distinct reduced points, and the representing component is over $k$. For a fixed $n$, the at most two roots of $x^2-Bx+uv(C+n)=0$ give the multiplicity bound. The maximal-length claim follows from the same square identity.

## 2. A single point count determines the dimension spectrum

Fix any prime power $q$. Knowing the integer $N=\#M_P(\mathbb F_q)$ and $q$ suffices to recover the multiset of geometric component dimensions of the moduli space in Theorem 1. The recovery works even if $u,v,B,C$ are unknown. This count is polynomial in $q$ for each fixed input polynomial and polarization.

**Proof.** Put $h_n(q)=\#\operatorname{Hilb}^n(X)(\mathbb F_q)$. For the split quadric its zeta function is $[(1-z)(1-qz)^2(1-q^2z)]^{-1}$ by $\#X(\mathbb F_{q^e})=(1+q^e)^2$. Göttsche's finite-field formula therefore gives

$$\sum_{n\ge0}h_n(q)z^n=\prod_{m\ge1}\frac{1}{(1-q^{m-1}z^m)(1-q^m z^m)^2(1-q^{m+1}z^m)}.$$

The coefficient at any fixed degree is a polynomial in $q$ with nonnegative integer coefficients. Remove the factor $(1-q^2z)^{-1}$ for $m=1$. The remaining product has nonnegative coefficients, so $h_{n+1}(q)\ge q^2 h_n(q)\ge4h_n(q)$ and $h_0(q)=1$. Let $d_n$ be the number of components of dimension $2n$. All components descend, so $N=\sum_n d_n h_n(q)$ and $0\le d_n\le2$. The total contribution of smaller indices is strictly less than $h_n(q)$, since

$$\sum_{j<n} d_jh_j(q)\le 2h_n(q)\sum_{r=1}^n 4^{-r}<h_n(q).$$

For $N>0$, compute the $h_n(q)$ until one exceeds $N$. At the largest index with $h_n(q)\le N$, the quotient $\lfloor N/h_n(q)\rfloor$ is its multiplicity. Subtract its contribution and continue downwards. $N=0$ gives the empty multiset. This also proves uniqueness because the largest differing multiplicity between two putative spectra would dominate all smaller contributions. [Göttsche, finite-field point-count formula in §1](https://geodesic.mathdoc.fr/item/MAN_1990__286_1-3_164634/)

The geometric ingredients and the componentwise Hilbert-scheme generating functions are classical. The weighted interval classification and the single-field recovery statement are the contributions here. The cited results supply the geometry in the written proofs. The companion Lean source addresses the square criterion, multiplicity, and the arithmetic uniqueness implication.
