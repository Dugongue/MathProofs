# The determinant on quasi-Frobenius algebras

## 1. Results

Let $k=\mathbb F_3$. For a based associative unital algebra consider isomorphism of positive determinant on its whole underlying vector space. Equivalently one can require three independent determinant-one maps on its multiplication tensor. Indeed an isotopy $T(xy)=R(x)S(y)$ is
$$
               R=L_a\phi,\qquad S=R_b\phi,\qquad T=L_aR_b\phi
$$
for an algebra isomorphism $\phi$ and two units, by evaluation at the identities and cancellation. Therefore $\det R\det S\det T=\det\phi$, and conversely the identity units lift every positive isomorphism. We use actual structure tables. For an independent change of the three frames the correction by the three frame determinants and the two regular unit characters is as in [the multiplication comparison, Section 6](../FrobeniusMultiplicationAndSpecialOrthogonalComparison/algebra.md).

Write TI for ordinary three-tensor isomorphism, SO for one special orthogonal and two general linear modes, and SL for three special-linear modes. Equivalences are by deterministic polynomial-time Turing reductions. No inequality between complexity degrees is presumed strict.

**Theorem 1.** On quasi-Frobenius algebras the determinant problem is equivalent to unrestricted SL. This already holds for split indecomposable algebras of radical fourth power zero with
$$
                  A/J=k\times M_2(k).
$$
Their basic algebras are Frobenius. On the same family replacing the multiplicities $1,2$ by $1,1$ makes comparison without any determinant constraint sufficient, and the latter problem on this family is TI-hard. For all split quasi-Frobenius algebras with radical **cube** zero the determinant problem reduces to ordinary TI.

A quasi-Frobenius algebra here is a finite-dimensional self-injective algebra. Split means its semisimple quotient is a product of full matrix algebras over $k$. We obtain a classification for every fixed split type. Write
$$
                A/J=\prod_{i\in I}M_{m_i}(k),\qquad p_i=m_i\bmod 2 .
$$
Let $\sigma$ be the Nakayama permutation of the basic algebra, with convention that the right socle of the primitive projective at $i$ is supported at $\sigma i$. The type consists of $I$, its positive multiplicities $m_i$, and $\sigma$, up to simultaneous relabeling.

On the **ordered pairs** of indices use
$$
         \tau(i,j)=(j,\sigma i),\qquad
         w(\mathcal O)=\sum_{(i,j)\in\mathcal O}p_i p_j\pmod2
$$
for each orbit $\mathcal O$ of $\tau$. This is a test on the type, even if some of these corners happen to vanish in a particular input.

**Theorem 2.** For each fixed nonempty split type, the degree of the determinant problem on all quasi-Frobenius algebras of that type is given by the following table.

| Orbit condition | Equivalent problem |
|---|---|
| Some even-length orbit has weight one | SL |
| All even-length orbits have weight zero and some odd-length orbit has weight one | SO |
| All orbits have weight zero | TI |

The upper bounds are uniform in the number of factors and their degrees. In the first row even the restriction $J^4=0$ suffices for hardness. For an individual pair one can disregard vanishing corners. For example if the multiplicities are constant modulo two on each Nakayama cycle, the upper bound is SO. Exact constancy gives the Frobenius situation. If all multiplicities are even, ordinary TI suffices.

For a transposition acting on two vertices the ordered pairs form a single four-cycle containing all the diagonal and off-diagonal pairs. Its weight is $p_1+p_2$. Thus **any** opposite parities already give the SL endpoint and equal parities give the TI endpoint. A single vertex with odd multiplicity instead gives the SO endpoint. The result concerns the chosen classes of inputs. It does not assert that a single fixed algebra attains a hardness bound.

The proof uses the [Frobenius reduction](../FrobeniusMultiplicationAndSpecialOrthogonalComparison/algebra.md), the [single-product construction](../IntermediateProblemsInTensorOrientation/fourteen-signs.md), and the [sign-preserving comparison framework](../UniversalEngineReductions/README.md). In particular an ordinary equivalence of module categories by itself is insufficient for transferring the determinant observable.

## 2. Passing to the basic algebra

We give details to account for every possible sign introduced by changes of matrix units.

Choose complete matrix units modulo the radical and lift them to the algebra. For an explicit construction first lift orthogonal diagonal idempotents one at a time inside the complementary corner. A lift $z$ of an idempotent with $z^2-z$ nilpotent becomes an idempotent after raising to a power of three at least the nilpotence index. Use the complementary identity for the final one. For each matrix factor take the first lifted diagonal $e_i$, and lift the matrix units between it and another diagonal $e_{ia}$ to opposite corners. Their composites are invertible in those corners. Correct one map by the inverse of the composite at $e_i$. The other composite is then an invertible idempotent and equals $e_{ia}$. Products of these matched maps give full matrix units. They describe an isomorphism
$$
 A\simeq \mathcal M_m(B)=\bigoplus_{i,j\in I}
          M_{m_i\times m_j}(e_iBe_j),\qquad
 B=eAe,\qquad e=\sum_i e_i ,
$$
with ordinary block multiplication using products in $B$. In fact each corner is carried to the corresponding first corner by multiplying by the matching matrix units on its two sides. The radical of the expansion consists of the corresponding blocks of $\operatorname{rad}B$, since this ideal is nilpotent and its quotient semisimple. Powers are obtained by the same expansion, by factoring each product through first matrix positions.

