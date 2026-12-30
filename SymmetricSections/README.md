# Independent section problems for symmetric powers of cubic extension schemes

Assume the [existential definition of the integers in the rationals](https://arxiv.org/abs/2611.16130). We obtain independently prescribed section problems for a consecutive range of symmetric powers. Every closed parameter lifts and every generic fibre has points at all places. The prescribed section problems can differ between varieties with the same local forms over the constants and isomorphic integral Chow motives.

## 1. The theorem

Fix integers $B,n,m\ge1$, put $F=\mathbb Q(s)$ and write
$$
 I=\{d\in\mathbb Z: B/2<d\le B\}.
$$
For each $d\in I$ choose a nonempty finite list of pairwise nonisomorphic covers
$$
 C_{d,h}\longrightarrow\mathbb P^1_s
$$
of degree $d$ over $\mathbb Q$, with smooth projective geometrically integral source having a rational point. Isomorphisms are taken over the line. Set $E_{d,h}=\mathbb Q(C_{d,h})$ as an extension of $F$.

For every label $1\le a\le m$ and every cover choose independently a nested list of computably enumerable subsets
$$
 A_{a,1,d,h}\supseteq\cdots\supseteq A_{a,n,d,h}
 \quad\text{of }\mathbb P^1(\mathbb Q).
$$
There are families of marks $L_{a,t}$ on **one smooth rational cubic** over $\mathbb Q$, parametrized by a second line $\mathbb P^1_t$. For each rational $t$ write $X_{a,j,t}$ for the full scheme of linear extensions of the mark by $j$ dimensions. There are morphisms, compatible on flags,
$$
 X_{a,j,t}\longrightarrow\mathbb P^1_s ,
 \qquad Y_{a,j,t}=(X_{a,j,t})_F
$$
where the last notation denotes the generic fibre over the $s$ line. They have the following properties.

* The total spaces at fixed $t$ and their generic fibres are smooth projective geometrically integral varieties with ample canonical bundles, of arbitrarily large dimension. Every closed point of the $s$ line lifts over its residue field. Every $Y_{a,j,t}$ has index one and points over every completion at a nontrivial absolute value of $F$ and every henselization at a nontrivial Krull valuation of $F$.
* For fixed $t$ the diagrams for different $a$ are isomorphic over every completion of $\mathbb Q$, over the unchanged $s$ line. Corresponding total spaces and corresponding generic fibres have isomorphic integral Chow motives over their respective ground fields.
* The exact residue fields of closed points of $Y_{a,j,t}$ of degree at most $B$, up to $F$-isomorphism, are
$$
 \{E_{d,h}: d\in I,\ t\in A_{a,j,d,h}\}.
$$
  Each field on this list occurs infinitely often.

In particular, for every $1\le d\le B$, the following conditions are equivalent for $X=X_{a,j,t}$ and $Y=Y_{a,j,t}$.

1. The relative symmetric power $\operatorname{Sym}^d_{\mathbb P^1_s}X$ has a section over the line.
2. $\operatorname{Sym}^d Y$ has an $F$-point.
3. Its configuration open of $d$ distinct geometric points has an $F$-point.
4. A smooth projective resolution of $\operatorname{Sym}^d Y$ isomorphic over that open has an $F$-point.
5. There is an integral horizontal curve in $X$ of degree $d$ over the line.
6. $d\in I$ and $t\in A_{a,j,d,h}$ for at least one $h$.

Every successful cycle consists of a single separable closed point with multiplicity one. The possible normalizations of the horizontal curves, including the maps to the line, are exactly the covers selected by the masks in condition 6. Sections in condition 1 may meet the diagonal at special parameters.

For each $d$ the smooth resolutions in condition 4 can be chosen with mutually isomorphic integral Chow motives and mutually isomorphic forms over every $\mathbb Q_v(s)$. They have local points over all the completions and henselizations of $F$ specified above. The singular symmetric powers themselves have the same integral Chow motivic **measure** across labels in every degree. Thus comparison of the whole measured Kapranov series is compatible with independently prescribed undecidable section problems.

## 2. Constructing the labels

Use the projective witness construction of [Profiles, §2](../LinesAndFieldsOnCubics/Profiles.md) over $\mathbb Q$. It gives projective families $V_{a,i,d,h}\to\mathbb P^1_t$ such that
$$
 V_{a,i,d,h,t}(\mathbb Q)\ne\varnothing
 \quad\Longleftrightarrow\quad t\in A_{a,i,d,h}.
$$
This step uses the integer definition, the Davis–Putnam–Robinson–Matiyasevich theorem and [Poonen's projective construction, Theorem 1.3](https://arxiv.org/pdf/0712.1782#page=2). No definition of the integers over an extension field is required.

Use the split coset schemes $T_a$ and the twists of [Exact companions, §§2–3](../ExactCompanions/README.md) for bound $B$. On twisting by label $a$, the only coset accessible over any extension of $F$ of degree at most $B$ is the unique rational coset in the matching $T_a$. For each $i$ take the disjoint union over all $a,d,h$ of
$$
 T_a\times V_{a,i,d,h}\times C_{d,h}\times\mathbb P^1 .
$$
The two base coordinates come from the witness and the cover respectively. The last factor is free. In the last level add two common blocks with trivial group action, pulled back along the $t$ coordinate from families over the $s$ line.

* Use $W_{B+1}$ of [Multisection degrees, §§2–3](../MultisectionDegrees/README.md). It has smooth lifts over all closed parameters and no generic point over any extension of $F$ of degree at most $B$. It includes a free projective line factor.
* Use $\mathbb P^1_s\times Z\times\mathbb P^1$ where the finite scheme $Z$ of [the same construction, §4](../MultisectionDegrees/README.md) has two coprime point degrees greater than $B$ and points over every completion of $\mathbb Q$.

A projective witness fibre $V_t$ has an $E_{d,h}$-point exactly when it has a rational point. Indeed its point over the function field gives a rational map from the smooth curve to $V_t$, extending everywhere by properness and the valuative criterion. Evaluate at a rational point of the curve. Conversely a rational point gives a constant map. For the cover $s=u^d$ this is simply specialization over $\mathbb Q(u)$.

## 3. One construction uniform in the external parameter

We specify the changes to [Exact companions, §4](../ExactCompanions/README.md), in particular the smoothness needed on the entire $s$ line at every rational $t$. Write $A$ for the auxiliary product of $R$ curves used there, $T\subset A$ for the finite accessible subscheme and $o$ for its distinguished rational point. Embed the projective blocks in disjoint coordinate spaces over the two lines, with projective coordinates $x$ in $\mathbb P^N$. The group acts by permuting copies and trivially on $A$, the two lines and the column space. Use the invariant equation construction there, padding degrees by complementary monomials on the two lines and using orbit products. This gives homogeneous invariant equations in $(t,s,x)$ for the union of blocks of indices at least $j$ for each column $j$, with a common multidegree. Only the underlying sets on this slice are needed. We can take both base degrees even and as large as needed. Invariant forms of the chosen $x$ degree generate at every point by taking products of translates of linear forms avoiding the finite orbit.

We detail the order of the two perturbations. Use a matrix of $r$ rows and $n$ columns with disjoint row groups for the prescribed column tests, and extra rows for full rank on $T\setminus\{o\}$. Fix all degrees, row counts and projective dimensions before choosing $R$ with
$$
 R-rn>N+n^2+8.
$$
Use a sufficiently positive line bundle on $A$ for interpolation on $T$ and generation off $T$ as in [Fixed plane images, §§1–2](../FixedPlaneImages/README.md). Choose $r>n$ and $x$ degree $e_x>N+1$ and $s$ degree $e_s>2$. The incidence at level $j$ is given by annihilating a tautological $j$-plane in the $n$-dimensional column space.

First build an invariant matrix $D_*$ on $\mathbb P^1_s\times A\times\mathbb P^N$ with **zero** prescribed values at $o$ and full rank over every other member of $T$ for all geometric $(s,x)$. Its total incidences are smooth of the expected codimension $rj$ and the fibres are smooth of that codimension for every real $s$. Here is the construction. Start without $s$, prescribing zero at $o$ and disjoint invariant generating forms at each other slice, leaving the extra rows zero. General coefficients give smooth incidences on the product with the Grassmannian. Off $T$ the variations generate the equation bundle, and over $o$ the $A$ derivatives are free at each specified $x$ and plane. Multiply this matrix by $(s_0^2+s_1^2)^{e_s/2}$. On the other slices add in extra disjoint rows small nonzero multiples of invariant generators times $s_0^{e_s}$ and $s_1^{e_s}$, interpolated with zero at $o$. This ensures full rank there even at complex zeros of the first factor. Smoothness for every real $s$ persists by compactness. Now vary freely with these slice values fixed. Off $T$ apply generic smoothness to the generated system, and over $o$ use the free $A$ derivatives. Failure of full derivative rank costs $R-rj+1>1+N+j(n-j)$ conditions, beating the dimension including the $s$ line. The resulting dense open meets the real neighbourhood preserving smooth real-parameter fibres in rational coefficients. This gives $D_*$.

Next let $H$ interpolate the prescribed equations of the unions in separate column rows at $o$, with zero values at the other slices. Take a common even $t$ degree $e_t$ and set
$$
 D(t,s)=(t_0^2+t_1^2)^{e_t/2}D_*+\epsilon H(t,s).
$$
At fixed real $t$ divide by the nonzero scalar factor. The normalized perturbations are bounded in the finite-dimensional coefficient space by compactness. Smoothness of the **whole** $s$ incidence of expected codimension is open there by properness of the rank-loss incidence. The same holds uniformly for its fibres above all real $s$ by compactness once more. A sufficiently small nonzero rational $\epsilon$ therefore works for every real $t$. We need no smoothness assertion at nonreal $t$. The prescribed slice at $o$ cuts out the desired sets for every rational $t$.

For each rational $t$ the connectedness and adjunction argument of [Fixed plane images, §3](../FixedPlaneImages/README.md) now applies to both total incidences and smooth fibres, with the auxiliary curves as in [Multisection degrees, §4](../MultisectionDegrees/README.md). The bounds on $R$ give geometric connectedness, the auxiliary canonical bundle is nef and the $s$, $x$ and Grassmannian canonical twists are positive by the degree and row choices. Smoothness gives geometric integrality. The common blocks give surjectivity. Twisting preserves these geometric statements.

After twisting, use the quadratic presentation with a high embedding on the factor containing $s,A,x$ and degree one in the column coordinates. Keep $t$ external. As in [Fixed plane images, §4](../FixedPlaneImages/README.md), a linear space in the directions projects constantly to the first factor, also in families by projective bundle descent. The remaining plane is exactly the tautological subspace annihilated by the matrix. The [simultaneous realization](../LinesAndFieldsOnCubics/Simultaneous.md) over a disjoint union of $m$ copies of the $t$ line gives one cubic and the asserted full schemes and compatible flag projections. The relative quadratic embedding is retained by raising only the external base degree once the direction equations are quadratic.

## 4. Fields, cycles and sections

Fix $a,j,t$ and an extension $L/F$ of degree at most $B$. The bounded-degree confinement in [Exact companions, §§4–5](../ExactCompanions/README.md) forces every $L$-point of $Y$ to the distinguished auxiliary slice. The two common blocks are inaccessible. The disjoint columns require a block of index $i\ge j$ and the coset condition singles out label $a$. A point in that block requires $E_{d,h}\hookrightarrow_F L$. As $d>B/2$, the tower law forces equality up to isomorphism. The witness equivalence of §2 and nesting now give $t\in A_{a,j,d,h}$.

Conversely a rational witness at index $j$, the generic point of the cover and the coordinate flag give an $E_{d,h}$-point. The retained cover coordinate forces its residue field to be exactly $E_{d,h}$. The free projective line yields infinitely many distinct closed points by varying a rational coordinate. This proves the residue-field statement.

Rational points on the proper symmetric power are effective degree-$d$ zero-cycles, by Galois descent of unordered geometric tuples in characteristic zero. Through degree $B$ every nonempty such cycle must consist of a single closed point of multiplicity one, since two contributions would have total degree greater than $B$. This explains the choice of the upper half of the degree interval. All these points belong to the configuration open. The symmetric power is smooth there by free finite quotient of the distinct-tuple locus, so a resolution taken isomorphic there gives the same existence test. Properness of the relative symmetric power over the regular $s$ line extends any generic point to a section. Closure of a closed generic point in $X$ gives an integral horizontal curve with the same function field, and conversely. Its normalization is the unique smooth projective model of that field with the indicated finite map. This proves all six equivalences.

## 5. Local and motivic comparisons

The two common blocks give the index and all local assertions by [Multisection degrees, §5](../MultisectionDegrees/README.md). At horizontal valuations use the smooth lift on the norm block before mapping into the incidence. For valuations nontrivial on the constants use the finite block. In either case the free projective line supplies arbitrarily many distinct local points whose coordinates remain visible in the incidence. Thus configurations, and hence resolutions isomorphic above them, have points at the same places. Coprime point degrees of $Z$ give index one also on those resolutions by taking configurations over each of its residue fields extended by $s$. The latter points may descend further, which suffices for the index assertion.

Local isomorphisms over the constants and inverse integral graph correspondences follow from [Exact companions, §§2–4](../ExactCompanions/README.md). For symmetric powers take the diagonal group action on the common untwisted symmetric power and an equivariant projective resolution unchanged over the configuration open. Twist this resolution by the same homomorphisms. The intertwining units give inverse integral graph correspondences on these smooth projective twists as well. For the singular classes use the same argument by dimension induction. Subtract the reduced inverse image of the exceptional complement from the resolution and add back that complement, twisting the whole decomposition. Both closed pieces have lower dimension, and equivariant resolution on each dimension stratum gives equality of integral Chow measures. No division by a symmetric group order is involved. These local comparisons concern isomorphisms over $\mathbb Q_v(s)$. The separate assertion over all valuations of $F$ is local solubility.

## 6. Forcing the genus of a multisection

One may use only $C=\mathbb P^1_u$ with $s=u^d$, giving rational normalizations. For any $d\ge2$ in the interval one may instead take the smooth projective model of
$$
 u^d=\prod_{\nu=1}^{N}(s-\nu)
$$
with $N$ arbitrarily large and coprime to $d$. A simple zero gives geometric irreducibility by Eisenstein, and the point over it with $u=0$ is smooth and rational. The $N$ finite zeros and infinity are totally ramified, with no other branch points, so Riemann–Hurwitz gives genus $(d-1)(N-1)/2$. Hence a successful section of the symmetric power can force the associated multisection to have arbitrarily large genus. In this case the horizontal curve is defined over $\mathbb Q$ and has nonrational normalization, although its unordered cycle is $F$-rational.

One can include both covers at the same $d$ with independent masks. For example, with a single level require the high-genus cover everywhere and the rational cover exactly on a chosen undecidable computably enumerable set. A degree-$d$ symmetric section then always exists, while existence of a degree-$d$ multisection with rational normalization is undecidable. Reversing the roles gives the analogous test for the high-genus normalization. All other permitted degree and label choices remain independent subject to nesting.
