# Maximal families of motivic torsion and smooth rational witnesses

Let $k$ have characteristic $p>0$ and write $\kappa=\max(\aleph_0,|k|)$. Set $R=K_0(\mathrm{Var}_k)$, $L=[\mathbb A^1]$, $M=R[L^{-1}]$ and $C=\widehat M$ for the integral dimension completion.

**Theorem.** There is a family $x_{d,i}\in (L)\subset R$, for $d\ge2$ and $i<\kappa$, such that

* all products of two members vanish,
* they generate a direct sum of the indicated cyclic groups of orders $d$ in $R$, in $M$ and in $C$, even allowing independent Laurent translates in $M,C$,
* the classes $L^{j-1}x_{d,i}$ generate the same direct sum in $(L^j)/(L^{j+1})$ for every $j\ge1$,
* each $x_{d,i}$ is a difference of two smooth projective $k$-rational varieties.

In $C$ there is a square-zero ideal containing the direct sum over $d\ge2$ of $\kappa^{\aleph_0}$ copies of $(\mathbb Z/d)((t^{-1}))$, with $t$ acting by $L$. These cardinalities are maximal since varieties have finite descriptions and completion uses a countable filtration.

The starting point is [Every finite additive order over every field of positive characteristic](../EveryPositiveCharacteristicOrder/Proof.md), denoted EO. For the characteristic-zero counterpart and elliptic factors used to distinguish classes see [Becerra and Lupercio](https://arxiv.org/abs/2612.41640).

## 1. Enlarging the family

For countable $k$, EO already gives the required number of generators before imposing the rational witness condition. For uncountable $k$, choose distinct transcendence basis elements $u_i$ over the prime field and elliptic curves $C_i$ over $\mathbb F_p(u_i)$ with $j$-invariant $u_i$. Use the EO primary generators with their different ordinary elliptic curves $E$ defined over finite fields. Multiply each generator by $[C_i]$ to obtain $\kappa$ copies. Products still vanish and the upper order bounds persist.

We verify the lower bounds integrally. Work over $\bar k$ and use the numerical correspondence test of [the positive characteristic construction, Section 4](../PositiveCharacteristicNilpotents/Proof.md), replacing $h_1(E)$ by
$$
T_i=h_1(E)\otimes h_1(C_i).
$$
Use precomposition on the first factor by $\mathcal O=\operatorname{End}(E)$. Thus the coefficient at $t^a$ is the determinant class over $\mathcal O[1/p]$ of numerical maps from $T_i L^a$, with coefficients $\mathbb Z[1/p]$. Finiteness and continuity follow from the same trace argument. The relevant homological degree is now $2+2a$. For effective motives the possible index $a=-1$ contributes zero as well, as explained below.

Fix the algebraically closed field of constants inside $\bar k$ generated algebraically by the other basis elements over $\mathbb F_p$. All varieties under discussion except the factor $C_i$ can be treated as constant when testing that index, and any individual correspondence descends over a finite extension of this constants field with $u_i$ adjoined. At every auxiliary prime $\lambda\ne p$ the geometric monodromy of $C_i$ on rational Tate modules is Zariski dense in $\mathrm{SL}_2$. Indeed [Igusa's theorem, Theorem 1.4 here](https://arxiv.org/pdf/0804.1425#page=4), gives arithmetic image containing an open subgroup of $\mathrm{SL}_2(\mathbb Z_\lambda)$ over $\mathbb F_p(u_i)$. Its commutators are geometric since the constant quotient is abelian, and their closure in the Zariski topology contains the algebraic derived group $\mathrm{SL}_2$. Extending algebraically closed constants preserves the finite geometric monodromy quotients by geometric connectedness of the corresponding covers. Finite extensions preserve Zariski density by connectedness of $\mathrm{SL}_2$.

A correspondence from $T_i L^a$ to a constant motive therefore acts as zero on realization, hence is numerically zero. This also excludes degree zero for any effective Chow target, since its degree-zero realization becomes trivial over a finite extension. These observations prove that different labels do not interfere, and that the series on $R$ have no negative degrees.

For a matching label, the Chow decomposition of $A_j\times C_i$ in EO leaves only terms of the form $h_1(E')\otimes h_1(C_i)L^a$ at the relevant degree. Here $E'$ is one of the two elliptic factors of $A_j$, and $a=0,1$. We claim that the numerical maps to such a term form exactly
$$
\operatorname{Hom}(E,E')[1/p]\otimes 1_{h_1(C_i)}.
$$
By monodromy and Schur's lemma the realization of any such map is $f_\lambda\otimes1$. Taking the categorical partial trace over the second factor and dividing by $-2$ gives a rational correspondence between the degree-one motives of the two elliptic curves, hence a rational homomorphism $f$. Indeed the categorical trace on the odd degree-one factor is minus its dimension. This $f$ realizes every $f_\lambda$ by compatibility of realization with duality. The original map equals $f\otimes1$ numerically over the rationals since their realizations agree.

This intermediate division does not lose integrality at two. At every $\lambda\ne p$ the original correspondence preserves integral Tate lattices by the integral cycle action and the integral product projectors. Thus $f_\lambda$ preserves the lattices as well, by testing on a basis element of the second factor. If a minimal denominator of $f$ had a factor $\lambda$, its integral numerator would kill $E[\lambda]$ and would factor through multiplication by $\lambda$, contradicting minimality. Hence $f\in\operatorname{Hom}(E,E')[1/p]$. Conversely every such homomorphism induces the indicated tensor map. Nonzero ones are detected by pairing with the dual isogeny times the identity after clearing denominators, and the numerical quotient is torsion-free. This proves the claim.

We thus recover exactly the tests of EO for a matching label, with both coefficients unchanged, and zero for every different ordinary endomorphism field or different label. In particular the coefficient at $t$ of the corresponding primary test has the exact prescribed order. This gives the required separation for any number of copies.

## 2. Realization by rational varieties

For a primary class the construction in EO writes it as $P(L)$ times an integral linear combination of smooth projective pure-dimensional schemes of dimension $b=2$ or $3$ (with or without the extra curve). The polynomial $P$ there is the difference of the two full-group orbit products divided by the full mark, with monic sign. For the odd auxiliary primes $q,r$ the permutation sets have the same even cardinality $a=2q(q+1)r(r+1)$. All orbit sizes are odd, so each product has an even number of factors. It follows from $t^d(t^{-d}-1)=-(t^d-1)$ that $P$ is reciprocal in width $a$. Since $P(0)=0$, $P(t)/t$ is reciprocal in width $a-2$.

As in [the symmetric denominator construction](../LocalFieldsMotivicTorsion/Proof.md), every integral polynomial reciprocal in width $h$ is an integral combination of
$$
(1+\cdots+t^j)(1+\cdots+t^{h-j}),\qquad 0\le j\le\lfloor h/2\rfloor ,
$$
with all consecutive powers included. Subtract consecutive products to get the basis $t^j(1+\cdots+t^{h-2j})$. Using products of projective spaces gives smooth projective centers $Z^+,Z^-$ of dimension $a-2+b$ with
$$
L([Z^+]-[Z^-])=x
$$
for the primary class being considered. Signs specify the side and multiplicities give disjoint copies. For composite order first do this separately for its distinct primary factors, using fresh indices. Equalize center dimensions by multiplying by projective spaces, and then take disjoint unions on each side. These changes multiply each primary summand by a polynomial in $L$ with constant term one, preserving the degree-one tests. We may include an identical extra component on both sides if necessary.

Embed the two centers in a common projective space of sufficiently high dimension with the same codimension $c\ge2$. The difference of the two blowups equals the updated class multiplied by $1+L+\cdots+L^{c-2}$. The blowups are smooth projective and rational, since they agree with projective space off the centers. Again the degree-one tests persist and products remain zero. These differences are the announced $x_{d,i}$.

## 3. Completion

For each primary part of a chosen class its own additive test gives a polynomial with first term of degree one and coefficient of exact primary order. In fact the polynomial is that coefficient times an integral polynomial beginning with $t$, by the formulas in EO and the multipliers above. Its highest coefficient also has the same order, since the original polynomial is monic up to sign after extracting the common scalar, and the additional projective factors are monic. Distinct generators have disjoint tests. This proves independence for Laurent polynomial coefficients modulo the respective orders by the highest coefficient, and the layer assertion by the lowest.

For each $d$ select $\kappa^{\aleph_0}$ countably infinite subsets of the index set with pairwise finite intersections, using codes of the nonempty initial segments of branches of the tree of finite sequences from $\kappa$. For a branch with successive indices $i_n$ take
$$
\sum_{n\ge1} L^{-n-\dim V_n}x_{d,i_n},
$$
where $V_n$ is one of the two equal-dimensional blowups representing that class. This converges by virtual dimension. Every finite linear relation with coefficients in the corresponding Laurent series rings can be tested at an index unique to one branch among the finitely many under consideration. The test for each primary part of that index forces the respective coefficient series to vanish modulo the primary order by its highest nonzero term. The Chinese remainder theorem gives the assertion at order $d$. Products vanish by continuity, proving the theorem.