For clarity, the basic algebra $B$ is Frobenius. Here is a justification in the split case. Restriction of a module to its first matrix positions and replication by the matrix units are mutually inverse exact equivalences, so preserve projectives and injectives. For a basic algebra each primitive right projective has a distinct simple top. The duals of the primitive left projectives are injective right modules with the distinct simple socles. Injectivity follows from exactness of taking a direct summand followed by vector-space duality, and the socle description follows by dualizing the top. If the regular module is injective, every primitive right projective is one of these injectives. In fact choose a simple submodule, extend its embedding along the corresponding injective with that socle, and note that the extension has zero kernel since every nonzero submodule meets the socle. It splits by injectivity of the embedded module, and the projective is indecomposable by its simple top. The resulting matching is a permutation. Hence the basic regular module is isomorphic to its vector-space dual, equivalently it has a perfect product pairing. Conversely a Frobenius algebra has injective regular modules on both sides, so every expansion is quasi-Frobenius. Replicating the projectives in this proof gives the familiar Frobenius criterion $m_{\sigma i}=m_i$. This also fixes the convention for $\sigma$.

The radical, an explicit matrix quotient and all these linear constructions are available in deterministic polynomial time by the fixed-characteristic algebra theorem of Rónyai in [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18). On the basic algebra one can test the Frobenius condition directly by computing a cyclic vector of the dual module, as in [the Frobenius algorithm, Section 3](../FrobeniusMultiplicationAndSpecialOrthogonalComparison/algebra.md). The permutation is read from the socle spaces by ordinary linear equations.

### Aligning the matrix units

First check ordinary algebra feasibility by TI, using the multiplication as a named bilinear arrow. The primitive central idempotents of the semisimple quotient form a polynomial-size permutation list. By pinning possible next images and completing successively, ordinary TI gives one cross permutation. Use source self-comparisons to obtain one completed permutation per feasible next image with each earlier image fixed to identity. These stabilizer transversals generate the projected source group. It suffices to determine the possible signs over one cross permutation, the identity and these generators. Indeed the kernel and one lift per generator generate the source group, and cross signs are its translate.

There is one preliminary test on inner automorphisms. Their determinant image is computable on the quotient unit group since the kernel $1+J$ has odd order. Lift one diagonal reflection per matrix factor and take the determinant of conjugation on the algebra. This suffices because elementary row additions have order three and together with diagonal signs generate the general linear group by elimination. If an inner sign is negative, both signs occur whenever ordinary comparison succeeds. Otherwise all inner normalizations preserve sign.

Fix a selected permutation and align the factor labels. Matrix units on the quotient can be matched exactly by conjugation in each matrix factor, by transport of a column basis. Every quotient unit lifts to a unit. Two full sets of matrix units $F^i_{ab}$ and $E^i_{ab}$ agreeing modulo the radical are conjugate by the unit $\sum_{i,a}F^i_{a1} E^i_{1a}$, which is identity modulo the radical and intertwines the two systems. Thus we may require exact matching without loss. All isomorphisms matching the units are precisely replications of basic algebra isomorphisms $f:B\to B'$ carrying the $e_i$ individually. In the matched matrix frames the wanted sign is
$$
              \prod_{i,j}\det(f|_{e_i B e_j})^{p_i p_j}.           \tag{1}
$$
Changing either frame or ordering the target by a prescribed permutation contributes a known determinant, retained in all tests below. This is the step at which Morita multiplicities affect the problem.

## 3. Pair orbits and the upper bounds

A Frobenius functional on $B$ may be chosen to be zero outside $e_i B e_{\sigma i}$ and nonzero on the one-dimensional socle lines there. Indeed every nonzero right ideal meets the socle. If a right submodule of the socle is killed by the functional, multiplication by the vertex idempotents isolates each contributing line, since $\sigma$ is a permutation. This forces the submodule to vanish. Thus the product pairing is perfect. It pairs $e_iBe_j$ perfectly on the right with $e_j B e_{\sigma i}$, by the indicated support and the direct sum decomposition.

Prescribe the scalar signs $c_i$ on the socle lines in the frames on which the two functionals have value one. These are binary characters on the source group fixing the vertices. As for permutations, a cross vector, the identity vector and a basis of the image on the source suffice. Find such a basis by testing for value one on a basis of the annihilator of the current binary span, completing a successful vector by bit tests and enlarging the span until no such vector exists. Here the bit one denotes a negative sign. Products of line maps are bilinear scalar arrows and all these tests use ordinary TI, retaining the algebra equations. Hence one never enumerates all sign vectors.

For these prescribed signs multiply the target functional on the components $e_i' B' e_{\sigma i}'$ by $c_i^{-1}$. Then $\lambda' f$ agrees with $\lambda$ on the whole socle. Write $\lambda'f(x)=\lambda(u x)$ by perfectness. This implies $u\equiv1\bmod\operatorname{rad} B$ by testing against each socle line. In particular $u$ is a unit.

Use the simultaneous sections from [the Frobenius theorem, Section 4](../FrobeniusMultiplicationAndSpecialOrthogonalComparison/algebra.md). For $R=\operatorname{rad}B$, $R^0=B$, $K_a=\operatorname{Ann}(R^a)$, put
$$
 D_{ab}=\frac{R^a\cap K_{b+1}}
 {(R^{a+1}\cap K_{b+1})+(R^a\cap K_b)} .
