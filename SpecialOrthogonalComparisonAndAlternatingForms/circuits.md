# Two alternating forms, three alternating forms and the width of orientation tests

Work over $k=\mathbb F_3$ with explicit diagrams of based spaces, named linear and bilinear maps and pins. A comparison is a tuple of linear isomorphisms respecting the data. Named scalar forms take values in a fixed line. Other constraints in a diagram are unrestricted throughout.

Write $L_r$ for asking for positive determinant on a designated space $X$ of dimension at most $r$. Write $O_r$ for the corresponding problem with a named symmetric form on $X$ of radical dimension at most $r$, without a dimension bound on $X$. Thus $O_0$ is special orthogonal comparison. Both problems include ordinary three-tensor isomorphism (TI) by designating a zero space. Diagram feasibility reduces to TI by [the ordinary-query conventions](../HiddenFlagsAndTensorOrientation/algebra.md). We treat $r$ as a numerical budget. For bounds depending monotonically on input length one can preserve a lower bound on that length by padding with fixed data.

For a list $\mathcal B$ of bilinear forms on an $n$-space put
$$
 c(\mathcal B)=\inf_{a\ge1,\ M_i\in M_a(k)}
 \frac{an-\operatorname{rank}(\sum_i M_i\otimes B_i)}a .
$$
This is the dimension minus the noncommutative rank in the matrix amplification formulation of [Ivanyos, Qiao and Subrahmanyam](https://arxiv.org/abs/1512.03531). A bound on this corank is a promise on both input lists. We need no algorithm for finding optimal coefficient matrices. Write $A_{j,r}$ for the designated sign question with $j$ named alternating forms satisfying $c\le r$.

**Theorem 1.** Under deterministic polynomial-time reductions,
$$
              A_{2,r}\equiv L_r,\qquad A_{3,r}\equiv O_r .
$$
The second equivalence holds even on restricting $A_{3,r}$ to systems all of whose scalar combinations are singular over every extension. In fact any number of arbitrary named bilinear forms of noncommutative corank at most $r$ suffices for reduction to $O_r$. In each construction retaining the instance, auxiliary maps are uniquely determined by the old comparison. Terminal decisions may instead return fixed yes or no instances. The sign is transferred up to a known frame correction.

Thus two alternating forms of full noncommutative rank reduce to TI, while three give exactly special orthogonal comparison. No separation between these problems is assumed.

**Theorem 1A (two simultaneous budgets).** Let $d$ bound the corank of a generic scalar combination of a named alternating family and let $r$ bound its noncommutative corank. Then the designated sign problem is equivalent to $O_r$ with the additional requirement that the entire designated dimension be at most $d$. Three alternating forms suffice in the reverse reduction. Thus arbitrarily many named alternating forms can be replaced for sign purposes by a triple with neither corank increased. The original data can remain as constraints on other spaces. No specialization of a full-rank linear combination needs to be found.

In particular full generic rank reduces to TI, even when the number of variables is unbounded and every base-field combination is singular. More generally $d=O(\log N)$ suffices by the ordinary exterior-power test. For three forms at full noncommutative rank the generic corank can still be arbitrarily large.

Both theorems hold also for reversal by a source automorphism, and for comparison under the promise that every source automorphism is positive. For self-comparisons use identical choices on both sides, in particular the identity as the initial equivalence in Section 2. In the case of certified emptiness under the promise one may return a fixed negative instance with a zero designated vertex. These transfers concern decision questions. Wherever the construction keeps the comparison set, the extra coordinates give a bijection of witnesses evaluable in both directions.

## 1. A rational radical of the right dimension

Write $B(t)=B_1+tB_2$. Let $s$ be the rank over $k(t)$ and $d=n-s$. Then $c=d$. For the upper bound on amplified ranks use two matrices $M,N$ of independent variables of size $a$. Over the function field $M$ is invertible and $M^{-1}N$ is diagonalizable over an algebraic closure. Its discriminant is nonzero as witnessed over an infinite extension by an identity matrix and a diagonal matrix with distinct entries. The resulting blocks $B_1+\lambda B_2$ have ranks at most $s$, since all larger minors vanish identically. Thus minors of size $as+1$ vanish identically before specialization. For attainment choose $u$ in a finite extension where a nonzero $s$-minor survives. Restriction to $k$ gives a coefficient pair consisting of identity and multiplication by $u$, attaining normalized rank $s$. The zero-rank case is immediate.

Define
$$
 R_0=\{v(0):v(t)\in k[t]^n,\ \deg v\le s,\ B(t)v(t)=0\}.
$$
This space is computed by linear equations. Its dimension is exactly $d$. Indeed choose $s$ independent rows and among their nonsingular $s$-column minors choose one with least order of vanishing at zero. For each free coordinate solve with that coordinate one and the other free coordinates zero. Multiply by the pivot determinant and divide by the largest power of $t$ in it. By Cramer's rule and minimality all entries are polynomials of degree at most $s$, and their free-coordinate parts at zero are independent. Conversely independence of constant terms implies independence over $k(t)$ by a minor. This proves existence without searching for a least-order minor.

Choose a basis of $R_0$, polynomial lifts $U(t)$ of its columns as above and constant columns $C$ completing $U(0)$ to a basis. Put $P(t)=[U(t),C]$. Use primes for the target. Reject unequal generic ranks. Every comparison $h$ on $X$ takes $R_0$ to $R'_0$, since the polynomial equations and degree bound are preserved. In frames $P(t),P'(t)$ its matrix is block upper triangular and regular at zero. The upper left block $D(t)$ specializes to the map on $R_0$. On the quotient the alternating matrices $C^tB(t)C$ and $C'^t B'(t) C'$ are nonsingular over $k(t)$. The Pfaffian congruence identity gives
$$
 \det h=
 \frac{\det P'(t)}{\det P(t)}
 \frac{\operatorname{Pf}(C^t B(t) C)}
      {\operatorname{Pf}(C'^t B'(t) C')}\det D(t).
$$
In dimension zero the Pfaffian is one. The two Pfaffians must vanish to equal order at zero since every other factor is a unit there. Reject unequal orders. Otherwise take their first nonzero coefficients in the ratio and specialize the frame determinants at zero. The resulting known sign times the determinant on $R_0$ is exactly $\det h$.

All operations have deterministic polynomial cost. Recover $s$ by evaluating ranks at more than $n$ points of a finite extension of size polynomial in $n+1$. Such extensions can be constructed even by trial division of candidate defining polynomials. The Pfaffians have degree at most $n/2$ and can be interpolated by alternating elimination. Mark the rational subspace by its inclusion, using a reflected target frame for a negative request. In residual dimension zero use feasibility or a fixed rejection according to the known sign. To retain the ordinary comparison set, keep the designated zero space and interpret its sign with the recorded frame correction instead of returning a fixed rejection. This proves $A_{2,r}\le L_r$. The reverse direction uses two zero forms.

## 2. A multiplicity bound for arbitrary families

In the [dual-closed algebra reduction](structure.md) let $R$ be the finite-dimensional $k$-algebra with involution $*$ acting on $X$ and $X^*$. The dual has action by transpose of the involution. Require each $B_i:X\to X^*$ to be $R$-linear. For the basic application retain the given forms and their transposes and use
$$
 R=\{(a,b)\in\operatorname{End}(X)\times\operatorname{End}(X^*):
                 bB_i=B_i a\ \text{for all retained forms}\},
 \qquad (a,b)^*=(b^t,a^t).
$$
Adding transposes can only decrease $c$. Every actual automorphism on $X$ yields a unit $u=(h,h^{-t})$ with $u^*u=1$.

Let $m_S$ be the multiplicity of the simple left module $S$ in $X$. Write $S^\vee$ for its dual using $*$. Define
$$
 \ell=\sum_{\{S,S^\vee\},\ S\not\simeq S^\vee}
                  |m_S-m_{S^\vee}|\dim_k S ,
 \qquad
 \rho=\sum_{\{S,S^\vee\},\ m_S+m_{S^\vee}\ {\rm odd}}
                  \dim_k S ,
$$
using one representative per unordered pair. Then
$$
                       \rho\le\ell\le c(\mathcal B).
$$
Indeed $X^*$ has multiplicity $m_{S^\vee}$ at $S$. Every amplified matrix is an $R$-map $X^{\oplus a}\to(X^*)^{\oplus a}$. Its image has multiplicity at most $a\min(m_S,m_{S^\vee})$ at $S$, by additivity along short exact sequences. Subtract its dimension from the domain dimension and divide by $a$. This proves the estimate also for nonsemisimple $R$.

The estimate is stable under extra paired modules. For any $q\ge1$ and $R$-module $Z$, the absolute imbalance on $Y=X^{\oplus q}\oplus Z\oplus Z^\vee$ is $q\ell$. Thus even a family of $R$-linear forms $Y\to Y^\vee$ of corank at most $qr$ certifies $\rho\le r$. This works for even $q$, when the determinant on $Y$ itself forgets the sign.

### Why these numbers control comparisons

We give the basic transfer explicitly. Find an invertible pair $F:X\to X'$, $G:X^*\to (X')^*$ with $GB_i=B_i'F$ for the retained list. Take the endomorphism algebra of the direct sum of the two lists regarded as two-vertex linear diagrams. Use the deterministic semisimple quotient algorithm in fixed characteristic of Rónyai, stated in [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18). The projections onto the objects must have equal ranks in each matrix factor. Conversely when ranks agree choose inverse equivalences of their images, lift and project to opposite corners. Both composites are identities modulo the radical in their respective corners, hence are units there. Thus the lifts are invertible between the objects. Failure rules out a comparison.

For any actual comparison $h$ put
$$
 u=(F^{-1}h,G^{-1}h^{-t}),\qquad
 \Delta=(G^t F,F^t G).
$$
The transpose equations give $\Delta\in R$, and direct multiplication gives $u\in R^\times$, $\Delta^*=\Delta$ and $u^*\Delta u=1$. Compute simple types and a composition series on $X$ by the quotient algorithm on $R$. On each radical layer split by central factor idempotents. For a factor $M_b(E)$ take an $E$-basis of the image of its first diagonal matrix unit and apply the matrix units in the first column to each basis vector to obtain simple summands. Transport the resulting series and its frames by $F$ to the target. All comparisons preserve these markings because $F^{-1}h$ acts through $R$. The determinant on $X$ is $\det F$ times the product of simple determinants with multiplicities.

There is a perfect pairing of $S$ with $S^\vee$ satisfying $\langle a x,y\rangle=\langle x,a^*y\rangle$. Find it in the computed models by linear equations. Any nonzero solution is perfect by simplicity. For a self-dual type choose the symmetric or alternating part, whichever is nonzero. On the target use $\langle x,\Delta y\rangle$, which has the same symmetry in the self-dual case. The maps induced by $u$ respect these pairings by $u^*\Delta u=1$.

* On distinct paired types the product of determinants is known from the ratio of pairing determinants. To keep a variable sign for an odd total multiplicity choose the odd-multiplicity type occurring in $X$.
* A self-dual alternating type contributes a known sign by the Pfaffian identity. A self-dual symmetric type of odd multiplicity contributes the sign of an actual isometry on a nonsingular symmetric space.
* After collecting constants the only additional signs come from one copy of each distinct pair with odd total multiplicity. Their dimensions sum to $\rho$.

Take the orthogonal sum of the indicated symmetric spaces and put the zero form on the remaining $\rho$ dimensions. Use a reflected target frame if necessary, transforming all named data accordingly. If the designated space is zero use a pinned unit line with an appropriate target frame to keep the desired correction. Inclusions, quotient maps and chosen coordinate identifications force all auxiliary maps. Retain all original equations. Every comparison has a unique extension and is recovered by forgetting auxiliary data. This proves reduction to $O_\rho$.

### The second budget for alternating families

For every self-dual type solve specifically for an alternating perfect pairing first, keeping the symmetric type only if no nonzero alternating solution exists. Denote by $\sigma$ the sum of the dimensions of these remaining symmetric types of odd multiplicity. For an alternating family we claim
$$
                \rho+\sigma\ \le\ \ell+\sigma
              \ \le\ n-\operatorname{rank}_{k(\mathbf t)}
                           \left(\sum_i t_i B_i\right).
$$
This controls the **entire** designated dimension of the reduction.

For the proof alone extend scalars to $K=k(\mathbf t)$ with independent commuting variables. Each simple type stays simple. Indeed the matrix factors over finite extensions $E$ become matrix factors over $E(\mathbf t)$, since $E\otimes_k K$ is a finite-dimensional domain over $K$ and hence a field. The scalar-extended radical is nilpotent and the quotient semisimple, so the types remain distinct. Existence of an invariant alternating pairing on a simple type is unchanged, since the defining equations are linear and every nonzero solution on a simple type is perfect. Here invariance means $\langle ax,y\rangle=\langle x,a^*y\rangle$.

Divide $X_K$ by the radical of the generic alternating form. This radical is a submodule by invariance. The quotient is a module with a perfect invariant alternating pairing. In any such module, multiplicities of distinct dual types agree and every self-dual type admitting no alternating pairing has even multiplicity. To see the latter point choose a simple submodule $T$. If the restriction is nonzero it is perfect, so split off $T$ orthogonally. Otherwise $T$ is isotropic, the outside quotient by $T^\perp$ is $T^\vee$, and $T^\perp/T$ inherits a perfect alternating form. Induction proves both assertions without assuming the module is semisimple.

Thus the radical must account for the entire absolute imbalance $\ell$ among paired types and at least one copy of every type counted in $\sigma$. The two costs involve disjoint types. This proves the claim and the forward implication of Theorem 1A. Only the base-field algebra operations above enter the reduction.

### Ranks over the centers

Even $\rho$ may overstate the cost. For each surviving unpaired sign let the simple module be $E^b$ for its matrix factor $M_b(E)$. The induced maps in the chosen frames are $E$-linear. Put $w$ equal to the largest such $b$, or zero for an empty list. There is a reduction to $O_0$ at cost $2^{O(w)}\operatorname{poly}(N)$ for explicit size $N$. When no self-dual symmetric sign remains the same bound gives reduction to TI.

For each surviving sign use successive exterior multiplications over $E$ written as $k$-bilinear maps. Include the field-scalar operators. Surjectivity on spanning products uniquely forces the maps through the top exterior power. On this one-dimensional $E$-space the multiplier is $\lambda=\det_E u_S$. Its norm is the desired $k$-determinant. Use multiplication tables $E\times E\to E$ on fresh copies to form the multiplier $\lambda^{(|E|-1)/2}$ by repeated squaring and multiplication. Each output map is forced by the inputs. The final multiplier is in $\{1,-1\}$ and acts on a marked $k$-line. Give this line the dot product. The direct sum with all remaining metric spaces is nonsingular. If only lines remain their product can instead be forced on one line by multiplication and a pin.

For $L_{\lceil\log^2 N\rceil}$ it therefore suffices for reduction to $O_0$ that no unpaired odd sign require rank larger than $O(\log N)$ over its center. There can be arbitrarily many such small ranks. With just the zero family the single natural general linear factor can still have the entire designated dimension.

## 3. Three everywhere singular alternating forms

Start from a designated symmetric form $S$ of radical $R$ and quotient $Q=X/R$ with induced nonsingular form $\bar S$. Add the quotient and two more copies of $Q$ with forced maps. Put $Y=X\oplus Q\oplus Q$. Its projection to $Q^3$ has kernel $R$. Pull back the three alternating forms
$$
                    A_{12}\otimes\bar S,\quad
                    A_{13}\otimes\bar S,\quad
                    A_{23}\otimes\bar S,
       \qquad A_{ij}=e_{ij}-e_{ji}\in M_3(k).
$$
Keep the old equations. Every comparison has a unique extension and its determinant on $Y$ equals that on $X$, since the two extra determinants multiply to one. Every scalar combination is singular over every extension by the odd alternating block, or by the radical if $Q=0$. One may first pad $X$ by a fixed unit line with its metric to avoid the zero-space convention.

The three forms have noncommutative corank exactly $\dim R$. The common radical gives the lower bound. For the converse use size-two coefficient matrices $I,P,D$ on the displayed ordered list, where $P=e_{12}$ and $D=e_{21}$ in $M_2(k)$. In the three-coordinate block a kernel vector $(x,y,z)$ satisfies $y=-Pz$, $x=Dz$, $(DP-PD)z=0$. The commutator is invertible. Tensoring with $\bar S$ proves full amplified rank on the quotient. This proves $O_r\le A_{3,r}$ and finishes Theorem 1.

For Theorem 1A use the construction without padding. The generic alternating block has rank two, so the generic corank on $Y$ is $\dim R+\dim Q=\dim X$. The two prescribed bounds are met simultaneously. This proves the reverse implication and the triple replacement assertion.

## 4. Moving the labels of the forms

Suppose the forms are the scalar components of an arrow $X\times X\to Z$ with the map on $Z$ allowed to move. Assume one can obtain emptiness or a projected comparison on $Z$ and generators for the projected source group. The same applies to simultaneous labels. For example [Theorems A and B on hidden flags](../HiddenFlagsAndTensorOrientation/counting.md) supply this information in polynomial time with ordinary TI decisions when the three-valuation of each individual projected index is $O(\log^2 N)$, or under the stated local flag promise with logarithmic parameter.

Pin the one projected comparison and use compatible frames on the labels. This makes all component forms individually matched. Apply the preceding reductions to test both signs. Then repeat on source self-comparisons for each pinned projected generator. Use the projected identity too. A choice of lifts of the generators together with the kernel generates the source group. Consequently the signs found in the self-tests generate its sign image and any one cross sign translates that image to the full answer. No witness is requested from a sign decision. In particular a moving pair of alternating forms of corank $O(\log N)$ reduces to TI, since exterior powers on the small rational radical enforce either sign. This last label action is already small enough to enumerate.

## 5. Width with extra determinant tests

A different conclusion holds for constraints shared across all input tensors. Width is maximum vertex dimension. Each ordinary relation has at most three tensor legs, duals allowed. In addition allow any number of constraints on products of determinants on vertices $Z$ each carrying a named bilinear family $\mathcal B_Z$ with $c(\mathcal B_Z)\le R$. This includes arbitrary special orthogonal tests, symmetric tests with radical at most $R$, and arbitrary designated signs in dimension at most $R$ by using zero forms. For automorphisms these products are required to be positive. Comparisons can request either value.

**Theorem 2.** Let $V=k^m$ be a distinguished vertex, $m$ sufficiently large and $R<m$. If the constrained automorphism projection on $V$ contains $\mathrm{SL}(V)$ and the width is less than
$$
                         \binom m{\lceil m/3\rceil},
$$
it contains $\mathrm{GL}(V)$. Any vertices required to be fixed pointwise remain fixed. This is sharp for fixed relations. At equality exterior multiplication and a three-part volume tensor suffice even without extra sign tests. At $R=m$ a zero form on $V$ with a sign test suffices.

### The lifted diagonal

Use the group extraction in [the finite-field width theorem](../ArithmeticObstructionsAndDeterminantConstraints/next-geometry.md). We spell out how it applies. In the preimage of $\mathrm{SL}_m(3)$ in the constrained group choose a minimal subgroup $E$ still mapping onto $\mathrm{SL}_m(3)$ and let $K$ be its kernel. The group extraction uses only the surjection, minimality and the faithful family of vertex representations. Thus $E$ is perfect and $K$ is a three-group. Briefly, normalizers of Sylow subgroups of $K$ still surject, so all these Sylow subgroups are normal. On any vertex the image of a Sylow $\ell$-subgroup for $\ell\ne3$ has Frattini quotient of rank at most twice the width by monomiality. Conjugation on this quotient factors through $\mathrm{SL}_m(3)$, whose nontrivial cross-characteristic representations have dimension at least $3^{m-1}-1$ by the first-row transvection characters. Thus the action is trivial. The Frattini automorphism kernel is an $\ell$-group, so perfectness gives centrality on all vertices. Triviality of the Schur multiplier of $\mathrm{SL}_m(3)$ in this range removes the central prime-to-three kernel after quotienting the normal three-part. The cited proof gives the details and references.

Lift the determinant-one diagonal $D$ to a complement $D'$ in its preimage by Schur–Zassenhaus. Coordinate permutations are realized on it by lifting signed permutations and conjugating complements by $K$. Characters of $D'$ are subsets modulo complementation. On every vertex each weight has a unique representative $S$ of size less than $\lceil m/3\rceil$. Indeed larger minimal supports force a permutation orbit of at least the forbidden width, also for a half-size support where the central binomial coefficient is divided by two. Let the full diagonal act on each weight space by the product indexed by its sparse representative. This preserves each tensor. Any nonzero weight component of a relation requires the symmetric difference of its supports to be empty or full, and three supports of the allowed sizes cannot cover all positions. The extended action is the natural one on $V$.

### Why every extra sign survives

Fix a tested vertex $Z$. We prove that every nonempty weight $S$ has even multiplicity. Choose $i\in S$ and $j\notin S$. The subdiagonal $D_0\subset D$ on which entries $i,j$ agree identifies exactly two characters above the restriction of $S$, namely $S$ and $S'$ obtained by swapping $i,j$. The corresponding space $U=Z_S\oplus Z_{S'}$ has dimension $2b$ where both multiplicities are $b$. Every named form pairs distinct $D'$-weights to zero, since these characters are self-inverse.

On the two positions take the quaternion group $Q$ generated by
$$
 I_1=\begin{pmatrix}0&1\\-1&0\end{pmatrix},
 \qquad I_2=\begin{pmatrix}1&1\\1&-1\end{pmatrix}.
$$
They square to $-I$ and anticommute. All of $D$ normalizes $Q$. Indeed the separating diagonal $d_0=\operatorname{diag}(1,-1)$ sends $I_1$ to $-I_1$ and $I_2$ to $I_1I_2$ by conjugation. Thus $DQ$ is a two-group. In its preimage choose a complement to $K$ and conjugate it by $K$ so its copy of $D$ is the previously chosen $D'$. This simultaneous lift is important. The lifted $Q$ centralizes the lifted $D_0$ and preserves $U$. Its central involution lies in $D'$ and acts by $-I$ on $U$.

Consequently $U=N\otimes M$ as a quaternion module, where $N=k^2$ is the displayed natural module and $\dim M=b$. Indeed the quotient of the group algebra imposing that the central involution act as $-1$ has dimension at most four and the four displayed products $I,I_1,I_2,I_1I_2$ span $M_2(k)$. Choose $d\in D$ restricting to $d_0$ on $i,j$, adjusting one further coordinate for determinant. Its lift acts on $U$ as $d_0\otimes T$ for an involution $T$ on $M$, since removing $d_0$ leaves a map commuting with the full matrix algebra on $N$.

Every $Q$-invariant bilinear form on $U$ is $J\otimes C$ for the alternating area form $J$ on $N$ and an arbitrary bilinear form $C$ on $M$. Indeed $J$ identifies $N$ with its dual and the commuting algebra on $N$ is scalar. Since $d_0^tJd_0=-J$, invariance under the lifted $d$ gives
$$
                            T^t C T=-C .
$$
All $C$ therefore vanish on each of the two eigenspaces of $T$ paired with itself. If $b$ is odd these eigenspaces have unequal dimensions. In each $d$-eigenspace of $U$ the two corresponding pieces still have these same dimensions, since $d_0$ has two eigenlines. Every restricted form has zero diagonal blocks in this splitting. The two $d$-eigenspaces here are exactly $Z_S$ and $Z_{S'}$.

Thus for odd $b$ every size-$a$ amplification loses at least $a$ dimensions on $Z_S$ by the rectangular off-diagonal blocks. The same holds on all weights in its permutation orbit, and their losses add by weight orthogonality. It follows that $c(\mathcal B_Z)\ge\binom m{|S|}\ge m$, contradicting the hypothesis. This argument works for nonsymmetric forms as well.

The full diagonal therefore has positive determinant on every tested vertex. The empty weight always contributes one. All extra constraints survive, including products. The full diagonal and $\mathrm{SL}(V)$ generate $\mathrm{GL}(V)$, proving Theorem 2. The same proof allows a family moving through a label vertex of dimension less than $m$ when its components are indexed by that vertex.

Indeed any proper normal subgroup of $E$ maps into the center of $\mathrm{SL}_m(3)$ by minimality and projective simplicity. A nontrivial label image of $E$ would therefore have order at least $|\mathrm{PSL}_m(3)|>|\mathrm{GL}_{m-1}(3)|$, impossible. This proves the moving-label assertion without a choice of intertwiner.

## 6. An adaptive hierarchy for hidden reflections

Here the input is a hidden group on $k^d$, either trivial or generated by an unknown reflection. The procedure sees the dimension and can query pairs of diagrams of width at most $W\ge d$ with at most $b\ge1$ distinguished copies of $k^d$. Each distinguished map must independently belong to the hidden group. The query asks existence of a comparison. Permit all the extra sign constraints of Theorem 2 with a common corank budget $0\le R<d$ and fixed named families. This includes arbitrary simultaneous $O_R$ and $L_R$ tests. There is no bound on the number of auxiliary vertices or sign conditions.

**Theorem 3.** Deciding existence of a negative element with worst-case success probability at least $2/3$ takes at least
$$
             \Omega\left(\frac{3^d}{bd(W^3+3^R)}\right)
$$
queries. There is a deterministic upper bound $O(3^{d-R})$ using one distinguished copy per query.

**Proof.** We give the changes to [the hidden-reflection proof, Section 2](../HiddenFlagsAndTensorOrientation/circuits.md). Removing only the hidden membership condition from a query gives an empty projection or a coset of an automorphism projection with all homogeneous product signs imposed. Intersecting two such groups is realized by separate auxiliary data sharing the distinguished copies. Conjugating a group just changes the bases there. Both operations preserve all corank bounds. Subquotients, flags and identifications of graded factors still use ordinary linear arrows of the same width.

For a query missing the identity tuple, retain one accepted tuple of identities and copies of $h$ for each hitting reflection $h$. Refine flags in the $b$ coordinates to composition series of the generated actions. A reflection is active on exactly one constituent of a coordinate where it occurs. For a constituent of dimension $m$ call it bad if any of the following holds.

* $m$ is below the fixed group-theoretic thresholds or $m\le R$.
* $W\ge\binom m{\lceil m/3\rceil}$.
* The irreducible group generated there by reflections fails to contain $\mathrm{SL}_m(3)$.

For each bad constituent the number of tuples active there is $O((W^3+3^R)3^d)$. Each induced reflection has at most $3^{d-m}$ lifts preserving the flag, by lifting the negative vector and its functional. In the third case use the cited irreducible reflection bound $3^{m+1}$. In the other cases use $3^{2m}$ and $3^m=O(W^3+3^R)$, the width estimate following by choosing one element per disjoint triple in the binomial coefficient. Remove all tuples active there and refine again. Those graded dimensions thereafter have trivial action, allowing at most $bd$ removals.

The argument excluding a nonempty remainder is unchanged with Theorem 2. In detail, choose a remaining tuple $x$ and write the test projection as $xH$. Intersect $H$ with $xHx^{-1}$ and all flag stabilizers to obtain $K$. Then $x$ normalizes $K$, lies outside it, and $K$ contains every product $xy$ of $x$ with a remaining tuple, since $yx=(xy)^{-1}$. Thus $K$ contains the derived group of the tuple group. The linked-factor argument in the cited proof uses only this containment and the identical copies of each reflection. It gives classes of isomorphic active constituents with intertwiners, and lifts in $K$ of every simultaneous special linear motion on any one class fixing the other graded factors. Pin the latter factors and impose those intertwiners. Theorem 2 applies since each active dimension exceeds $R$ and passes the width test. Upgrading each class gives a product in $K$ agreeing with $x$ on every graded factor. Dividing it out leaves an odd-order unitriangular tuple in the nonidentity coset of an index-two subgroup, impossible.

There are $(3^d-1)3^{d-1}/2$ reflections. Along the transcript for the trivial group, a positive query never changes answer and a negative query detects at most $O(bd(W^3+3^R)3^d)$ reflections. Give the trivial group probability one half and otherwise use a uniform reflection. A union bound on deviations for fixed random coins followed by averaging proves the lower bound.

For $R\ge1$ choose an $(R-1)$-space and take the inverse images of all lines in its quotient. These $(3^{d-R+1}-1)/2$ spaces of dimension $R$ cover every line. Test each space for preservation and negative determinant on it, using its zero form. A reflection passes exactly when its negative line lies in that space. For $R=0$ test each line by prescribing the negative of a generator as its image. This proves the upper bound. $\square$

For $d=\lceil(\log_2 N)^2\rceil$ and $b,W$ polynomial in $N$, a gap $d-R=\omega(\log N)$ forces superpolynomially many queries. If $d-R=O(\log N)$ the covering argument uses only polynomially many. In particular an unrestricted number of nonsingular special orthogonal constraints per query still leaves the first obstruction. This is a result about hidden groups. It gives no separation for reductions that read explicit input diagrams, which may expose precisely the forms or subquotients used in Sections 1–4.
