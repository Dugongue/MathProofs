# Simultaneous Laurent products throughout the abelian closure

Let $K$ be a number field. Call $u\in W$ **good over every intermediate base** if for each $K\subseteq B\subseteq W$ it generates a normal basis of $W/B$ and both it and its trace dual for $W/B$ are completely normal over $B$. In particular we recompute the dual whenever the base changes.

## Theorem 1. One system and cofinite sets of signed exponents

There is a trace-coherent system $x_T$ on all finite abelian $T/K$, with $x_K=1$, with all the power and duality conclusions of [Trace coherence](Towers.md), Theorem 1, including any prescribed finite list of its local congruences. The following hold simultaneously for the family $u_T=x_T$ and, separately, for the family $u_T=x_T^\vee$ of duals over $K$.

* Every nonzero integer power of $u_T$ is good over every intermediate base.
* For every nonempty finite set $F$ of fields, put $W_F=\prod_{T\in F}T$ and $y_F=\sum_{T\in F}u_T$. Every **negative** power of $y_F$ is good over every intermediate base of $W_F/K$. Only finitely many positive powers fail this conclusion. These exceptions include all $1\le a<s_F$, with $s_F$ the covering threshold of [Linear bounds](Short.md), §4.
* One can assign to **each** $F$ a cofinite subset $A_F\subseteq\mathbf Z\setminus\{0\}$, once for the entire abelian closure. For every finite list of such sets $F_i$ with $W_{F_i}\ne K$ and pairwise distinct normalized coefficient functions (defined below), every independent choice of translates $\sigma_i\in\operatorname{Gal}(W_{F_i}/K)$ and every $a_i\in A_{F_i}$, the product
$$
 \prod_i \sigma_i(y_{F_i})^{a_i}
$$
is good over every intermediate base of the compositum of the $W_{F_i}$. The same exponent sets work on the two sides.

In particular, choosing one sufficiently large integer $d_F$ for each $F$ gives the conclusion for **every Laurent monomial** in the chosen translates of $y_F^{d_F}$, in the compositum of its active fields. Use one representative of each normalized coefficient function. There is no irredundancy condition on the fields. Each $d_F$ can be taken prime. One may instead take the $d_F$ along any prescribed unbounded sets of positive integers.

For products of single fields $F_i=\{T_i\}$ there is a sharper statement. In $(\mathbf Z\setminus\{0\})^r$ the exact failure set for a fixed list and fixed translates is a finite union of sets obtained by fixing **at least two** exponents to specific values. In particular for two distinct fields there are only finitely many failing signed pairs, even if one field contains the other.

Moreover, one finite abelian $L_0/K$ may be specified in advance. For **both** families inside $L_0$ we may simultaneously retain all the sharp threshold and signed-product assertions of [Linear bounds](Short.md), §4, even recomputing duals over each intermediate base in every assertion of goodness. Outside this finite region the theorem leaves open the possibility of additional positive exceptions at or above the threshold.

## 1. Distinct linear forms on a trace fibre

Write $n_T=[T:K]$ and normalize $y_F$ to
$$
 b_F=y_F\bigg/\sum_{T\in F}n_T^{-1}.
$$
In a finite abelian $L$ containing $W_F$, the linear form giving $b_F$ on the embedding vector $(X_g)_{g\in G}$, $G=\operatorname{Gal}(L/K)$, has rational coefficient function
$$
 q_F(g)=\frac{\sum_{T\in F}\mathbf1_{g|_T=1}}{\sum_{T\in F} n_T^{-1}}.
$$
It has mean one and attains its maximum precisely on the subgroup fixing $W_F$. The functions inflate unchanged on enlarging $L$. Identify sets giving the same function, since their sums differ by a rational scalar. Translates of distinct functions cannot coincide. Their maximum cosets would have to agree, forcing the same subgroup and the same translating element modulo that subgroup, which stabilizes both functions. In particular the singletons for distinct fields are always distinct.

We claim that for either family separately the numbers
$$
 \sigma(b_F),\qquad W_F\ne K,\quad \sigma\in\operatorname{Gal}(W_F/K)
$$
with these identifications are jointly multiplicatively independent, even modulo roots of unity, for a suitable choice of system.