$$
The two perpendiculars of each $R^a$ agree with its two-sided annihilator. Indeed the product pairing identifies the perpendiculars with the one-sided annihilators and rotation by the Nakayama automorphism exchanges the two conditions, since this automorphism preserves radical powers. Consequently $D_{ab}$ pairs perfectly with $D_{ba}$. For example the left kernel upstairs is $(R^a\cap K_{b+1})\cap(K_b+R^{a+1})$, exactly the displayed denominator. These sections account for the whole determinant by filtering first by radical powers, then by annihilators. The same is true within each vertex corner. On the sections the comparison preserves the pairings exactly, since the correction $u-1$ raises the radical degree. Explicitly $(u-1)R^a K_{a+1}=0$.

Thus each section $e_iD_{ab} e_j$ has a perfect partner on the right $e_jD_{ba}e_{\sigma i}$. Take the resulting cycles of sections. Their vertex projections traverse $\tau$-orbits with a repetition count of one or two, because $(a,b)$ is only exchanged. Write $s_r$ for the unknown determinant at a position on such a cycle. The product $s_rs_{r+1}$ is known by taking determinants of the matched perfect pairings in the chosen frames. Therefore the weighted product required in (1) is known whenever the sum of weights on this cycle is even. This holds in particular on every twice-traversed orbit.

If every even orbit has weight zero, the only remaining unknown products arise on odd cycles with odd total weight. On each such cycle the wanted product differs by a known sign from the unweighted product of all its determinants. This latter sign is the determinant on a space with a named perfect bilinear form, namely the direct sum with the successive pairings placed in the corresponding ordered blocks. This form need not be symmetric. For a nonsingular bilinear matrix $H$ split by the generalized $-1$ part of $H^{-1}H^t$ and the complementary primary part. The two parts are perpendicular since the adjoint of this operator is its inverse. On the first part $H-H^t$ is nonsingular alternating, so the determinant is fixed by the Pfaffian ratio. On the second part $H+H^t$ is nonsingular symmetric. These constructions are transported by every comparison. Keep all the original comparison equations, take the orthogonal direct sum of the latter spaces and impose the requisite sign there using the SO diagram oracle, correcting for all adapted frames. This proves the SO bound. If every orbit has weight zero, all terms were already known once the socle signs were prescribed, proving the TI bound. The unconditional SL upper bound is immediate by the multiplication formulation.

### Radical cube zero

For any split quasi-Frobenius algebra with $J^3=0$ we may stop with ordinary TI. Here use the preceding matrix-unit matches and run the binary socle matching procedure only on lines contained in the radical square. No other socle line is pinned. After these matches the basic radical has $R^2$ contained in the socle. Its map is fixed because $R^2$ is a direct sum of some of the socle lines. Choose complementary spaces to $R^2$ inside each $e_i R e_j$. In these coordinates the only remaining product data are bilinear maps from pairs of these complements into $R^2$, whose output maps are known. The unknown diagonal blocks are therefore constrained by named bilinear forms only, with repeated spaces allowed. The shears into $R^2$ are immaterial, since $R^2R=RR^2=0$, and one may always choose zero shears. The vertex maps are fixed. Thus (1) is a product of prescribed signs and determinants of a simultaneous bilinear comparison. Such a product is recovered by the [bilinear sign algorithm](../CoupledClassicalActionsAndMovingAlternatingForms/algebra.md). For the latter argument let the trilinear list be empty. This proves the claimed ordinary upper bound even for unbounded matrix multiplicities.

## 4. The even-orbit construction

We use the [single-product theorem](../IntermediateProblemsInTensorOrientation/fourteen-signs.md) in its following form. From a diagram with one desired product sign one obtains an even-dimensional split commutative local algebra $A$ with radical $N$ satisfying $N^3=0$, such that a positive whole-algebra comparison is equivalent to the requested comparison, with ordinary feasibility also preserved. The dimension can be required greater than eight and the socle dimension at least two, by freely enlarging the null padding in that proof before taking the symmetric-square kernel. In fact the resulting algebra has a radical square of dimension $\binom{m+1}{2}-\dim W$, where $m$ is the padded input dimension and $W$ the product output, and one can take $m\equiv2\bmod4$ arbitrarily large within polynomial size. Source and target frame changes in the sign encoding are retained. In particular $A^\vee=\operatorname{Hom}_k(A,k)$ is **not** cyclic as an $A$-module. Otherwise a cyclic functional gives a perfect product pairing, forcing the socle to be a line.

To reduce unrestricted SL by a constant number of such tests, the attainable ternary signs on three modes form an affine binary space whenever an ordinary comparison exists. Zero belongs to that space exactly when each of the seven nonempty products can take positive sign, by binary linear separation. Thus hardness for one arbitrary product gives the desired Turing reduction. Ordinary TI uses a pinned line for the requested positive sign.

### An auxiliary module when the chosen orbit is not diagonal

For a construction below we need a small variant. We record it explicitly so as to bound the radical length. From an arbitrary diagram product sign one can construct an even-dimensional split commutative local algebra $A$ with $N^3=0$ and a module $T$ such that

* $N^2 T=0$, $NT\ne0$ and $\dim T$ is even,
* every comparison of $A$ together with a compatible module comparison gives an original diagram comparison, with the original sign equal to the determinant on $T$,
* every original comparison so lifts.

To see this, add a vertex $V$ for the sum of the tested spaces with named inclusions. Add pinned lines to this sum to give it even dimension at least four. Take two further copies of $V$ tied by identity arrows. Use the symmetric product $\beta:M\times M\to W$ in the [single-product construction before its final symmetric-square step](../IntermediateProblemsInTensorOrientation/fourteen-signs.md). Recall precisely the features of this intermediate table. In $M$ there is an intrinsic subspace $S_0$, with an intrinsic subspace $P\subset S_0$ of pads. On $S_0/P$ a comparison induces $\lambda G$ for $\lambda=\pm1$, with $G$ preserving every marked summand and inducing a diagram comparison. In particular the two copies of $V$ have action $\lambda g,\lambda g$ where $g$ is the desired map on $V$. Conversely the constructed lift of any original comparison acts this way on the named summands and preserves the chosen complementary marker and pad spaces. These assertions are the rank test, quotient-kernel test and distinguished-unit calculation of the cited construction. The product spans its output and has zero common radical.

Make $A=k\oplus M\oplus W$ with radical multiplication given by $\beta$ and zero elsewhere. As necessary add one annihilating radical direction to give $A$ even dimension, and use sufficiently large pads to have $\dim A>12$. In either case the original $M$ is canonically recovered as $N/\operatorname{Ann}_N(N)$, so the assertions on $S_0/P$ apply to all algebra comparisons.

Take $T=k^2\oplus V$. Let $N$ act from the first summand to the second via its projection onto the two selected copies of $V$, interpreted as the columns of a matrix $k^2\to V$. Use the specified splitting of the displayed construction to define that projection and zero on all other coordinates. This is an $A$-module, since $N^2$ acts trivially. The two selected summands fill the whole matrix space and $NT=V$. For any compatible module comparison, write $B$ on the quotient $k^2$ and $D$ on the radical $V$. Testing just the lifts of the two selected summands of $S_0/P$ gives
$$
                       D L=\lambda g L B
                          \quad(L:k^2\to V).
$$
Testing one column at a time forces $B=\delta I$, $D=\delta\lambda g$ for $\delta=\pm1$. Hence the module determinant is exactly $\det g$. The possible shear has no effect. Conversely the explicit lifted algebra comparison from the marked construction admits $B=I$, $D=\lambda g$ with zero shear. This proves the module assertion.

### Twisted extension

Choose one cycle of $\sigma$ as active. At each active vertex take a copy of the relevant $A$, and at each other vertex take $A_0=k[x,y]/(x,y)^3$. This latter algebra has dimension six and every automorphism has determinant one. Indeed the maps on the two positive layers are $g$ and $\operatorname{Sym}^2g$ for a two-dimensional map $g$, giving $(\det g)^4=1$.

In addition one may use a set of distinct arrows from active vertices to **different** vertices, closed under simultaneous application of $\sigma$ to their endpoints. Each such arrow is a copy of $T$ as left module over the source algebra. The right action factors through the target residue field. Products of arrows are zero. This gives an associative algebra $D$ with the indicated diagonal algebras, and $\gamma=\sigma^{-1}$ acts on $D$ by transporting all copies without changing coordinates.

Form
$$
                 B=D\oplus D^\vee,\qquad
          (x,f)(y,g)=(xy,\ xg+f\gamma(y)).
$$
Here $(xg)(z)=g(zx)$ and $(fy)(z)=f(yz)$. The two actions commute and define the twisted bimodule, proving associativity. Evaluation at one on the second component is Frobenius by the cross pairings. Its Nakayama permutation is $\sigma$, since evaluation after left multiplication by $e_i$ is evaluation after right multiplication by $e_{\sigma i}$. The quotient is $k^I$. The radical $\operatorname{rad}D$ has cube zero, by $N^2T=0$ and the right residue action. The ideal $\operatorname{rad}D\oplus D^\vee$ has fourth power zero. A product involving two dual terms is zero, and with one dual term the three remaining radical factors evaluate against it in cyclic order with a possible twist and an intervening arbitrary algebra element. This is zero since the product belongs to $(\operatorname{rad}D)^3$. Thus this ideal is the radical. The dual of the block $(i,j)$ of $D$ occupies precisely $\tau(i,j)$ in the extension. Finally take $\mathcal M_m(B)$. It is split quasi-Frobenius of the required type and still has radical fourth power zero.

For each cycle of $\sigma$ of length at least two the diagonal blocks and the successive duals lie in a single even orbit of $\tau$. Call these the diagonal orbits. A singleton cycle instead gives a singleton diagonal orbit.

* If a diagonal orbit has even length and weight one, activate its vertices with the single-product algebra of dimension greater than twelve and no extra arrows.
* Otherwise choose an even orbit of weight one outside the diagonal orbits. At least one of its endpoint cycles is moving, since for two fixed vertices the two weights add to zero. Choose an ordered pair in the orbit with first vertex on a moving cycle and activate that cycle using the auxiliary module construction. Take the arrows in the $\tau^2$-orbit of this pair. Indeed $\tau^2(i,j)=(\sigma i,\sigma j)$, and the even orbit splits into two sets exchanged by $\tau$. The second set is occupied by the dual arrows. Neither set meets the diagonal or its successive duals.

In both cases every comparison gives one common isomorphism $g$ of the active algebras, as detailed next.

### Reading every comparison

First, every corner of $B$ has even dimension. Hence every inner automorphism on $\mathcal M_m(B)$ is positive. Indeed on the expanded blocks conjugating by a diagonal reflection in one matrix factor acts by row and column signs with even repetitions, and its radical kernel has odd order. Every permutation induced by a comparison preserves $\sigma$, the matrix multiplicities and the active vertices, the latter by the diagonal corner dimensions. An active corner is $A$ since its vertex moves. The inactive corners are $A_0$ or its ordinary trivial extension, of dimension at most twelve.