Follow the construction of [Trace coherence](Towers.md), Theorem 1, from $K$ up an exhaustive chain of finite abelian extensions with successive prime degrees. At a step $L/E$ put $C=\operatorname{Gal}(L/E)$. The trace fibre in split coordinates is given by the sums over $C$-cosets, fixed to the corresponding conjugates of $u_E$. A form for $W_F\subseteq L$ is new if $W_F\not\subseteq E$. Every new form is nonconstant on this fibre, since its maximum coset is not a union of $C$-cosets.

Two distinct new forms cannot restrict to proportional affine functions, even over an algebraic closure. The multiplier would be rational by taking the ratio of their nonzero differences on a direction $e_g-e_{gc}$ with $c\in C$. Their difference after that scaling would be constant on each coset in its coefficient function and vanish on the fibre. The constants would then give a rational linear relation among the conjugates of $u_E$. Normality forces them all to vanish. Taking means gives multiplier one, a contradiction.

For each new form choose a separate fresh completely split rational prime. On the fibre over its completion make this form have valuation one and every other new form and every old value a unit. Indeed the zero hyperplane of the chosen form has a point avoiding all other zeros over the algebraic closure. Choose the point with algebraic coordinates and a direction of derivative one. Take the prime split also in a normal closure containing these data, avoiding the finitely many denominators and divisors of required nonzero values. Translate the point by $p$ times that direction. These prescriptions are open, and there are only finitely many at each step. As in the trace construction the dual fibre is accessible through the rational isomorphism on the normal locus, which meets every such local open set. Thus weak approximation imposes all prescriptions for both families simultaneously at separate primes.

A finite multiplicative relation modulo torsion would have a last stage. Valuations at its fresh primes force all exponents introduced then to vanish. This proves the claim. The very same primes give all negative powers of each sum. After scaling by the identity entry their vectors reduce to the identity delta, also on every subgroup. Convolution inversion and index reversal give the same reduction for the dual on each subgroup. Restriction to every further subgroup proves complete normality.

## 2. Duality for every base

We record why the individual-power construction in [Trace coherence](Towers.md) may be strengthened as asserted. At exponent one in a new field $T$ the prescribed trace to $T_0=T\cap E$ fixes sums over the kernel $D=\operatorname{Gal}(T/T_0)$. Restrict the vector to a subgroup $J$ of $\operatorname{Gal}(T/K)$. If $D\not\subseteq J$, each $D$-coset meeting $J$ has a coordinate outside $J$ to absorb any change in the sum, so the restriction is free. Otherwise the restriction has exactly the prescribed sums over $D$, and the vector of sums on $J/D$ is good by induction over its corresponding intermediate base.

In the latter case the resolvents on $J$ are fixed and nonzero on the characters inflated from $J/D$, and freely variable elsewhere. The sum of resolvents over any character extension set and the sum of their reciprocals are nonzero rational functions whenever a free entry occurs. If every entry is fixed, the subgroup from which the character extends contains $D$ by character duality, and both tests hold downstairs. This gives a nonempty Zariski open condition, also in the free case by testing the identity delta. Impose these finitely many conditions on both fibres, using the same trace lifting and duality as above.

For exponents at least two, the two exceptional entries in the local lemma of [Trace coherence](Towers.md) are at $1,d$. On $J$ the lemma applies unchanged if $d\in J$, and otherwise there is a unique dominant identity entry. Negative powers use the unique dominant entry test. This proves the strengthened induction.

To include the specified finite region, start with one step from $K$ to $L_0$ of arbitrary degree. For a nontrivial first step impose by weak approximation on the trace-one hyperplane every local condition of [Linear bounds](Short.md), §4, adding the fresh primes of Section 1 for both families. At a separate set of fresh primes impose the same threshold and signed-product conditions on the dual fibre by the isomorphism on the normal locus. The argument for distinct forms only used the coset sums and normality downstairs and works unchanged for this first step. For the length and sign tests we use the subgroup restriction argument of [Linear bounds](Short.md), §4, excluding the additional finite list of exceptional primes. At the prime giving pairwise distinct valuations for every subfield vector and its dual in that construction, the valuations stay distinct on restriction to any subgroup and on taking any nonzero power. Translate the dominant coordinate to the identity within that subgroup. The scaled vector and its dual reduce to the identity delta there, proving the stronger goodness assertion since translation preserves complete normality and commutes with duality for abelian groups. At each previously prescribed place take the identity delta to the required precision on the maximal split subfield. It lifts by inclusion and division by the relative degree, on the trace-one hyperplane. This condition descends to smaller split subfields and is preserved by duality. All other local tests used fresh primes. Thus the induction starts with all the required properties.