The extra direct arrows can be distinguished from their duals by the nonzero action of the radical of the source vertex algebra on the left. On a dual arrow this left action is zero since the corresponding right action on the original arrow factors through the residue. If an incident inactive vertex is fixed, its diagonal dual summand acts by zero on either kind of extra arrow, directly by the formula for multiplication and the off-diagonal supports. Thus every permitted permutation lifts by literal renaming, also on the duals. This contributes sign one, because the permuted block dimensions are even. We may require the vertices and matrix units matched exactly.

A moving active vertex induces an isomorphism on $A$. A diagonal dual arrow joins each active vertex to its successor, with left and right actions given by the same faithful dual action of the commutative $A$. Transport of this equality forces the two endpoint isomorphisms to coincide, so they all equal one $g$. Each map on a diagonal dual arrow is the inverse dual transport by $g$, followed by an invertible regular-module endomorphism on the dual. These endomorphisms are duals of multiplications by units. They are positive since the residue field is ternary, the dimension is even and the principal units have odd order. Thus the active diagonal and successive dual corners each contribute $\det g$ before replication.

The extra direct arrows, if present, contribute the sign of the **original diagram comparison** by the auxiliary module result. Their dual arrows do too, by taking inverse duals of their maps, since the action on the active side is the transported dual module action. At inactive moving vertices the diagonal and successive dual argument gives positive contributions using $A_0$. At a fixed inactive vertex the whole diagonal algebra is $A_0\oplus A_0^\vee$ with ordinary trivial extension multiplication. It has a standard grading with the dual of degree $r$ placed in degree $3-r$. It is generated in degree one, since contractions of quadratic functionals by the two generators span the duals of degree one and then of degree zero. It has perfect complementary pairings to the top line and dimension twelve. Thus on the radical grading the total determinant is the socle multiplier to power six, hence positive. This rules out spurious signs from mixing the two diagonal summands.

Conversely an algebra comparison $g$ in the first construction extends using its given action on the active diagonal algebras. In the second, start with an original diagram comparison and its compatible algebra and module maps, using those on the active copies and arrows. In both cases take identity on inactive vertices. This gives a comparison on $D$ commuting with $\gamma$, so adjoining its inverse dual gives the required comparison on $B$ and hence on the expansion. In the first construction (1) is exactly $\det g$ by the diagonal orbit weight. In the second, the active diagonal orbit has weight zero, and the extra orbit gives exactly the original sign since its weight is one. All copies have the specified frames or their duals. This proves SL hardness even with fourth power zero.

For ordinary hardness in the all-zero case, if there is a moving cycle, activate just that cycle and use no extra arrows, reducing from ordinary TI. Otherwise place at one fixed vertex a split local standard graded Gorenstein algebra of socle degree three encoding ordinary TI by [the cubic construction, Section 7](../FrobeniusMultiplicationAndSpecialOrthogonalComparison/algebra.md), leaving the other vertices in separate inactive extensions. Make the cubic algebra dimension greater than twelve using the pads there. Its multiplicity is even since the singleton orbit has weight zero. The determinant in the expansion is therefore always positive, and every isomorphism induces an isomorphism of the cubic algebras. This proves the TI hardness assertion.

### The two-vertex family and the radical bound

With two interchanged vertices the first construction has $D=A\times A$. The radical of $B$ has fourth power zero. In a potentially nonzero fourfold product there is at most one dual term, and with one such term the other three radical factors multiply to zero on either side after transport, by commutativity of $A$ and $N^3=0$. Moreover the third power is nonzero when $N^2\ne0$ by the faithful dual action. The same holds on expansion. There is no nontrivial central idempotent, since the local diagonal corners are joined by nonzero dual blocks, and central idempotents must already agree on the two corners. This proves indecomposability. The basic version compares with determinant identically positive by the previous argument and has ordinary TI hardness. For opposite multiplicity parities the sign is exactly the original determinant. This proves Theorem 1.

Here the number of algebra lifts can also be recorded. Put $d=\dim A$, let $m_1,m_2$ be the two distinct multiplicities, and write $R_B=\operatorname{rad}B$. For a fixed original algebra isomorphism $g$, the number of algebra comparisons on the expansion is
$$
 \frac{|\mathcal M_m(B)^\times|}
 {|A^\times|^2}\ |A^\times|^2
                      =|\mathcal M_m(B)^\times| .
$$
Indeed the two dual arrow maps above $g$ have one independent regular unit choice each. The target unit group acts transitively on the possible images of the complete labelled matrix units, with stabilizer precisely the two diagonal units of the basic corners repeated on the respective diagonal blocks. The maps on the corner centers, hence $g$, do not depend on the choice of alignment because these stabilizing units act by trivial conjugation on the commutative corners. The unit group order is $3^{\dim\mathcal M_m(R_B)}|\mathrm{GL}_{m_1}(3)||\mathrm{GL}_{m_2}(3)|$. Both left and right unit multiplications in the expanded algebra have positive determinant by the even block sizes. Thus each positive $g$ has $|\mathcal M_m(B)^\times|^3$ positive tensor lifts. This is the count from $A$ onward, with no assertion of a bijection for the preceding single-product reduction.

## 5. Odd orbits attain the orthogonal problem

Suppose an odd orbit has weight one. Its endpoints necessarily belong to a common cycle of $\sigma$ of odd length $L$. Indeed $\tau^{2q+1}(i,j)=(\sigma^q j,\sigma^{q+1}i)$, so a return forces this assertion. Conversely on that cycle the only odd orbit consists of
$$
                    (i,\sigma^{(L+1)/2}i)
$$
as $i$ runs over the cycle, since its even iterates already traverse these pairs. We activate precisely these $L$ vertices. At other vertices use the separate inactive extension of Section 4.

For $L=1$ use the quartic Gorenstein algebra in [the Frobenius construction, Section 2](../FrobeniusMultiplicationAndSpecialOrthogonalComparison/algebra.md) on the active vertex. Its multiplicity is odd and the induced sign is unchanged by expansion. Take $n$ sufficiently large so its dimension distinguishes it from the inactive vertices. We now give a construction also handling nonconstant multiplicity parities on longer odd cycles.

### A property of the quartic table

Use the same quartic table $F$ on $W=kt\oplus ks\oplus V$ from that construction, with even $n=\dim V$, symmetric trilinear table $C$ on $V$ and nonsingular metric $H$. Here $C$ is concise and $H$ is outside its space of slices. The nonzero rules up to permutation are
$$
 F(t,t,t,t)=F(t,t,t,s)=F(s,s,s,t)=1,\quad
 F(t,t,x,y)=H(x,y),\quad F(s,x,y,z)=C(x,y,z).
$$
Write $A_i$ for the degree $i$ part of its contraction algebra. Recall that the Hilbert function is $(1,n+2,3n+4,n+2,1)$, and multiplication pairs complementary degrees perfectly. A simultaneous map preserving $F$ up to scalar preserves it exactly, induces a comparison of $C,H$ and gives its tested sign on $A_2$. Every such orthogonal comparison lifts. Those facts are proved in the cited construction.

We need also that the centroid of $F$ is scalar. Suppose $P$ has equal action in every slot. Write $Pz=a(z)t+b(z)s+v_z$ with $v_z\in V$. For $x,y,z\in V$, comparing the first two slots on $(x,t,y,z)$ gives
$$
                      a(x)H(y,z)=b(t)C(x,y,z),
$$
so $a(x)=b(t)=0$ by the slice condition and conciseness. On $(x,s,y,z)$ we get $v_x=b(s)x$. Comparing on $(x,t,t,y)$ gives $a(t)=b(s)$. On $(t,s,y,z)$ we get $C(v_t,y,z)=a(s)H(y,z)$, hence $a(s)=0$ and $v_t=0$. On $(x,t,t,t)$ this forces $b(x)=0$, and on $(x,s,t,t)$ we get $H(x,v_s)=0$. This proves the claim. Consequently in any equivalence between two such tables by four independent maps, up to a nonzero scalar on the output, the four maps are proportional. Indeed interchanging two input positions in the equality and cancelling the two maps puts their relative map in the centroid by symmetry.

### A cyclic algebra with two families of paths

Assume $L>1$. Let $\rho$ be the power of $\sigma$ on the active cycle with $\rho^4=\sigma$, which exists since $L$ is odd. On these vertices put a copy of $A_r$ from $i$ to $\rho^r i$ for $1\le r\le4$. Multiply consecutive blocks as in the graded algebra, with nonmatching products zero. Use vertex idempotents for degree zero. Identify each $A_4$ with a based line from $i$ to $\sigma i$.

Add one extra arrow $z_i$ from $i$ to $\sigma^{-1}i$ for each active vertex, with consecutive paths of lengths $1,\ldots,M$ for $M=4L-1$. Identify the path of length $M$ from $i$ with the chosen top vector in $A_4$ at $i$. The endpoints agree since $\sigma^{-M}=\sigma$. Kill longer paths and all mixed products between positive degrees of the two systems. Products are associative since each separate multiplication is associative and the common top annihilates every positive degree. This construction will neutralize every possible determinant from the extra paths, including the identified top, independently of the multiplicities.

The positive-degree ideal is nilpotent and is the radical $R$ since the quotient is the vertex algebra. Evaluation on the common top lines with value one, zero elsewhere, is Frobenius. The vertex lines pair perfectly with the top lines on both sides, the old internal degrees pair perfectly with the complementary old degrees, and each new internal path pairs with the corresponding complementary path. Thus the basic algebra is Frobenius with permutation $\sigma$. The inactive and active components are distinguished by radical length within the connected components of the vertex graph, or simply by the outgoing dimensions since $n$ can be taken greater than eight.

A permutation arising in a comparison preserves $\sigma$ and hence acts by a rotation on the active cycle. Such a rotation preserving the multiplicities lifts by literal transport, with positive sign since its order is odd. Any permitted permutation of inactive vertices contributes sign one by Section 4. All inner automorphisms on the expansion again have positive sign. Indeed before expansion the vertex lines and the extra paths of lengths $1,\ldots,M$, including the top, give exactly four dimensions in every active ordered pair, and $A_1,A_2,A_3$ have even dimension. Thus all corners have even dimension. Normalize the vertex matches and matrix units as in Section 2.

### Recovering the old data against all shears