## 3. Exact exceptional sets

A coordinate flat in $\mathbf Z^r$ is the set obtained by fixing some coordinates to individual integers. Let $v_{ij}$ be any finite jointly multiplicatively independent array, and $P$ a nonzero polynomial over the algebraic numbers in variables $Z_{ij}$. Then
$$
 \{a\in\mathbf Z^r:P((v_{ij}^{a_i})_{ij})=0\}
$$
is a finite union of proper coordinate flats. Moreover, on each such flat, substituting only the fixed coordinates already makes $P$ identically zero in the remaining variables.

To prove this, combine equal monomials. At any zero partition the terms into minimal vanishing subsums. In each block divide by the negative of one term. The variable monomial ratios form a multiplicative group of rank at most $r$, as the image of $\mathbf Z^r$. By [Evertse, Schlickewei and Schmidt, Theorem 1.1](https://arxiv.org/pdf/math/0409604), only finitely many ratio tuples occur for this block, since the equation is nondegenerate. For each tuple the solutions fix precisely the coordinates $i$ on which the block's monomials have different exponent vectors. Indeed, equality of ratios at two solutions and multiplicative independence force the two $a_i$ to agree there. Conversely the remaining coordinates contribute common factors throughout the block. Intersect the block conditions and take the finite union over partitions and tuples. At least one coordinate is fixed, and on each resulting flat the common factors can be left formal. This proves both assertions.

For a polynomial with $m\ge2$ terms a bound on the number of flats is
$$
 m^m\exp\!\left(m(6m)^{3m}(r+1)\right),
$$
by the same theorem, using at most $m^m$ partitions, at most $m$ blocks, and the trivial bound one for a two-term block.

Apply this to the product of the translated $b_{F_i}^{a_i}$ in $W=\prod_i W_{F_i}$, writing $G=\operatorname{Gal}(W/K)$. Its formal embedding vector has entries
$$
 U_g=\prod_i Z_{i,g|_{W_{F_i}}},\qquad v_{i,h}=h\sigma_i(b_{F_i}).
$$
Goodness over every base is the nonvanishing of a finite product of polynomials. For each subgroup $J$ take all resolvents of $U|_J$ and, for every extension set of characters on $J$, their sum on that set and the numerator of the reciprocal sum obtained by multiplying by the product of the resolvents in that set. This is the Fourier criterion for complete normality and its dual. The polynomial is nonzero since specializing each row of variables to the identity delta gives the identity delta on $G$. Scalar normalization is immaterial.

Thus failures are exactly a finite union of proper coordinate flats. For a single sum this proves finiteness of the exceptions. The lower obstruction follows because the Fourier support of a positive $a$th power lies in the $a$-fold sum of the union of the inflated character groups. The bound above depends for this application only on the field degrees and number of factors, since these bound the number and degrees of the tests and variables.

## 4. Removing exceptions simultaneously

Here is the additional restriction that makes a single assignment of the $A_F$ possible. On any exceptional flat let $I$ be its fixed coordinates, $V$ the compositum of their fields, and $f\in V$ the product of those fixed factors. Then **$f$ itself fails goodness over some intermediate base of $V/K$**.

Indeed, set each free row formally equal to the identity delta. Let $H$ fix the compositum of the free fields. On any $J\le G$ the resulting vector is supported on $J\cap H$ and there agrees with the conjugate vector of $f$ under that subgroup. Restriction to $V$ embeds $J\cap H$ into $\operatorname{Gal}(V/K)$ because $V$ and the free fields generate $W$. If $f$ were good over every base, this vector on $J\cap H$ would be normal. Extension by zero to $J$ preserves convolution invertibility, since the inverse in the subgroup algebra still gives the identity in the larger algebra. This holds for every $J$, so complete normality holds throughout. The dual on $J$ is likewise the extension by zero of the dual on $J\cap H$, by inversion and index reversal. Its restriction to any $D\le J$ is the extension by zero from $D\cap H$ of the corresponding restriction of that same dual, which is normal there by complete normality. All polynomial tests would therefore pass, contradicting the formal vanishing on the flat.

For singleton fields and nonzero exponents this excludes flats fixing just one coordinate, proving the claimed assertion for pairs and longer lists.

Finally enumerate the distinct normalized functions with nontrivial field. At position $j$ consider every sublist of the first $j$ containing $j$, both families and all choices of translates. Exclude from $A_j$ zero and every value pinned at $j$ by any of their finitely many exceptional flats. Each $A_j$ is cofinite. If an allowed product failed, take a failing sublist of minimal size. An exceptional flat containing its tuple must fix every coordinate by the preceding restriction and minimality. In particular its last coordinate was excluded at its own stage. This contradiction completes the proof. $\square$

## 5. Starting the entire construction from actual marks

**Theorem 2.** Let $E/K$ be finite abelian of degree $n>1$. In [Linear bounds](Short.md), §5, the same $3(n-1)$ new primes, or $n+1$ in the cyclic case, can force the resulting trace-one element $b$ of $E$ to be the **exact** $x_E$ of Theorem 1 with $L_0=E$. Here no extra local congruences are specified. All sharp finite-region conclusions hold on both sides. If they are only required on the primal side, $2(n-1)$ new primes, or $n$ in the cyclic case, suffice.

**Proof.** In addition to the prescriptions there we need the primes of Section 1 at the first step from $K$ to $E$, for both families. At each such prime one selected form $q$ on the trace-one hyperplane must take value of valuation one and every other distinct form must be a unit. We can require all nontrivial resolvents to be units too. Indeed each is a nonconstant linear form with coefficient mean zero, while $q$ has coefficient mean one. Thus its restriction cannot be proportional to $q$ on the affine hyperplane, which spans the ambient linear space. The zero hyperplane of $q$ therefore admits an algebraic point avoiding the other zeros and all resolvent zeros. Perturbing by $p$ times a direction of derivative one as in Section 1 gives the required unit resolvents with fixed algebraic residues. Prescribe them modulo $p^2$. For the dual family take reciprocal resolvents with reversed indices, still units with fixed algebraic residues.

These extra tests are among the unit prescriptions admitted by [Linear bounds](Short.md) at no additional cost. All test primes can be chosen split in the enlarged common finite normal extension. Thus the exact $b$ meets every hypothesis required to continue the construction from $E$. In the smaller bound the omitted dual thresholds at $E$ are replaced by the original individual-power tests on both sides and the independent valuation tests just proved. These still give all the infinite assertions, with the same finite-positive-exception allowance for the dual family inside $E$ as outside it. $\square$

**Corollary.** For the approximating tuples in [The exact number of marks](Optimal.md), Theorem 1, one can require that each coordinate's normalized trace to $E$ start such a system, with the full sharp conclusions on both sides. The systems may differ between coordinates. The approximation error can still be made arbitrarily small, simultaneously over every embedding.

**Proof.** Begin above a level containing $E$, with normality in each row and a distinguishing prime at the top as in [Deforming every embedding](Absolute.md), Lemma 2. Append the same new primes to every mark. At each nontrivial frequency of $E$ every summand acquires exactly the same multiplier by the Fourier formula. The normalized trace from the common top field divides out the top degree since the orbit mean in each row is one. Hence every initial row has nonzero resolvents by normality and obeys the same multiplier rule as a single mark. Use separate test primes for the different rows and the common list of labels from [Linear bounds](Short.md), §5. The residue interpolation there applies to this enlarged finite list, after dividing each target by its own initial resolvents. Thus the cost in distinct primes for these arithmetic tests is independent of the number of rows.

Appending common primes may affect normality at the top. Repair it separately by changing only the final mark, as in [The exact number of marks](Optimal.md), taking every repair prime split in $E$. Indeed every offending character is nontrivial on the kernel of restriction to $E$ because all frequencies from $E$ now survive in every row. Chebotarev gives arbitrarily large primes with Frobenius in this kernel and nontrivial evaluation by the offending character. They leave all normalized lower traces to $E$ unchanged. As before, preserve every previously nonzero coefficient, and new characters see only the last mark. Exclude all places over the distinguished rational prime throughout. Additional repair primes are outside the arithmetic bound above. The uniform house estimate makes the full change arbitrarily small. $\square$