Use $X=\operatorname{Ann}(R^4)$ in the active component. Its image modulo $R^2$ consists exactly of the old degree-one spaces. In fact $R^4$ consists of the extra paths of length at least four, including the common tops, so $X$ consists of the old positive degrees and the extra paths of lengths at least $M-3$. This follows by multiplying each shorter path with the complementary path of length at least four and separating coefficients by its starting vertex and length. Fourfold multiplication on $X$ consequently factors through its image in $R/R^2$ and is precisely the original four-linear table along each path of length four. No products of four long extra paths survive.

Let $f_i$ be the induced old first map at the vertex $i$. For some nonzero scalar $\mu_i$ on each common top we obtain
$$
          F'(f_i x,f_{\rho i}y,f_{\rho^2 i}z,f_{\rho^3 i}w)
                              =\mu_i F(x,y,z,w).
$$
The centroid calculation implies that the $f_i$ are all proportional to a common simultaneous comparison $f$ of $F$, since $\rho$ generates the cycle. On the old degrees two and three the maps are the corresponding maps induced by $f$ times signs. To see this inside the radical filtration, the subspaces generated by the old first spaces in $R^r/R^{r+1}$ are exactly the old degree $r$ copies for $r=2,3$. Products span these copies by standard grading. Scalars from the $f_i$ do not affect their determinants or the first determinants, since these three dimensions are even. The determinants on degrees one and three are equal by perfect pairing, hence cancel in (1). Indeed the total weights on $(i,\rho i)$ and on $(i,\rho^3 i)$ agree by applying $\tau$.

On the remaining first lines let the induced scalars be $\beta_i$. After quotienting out the old first spaces these are intrinsic even if the endpoints happen to coincide with old ones. A path of length $r$ then has scalar
$$
                        \prod_{a=0}^{r-1}\beta_{\sigma^{-a}i}
$$
on its remaining line in $R^r/R^{r+1}$. This holds also for the common top at $r=M$. Mixed terms vanish, pure old terms of length at most three lie in the old subspaces, the old length-four product lies in $R^M$, and all longer old products vanish. For a fixed starting vertex take lengths $r=0,\ldots,M$, using the idempotent for zero. Each residue modulo $L$ occurs four times. For a given residue the four scalar products differ successively by the product of all the $\beta_i$. Their total is one since the exponents are four and $0+1+2+3=6$. The four lengths have the same endpoints, so replication by arbitrary multiplicities leaves this cancellation unchanged.

Only the old second spaces remain. Their endpoints are $(i,\rho^2 i)=(i,\sigma^{(L+1)/2}i)$, precisely the odd orbit of weight one. Therefore (1) is the original orthogonal sign. Conversely a simultaneous quartic comparison extends everywhere by using it in the old graded copies and fixing all extra paths, since the top multiplier is one. This proves SO hardness and completes Theorem 2. $\square$

## 6. A sharper boundary in radical length four

**Theorem 3.** For split symmetric algebras with $J^4=0$ the positive determinant problem is equivalent to ordinary TI. On split **local Frobenius** algebras with $J^4=0$ it is SO-equivalent. For the latter lower bound one may require simultaneously that every radical element have cube zero, the commutator ideal be the one-dimensional socle, and the Nakayama automorphism for a suitable functional have order three and be noninner. These are equivalences for the independent three-mode special-linear test as well.

Here a symmetric algebra means an algebra with a Frobenius functional satisfying $\lambda(xy)=\lambda(yx)$.

### Symmetric algebras and a more general splitting criterion

In passing to a basic corner of a symmetric algebra we retain a symmetric Frobenius functional by restriction. Indeed if $x=exe$, then $\lambda(xy)=\lambda(xeye)$ by cyclicity, which proves nonsingularity on the corner. Thus $\sigma$ is identity and all even pair orbits have weight zero.

For the proof it suffices more generally that all even pair orbits have weight zero and that the following complement exists in the basic algebra. Write $R=\operatorname{rad}B$ and use the notation of Section 3. Choose a Frobenius functional with the vertex support given there, and write $\nu$ for its Nakayama automorphism. Thus $\nu(e_i)=e_{\sigma i}$. Suppose
$$
        U=R\cap K_2=Y\oplus (R^2+(R\cap K_1))
$$
with $Y$ stable under $\nu$ and split into its vertex corners. This holds in the symmetric case by taking a trace functional, and also if the chosen $\nu$ has order prime to three, by averaging a vertex-preserving section of the quotient map. For a given $\nu$ the section condition can itself be tested by linear equations. For a symmetric algebra any Frobenius functional has identity vertex permutation. A trace functional can if needed be found from linear equations by imposing the trace condition and nonvanishing on the socle. To justify the latter step without a search through signs, the trace functionals form the multiples of one perfect trace by the center, by perfectness. Their restrictions to the socle are therefore one-dimensional per connected block of the algebra. Indeed residues of a central element agree along every nonzero vertex corner, since multiplication by a nonzero scalar plus a nilpotent is invertible. Conversely block idempotents give independent choices. Thus choose a trace nonzero on one socle line per connected block and sum the restrictions over the blocks.

We have $RU,UR\subseteq R\cap K_1$ by associativity and equality of the two annihilators. The pairing on $Y$ is perfect since it realizes $D_{11}$. Let $P$ be its left perpendicular in $R$. The identity $\lambda(xy)=\lambda(y\nu(x))$ and stability under $\nu$ imply $P$ is also the right perpendicular. It contains $R^2$ and $R\cap K_1$. Both $Y$ and $P$ split into their vertex corners. Indeed each corner can pair with just one successor. Since the products $PY,YP$ are in the socle, orthogonality forces both products to be zero by testing each corner and using nonvanishing of the functional on each socle line.

Hence every change on the individual corners of $Y$ preserving all the products $Y\times Y\to R\cap K_1$ extends by the identity on $P$ and the vertex idempotents. This uses $R^2\subset P$. Conversely for fixed vertex and socle matches, all comparisons induce such bilinear comparisons on $D_{11}$ since the discarded subspace of $U$ annihilates $U$ on both sides. If ordinary feasibility with those matches holds, every such comparison of $D_{11}$ occurs, by precomposing one lift with the just-described automorphisms.

Only the source needs the stable complement for this argument. The rescaling on the target functional in Section 3 need not preserve a chosen complement there.

The only diagonal sections $D_{aa}$ that can be nonzero are $D_{00}$ and $D_{11}$. Indeed for $a\ge2$ we have $R^a\subseteq K_a$ by $R^4=0$. The first section is fixed on the quotient vertex data. The sections with unequal indices give no unknown sign by the even-orbit assumption and Section 3. For $D_{11}$ use the ordinary bilinear sign algorithm on its corners with all socle maps prescribed. This proves the TI upper bound. Ordinary hardness already follows from the split local commutative standard graded Gorenstein algebras in socle degree three of [the earlier degree theorem](../FrobeniusMultiplicationAndSpecialOrthogonalComparison/algebra.md).

### A local algebra with a one-dimensional commutator ideal

For the SO lower bound take the even-dimensional input $P$ of [the polarizable symmetric trilinear construction](../FrobeniusMultiplicationAndSpecialOrthogonalComparison/circuits.md), with metric $H$ and concise symmetric table $C$. We use its properties $C(x,x,x)=0$ and that a simultaneous similitude of the two tables and metrics has metric multiplier one. The latter follows there from a nonisotropic trace vector. Let $Y$ be another copy of $P$ and use the underlying identification when writing $H$. Take
$$
                     B=k1\oplus P\oplus Y\oplus P^\vee\oplus k\omega .
$$
Besides the unit, the nonzero product types are
$$
 \begin{aligned}
      xx'&=C(x,x',-)\ \in P^\vee,&
      xf=fx&=f(x)\omega,\\
      yy'&=H(y,y')\omega,&
      yx&=H(y,x)\omega ,
 \end{aligned}
$$
for $x,x'\in P$, $y,y'\in Y$ and $f\in P^\vee$. In particular $xy=0$. Associativity on three radical arguments follows from symmetry of $C$ on $P^3$ and vanishing of every other triple. For the radical $R$ the powers are $R^2=P^\vee\oplus k\omega$ by conciseness, $R^3=k\omega$, $R^4=0$. Every radical element has cube zero by the diagonal identity. The commutator ideal is exactly $k\omega$.

Projection to the $\omega$ coordinate gives a perfect pairing. The unit and top pair, $P$ and $P^\vee$ pair perfectly both ways, and the diagonal $Y$ block has metric $H$. The additional $Y,P$ term does not affect nonsingularity. In particular the socle is $k\omega$. The Nakayama automorphism sends $x$ to $x-y_x$ with $y_x$ its copy in $Y$, sends $y$ to $y+H(y,-)$ with the second summand in $P^\vee$, and fixes the remaining spaces pointwise. This follows by testing the rotation equation on the displayed product types. Its difference from identity has cube zero and its action on $R/R^2$ is nontrivial. It therefore has order three and cannot be inner.

In $R/R^2$ the space $Y$ is intrinsic as the image of $R\cap\operatorname{Ann}(R^2)$. Threefold multiplication on the quotient by $Y$ recovers $C$ with values in the top. On $Y$ multiplication recovers $H$ with the same output. Crucially it is the **commutator** that recovers the mixed pairing on $Y$ and the first quotient $P$. This is well defined because $R^2$ commutes with $R$, and two elements of $Y$ commute. For induced maps $g$ on $P$, $h$ on $Y$ and $\mu$ on the top, the resulting identities are
$$
 C'(gx,gx',gx'')=\mu C(x,x',x''),\qquad
 H'(hy,hy')=\mu H(y,y'),\qquad
 H'(hy,gx)=\mu H(y,x).
$$
Thus $g=h$ in the copy coordinates and $\mu=1$ by the trace-vector property. Conversely every simultaneous comparison extends with these diagonal actions, inverse dual on $P^\vee$ and identity on the other lines. The determinant on $R^2/R^3$ is the reciprocal determinant of $g$ by evaluation into the fixed top. Hence the total determinant is $\det h=\det g$, using the displayed frames. The total dimension $3\dim P+2$ is even, so unit multiplications have determinant one as well.

The upper bound follows from the general Frobenius theorem, or Theorem 2 with one vertex of multiplicity one. This proves Theorem 3. $\square$

## 7. Scope

In the split setting, passing from arbitrary multiplicities to the basic algebra alone can discard a required determinant. The two-vertex family isolates the obstruction already in radical length four. One can equivalently ask for a determinant on the $(1,1)$ primitive corner of its **basic Frobenius algebra**, where that corner is labelled and the two idempotents must be matched. The comparison on the corner is exactly the original algebra comparison, and every such comparison extends. That marked-corner problem is therefore SL-equivalent, whereas the whole basic algebra in this construction has identically positive comparison sign in the indicated frames.

The orbit classification uses split types. It does not assert a trichotomy with distinct degrees, and it does not settle unrestricted SL versus SO or SO versus ordinary TI.
