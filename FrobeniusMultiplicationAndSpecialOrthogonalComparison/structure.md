# A square-zero radical and one matrix factor

Work over $k=\mathbb F_3$. A multiplication tensor is the bilinear map of a finite-dimensional unital associative algebra $A$ presented by its structure constants. The comparison maps are independent. Write
$$
                         T(xy)=R(x)S(y)
$$
with an isometry condition on $R$ for a supplied nonsingular symmetric form and, when requested, a positive determinant there. The metric need not be invariant for the multiplication. Additional named bilinear forms on individual maps can be retained in the algorithm below. Ordinary TI denotes three-tensor isomorphism with no group restrictions. All time bounds are deterministic.

**Theorem 1.** The following statements hold.

1. On split basic algebras with square-zero radical, ordinary TI decisions suffice in polynomial time for feasibility, witness construction and exact comparison counts with any joint determinant signs on $R,S,T$.
2. More generally, let $J^3=0$ and
$$
                      A/J=\prod_i M_{d_i}(\mathbb F_{3^{e_i}}).
$$
Put $b=\max_i d_i e_i$. For primitive diagonal matrix idempotents $p_i$ of the quotient, now indexing each diagonal position separately, put $U=J/J^2$ and $K=J^2$. Let $s$ be the largest ternary slice rank of the local multiplication tables
$$
        (p_i U p_j)\times(p_j U p_l)\longrightarrow p_i K p_l
$$
as trilinear forms with third argument the dual of the output. Take zero for an empty list of nonzero tables. The same conclusions hold in $3^{O(b+s)}\operatorname{poly}(N)$ time with ordinary TI decisions, for explicit length $N$. No decompositions, ranks, generators or quotient maps have to be supplied. The costs use the maximum local rank even for an unbounded number of products.
3. If a single matrix degree is allowed to grow, the square-zero problem already has the full power of special orthogonal TI by polynomial-time many-one reductions. One factor $M_n(k)$ with $n$ even and scalar factors suffice. The radical is off the diagonal, every product of two radical elements is zero, and the first metric can be the identity in even dimension. There is an explicit number of lifts common to all original comparisons of a given input format. The determinant is preserved.

These are reductions. No strict complexity threshold is asserted. In particular part 3 does not resolve whether the problem in part 1 can capture all of part 3.

## 1. A simultaneous comparison lemma

We first give the extension of the [single trilinear calculation](../SpecialLinearTensorTransport/README.md) used here. This also specifies which older rank bounds enter the proof. The previously known single-table bounds are stated in that work, including the algorithm at fixed quotient maps and the two slice-rank bounds. See also [the treatment in characteristic two](https://hexagonmath.org/pdf/2612.01549v1#page=63) for the related small-rank method.

Use any number of named vector spaces $V_i$, and any number of scalar-valued forms of orders one to three on them. Spaces may recur. Dual vertices can be included using their evaluation pairings. Fix subspaces $H_i$, corresponding target subspaces and prescribed invertible maps between the quotients. Assume only that every trilinear form vanishes on the product of its three indicated $H_i$ on both sides. There is no vanishing requirement on the bilinear forms.

**Lemma.** In polynomial time without an oracle one can decide existence, construct a comparison with prescribed joint product signs when feasible and count all such comparisons. The same maps on repeated spaces are used throughout.

**Proof.** Choose complements so the matched quotients $Q_i$ have identity maps. The unknown maps are
$$
                (h,q)\longmapsto (X_i h+c_i q,q).
$$
Use the frame determinants of these choices when returning signs. Expand the forms by their individual positions. Entries with two hidden arguments in $H$ are named bilinear forms, one for each remaining quotient coordinate if present. Write their matrices as maps $M:H_j\to H_i^*$, including the transposes with the legs exchanged. Entries with exactly one hidden argument are lists $\ell$ of covectors with all remaining quotient coordinates fixed at basis vectors. For shifts $c=(c_i)$ write $D c$ for the change in these lists under the substitution $(h,q)\mapsto(h+c_iq,q)$ in the source forms. It is linear, since at most two hidden positions can contribute. Every ordered position is expanded even when variables are repeated.

To preserve every entry with at least one hidden argument we need exactly
$$
             Y_i M=M' X_j,\qquad
             Y\ell=\ell'+D' c,\qquad Y_i=X_i^{-t},
$$
where primes denote the target, and $Y$ acts on the lists on their respective dual spaces. For instance the one-hidden equation follows by putting $X_i h$ into the target and moving $X_i$ across to the source covector. Every summand of $D$ is a two-hidden contraction, so $Y D=D' X$ on shifts whenever the first equations hold.

Consider linear morphisms from one object to another consisting of blocks $X_i,Y_i$ and a scalar $\lambda$, with
$$
                 Y_i M=M' X_j,\qquad
                 Y\ell-\lambda\ell'\in\operatorname{im}D'.
$$
They compose by the preceding intertwining identity. Require also that the adjoint morphism with blocks $Y_i^t,X_i^t,\lambda$ satisfy the reverse equations. This still gives linear spaces closed under composition and now under adjoint. On the direct sum of the two objects their four block spaces therefore form an explicit unital algebra with involution. The two object projections $p,p'$ are self-adjoint. Maps $v=p'vp$ with $v^*v=p$, $vv^*=p'$ are precisely the desired comparisons on the hidden spaces after choosing the scalar one. Indeed an isometric morphism has inverse its adjoint, and the affine list equation also reverses by $Y D=D' X$. Its scalar is $\pm1$ and negation can normalize it. All compatible shifts are obtained by solving the linear list equation.

Here are details of the algebra operations and the last correction. Compute the radical and matrix quotient by [Rónyai's algorithm as stated by Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18), deterministic in fixed characteristic. Adjoint permutes the quotient factors. On an exchanged pair choose a matrix identification on one side and its inverse adjoint on the other. On a fixed matrix factor the involution is adjoint to a nonsingular symmetric, alternating or Hermitian form. Indeed composing it with transpose and the center automorphism gives an inner automorphism by transport of matrix units. Solve the adjoint equations for the form, unique up to a field scalar, and normalize the Hermitian case by adding its conjugate transpose after a scalar change if needed. The two projections give perpendicular nondegenerate summands in these fixed factors. Check isometry of their restrictions and construct the match by orthogonalization or hyperbolic splitting. For symmetric forms use dimension and square class. Over $\mathbb F_{3^e}$ two nonsquare entries can be normalized to a pair of squares since every nonzero scalar is a sum of two squares. When $-1$ is a square use the split product, and otherwise a nonsquare is $-1$ times a square and $-1=1+1$. For Hermitian diagonal normalization use the surjective quadratic norm. A nonsquare in the extension has nonsquare norm, so this requires only square roots and a nonsquare. Start at $-1$ and take square roots until reaching a nonsquare, doubling the two-power order at every step. Square roots of a nonzero square $a$ can be found by splitting $t^2-a$. In that split algebra find a nonscalar element fixed by cubing by ternary linear equations and separate its distinct ternary values by greatest common divisors.

Lift the resulting partial isometry to its corner by linear algebra. The two composites with its adjoint are identities modulo the radical. To correct the source composite $v^*v$, multiply $v$ on the right by an inverse square root which is a power of $v^*v$, since this composite has odd order in the source corner. A power of three at least the nilpotence index kills its unipotent part. The other composite is then an invertible idempotent in the target corner, hence the identity. This also proves surjectivity of isometric reduction on a single object.

Let $E$ be the source endomorphism algebra with involution, $I$ its radical and $G$ its unitary group, meaning $v^*v=1$. Let $G_1$ fix the scalar line. The group $P$ preserving all entries with a hidden argument maps onto $G_1$ with kernel the shifts in $\ker D$. In particular
$$
          |P|=3^{\dim\ker D}\,|G|/2 .
$$
Negation on all blocks before choosing shifts proves the factor two, even for an unused scalar line. The kernel of $G\to U(E/I)$ has order $3^{\dim I^-}$ where $I^-=\{x\in I:x^*=-x\}$, by the Cayley bijection $x\mapsto(1+x)(1-x)^{-1}$. A generating list is obtained this way from bases of the skew parts of the successive powers $I^j$. Indeed modulo the next power the increment is $2x$, and descending through the powers removes every increment. The order of the quotient group is the product of the general linear, symplectic, orthogonal and unitary orders on the involution orbits, as calculated in [the order formulas in Sections 8 and 9](../CoupledClassicalActionsAndMovingAlternatingForms/algebra.md).

The remaining coefficients on quotient arguments alone are elements of a ternary vector space $C$. For an element of $P$ the change in the source table belongs to $C$. The resulting map $\partial:P\to C$ is a group homomorphism to the additive group because every permitted substitution acts trivially on tables supported on the quotients. Thus the full kernel has order $|P|/|\partial P|$. A cross comparison of the truncated tables has a discrepancy in $C$ removable precisely when it belongs to $\partial P$, by precomposition. The joint determinant sign map has image a binary vector space. The joint image of this map and $\partial$ is the product of their images, by taking third and fourth powers respectively. In particular one can correct the discrepancy and the signs independently.

For clarity, polynomially many elements suffice to obtain these two images and realize every correction. Use bases of $\ker D$ as shifts. Lift the preceding radical generators and the following quotient elements through the algebra, normalize the scalar by multiplying all blocks by its sign, and choose shifts by the list equation. Scalar normalization is a group homomorphism $G\to G_1$. After factoring out the images already obtained from shifts and radical elements, each required abelian image factors through $U(E/I)$. The following lists cover the two images.

* Each $H_i$ and the scalar line are modules of $E$. Determinants on them multiply along a composition series. On a simple module the determinant is the field norm of the natural determinant. For general linear factors take a diagonal matrix with one nonsquare. On orthogonal factors take a reflection. The other two types have trivial ternary determinant, by the symplectic determinant identity and the Hermitian norm-one identity. Thus these lists suffice for every binary sign image, including after scalar normalization.
* For the additive image general linear groups contribute nothing. Elementary additions are conjugate to their inverses by a diagonal sign, and diagonal orders are prime to three. Orthogonal groups are generated by reflections, by matching a nonsingular basis vector using the difference or sum of vectors of equal norm and then inducting. Unitary groups are generated by transformations scaling a nonsingular line by a norm-one scalar and fixing its complement. To see this, given $x,y$ of the same nonzero norm, replace $y$ by $\zeta y$ for a norm-one $\zeta$ so $x-\zeta y$ is nonsingular. At most two values are excluded by the norm equation after multiplying by $\zeta$, and the norm-one group has size at least four. The perpendicular components of the two vectors now agree. Their components along the line have equal nonzero norm and can be matched by scaling. Undo the scaling on $y$ and induct. These generators have order prime to three.
* In a symplectic factor choose one nonzero direction and transvections along it for a ternary basis of field parameters. They suffice for every abelian image since all nonzero directions are conjugate for fixed parameter, parameters add, and transvections generate. For generation, match two nonzero vectors of nonzero pairing by a transvection along their difference, using an intermediate vector pairing nontrivially with both otherwise. Once one vector is fixed, match its two possible partners in a hyperbolic pair using their difference, first shifting one along the fixed vector if their mutual pairing is zero. Induct on the perpendicular complement.

Use linear algebra on the resulting images, composing the lifted substitutions to realize the required sums. Every attainable sign tuple has the same count by the group coset formula. This proves the lemma including witnesses and counts. $\square$

## 2. Many small tables and one large multiplication tensor

As a first consequence, for any list of trilinear constraints with auxiliary linear and bilinear data, the lemma gives an oracle-free bound $3^{O(r^2)}\operatorname{poly}(N)$ for the sum $r$ of the individual slice ranks. One can also use the **maximum** individual slice rank $s$ in the bound $3^{O(s)}\operatorname{poly}(N)$ with ordinary TI decisions. Both bounds allow repeated variables, simultaneous determinants, counts and witnesses.

Here are two ways to find the relevant spaces. Slice rank is the least sum of codimensions of three subspaces on whose product the trilinear table is zero. Equivalently choose subspaces $L_i$ of the three duals such that the image of the tensor modulo all three subspaces vanishes. Indeed expand in adapted bases, assigning every nonzero term to a leg with a chosen linear factor.

For the first bound we record an elementary alternative to the [general enumeration argument](../SpecialLinearTensorTransport/OneRound.md). To list all minimum triples of total dimension $r_0$ for a table, branch recursively with remaining budget $t$ starting at $r_0$. If all flattening ranks are at most $t$, enumerate all triples in the three supports and check them. Minimum triples lie in those supports. In fact their intersections with the supports still work, by restricting the three quotient maps to the supports. Otherwise choose $t+1$ independent slices in one mode. Some nonzero linear combination comes from an argument annihilating the chosen $L_i$ in that mode. Its matrix has rank at most $t$, and its two supports cannot both have zero intersection with the corresponding two remaining subspaces, since its image modulo them vanishes. Try all nonzero combinations of rank at most $t$ and branch on every nonzero vector in either of their two supports. In that branch quotient the corresponding dual by the selected vector and decrease $t$ by one. A correct choice leaves a minimum triple downstairs, since a smaller solution would lift by adjoining the selected vector. Take inverse images on lifting and remove duplicates. Budget zero requires the zero table. Trying increasing budgets finds the minimum, and the recursion costs $3^{O(r_0^2)}\operatorname{poly}(N)$ since each level costs at most $3^{2t+O(1)}$ children. For each table fix just one source triple and try every possible target triple and every quotient map. Combine the quotient prescriptions on each shared vertex by mapping it to the direct sum of its quotients. The prescribed direct sum map must identify the two images there. If it does, it prescribes the map modulo the intersection of the kernels. The lemma applies on these intersections. The branches are disjoint because a comparison determines all images of the chosen source triples and the quotient maps. Summing counts therefore introduces no multiplicity. This gives the first bound.

For the second bound use [the paired frequent-value lists](../SpecialLinearTensorTransport/Heavy.md) with [the one-round spanning argument](../SpecialLinearTensorTransport/OneRound.md) independently on each table. We recall the guarantees. At trial bound $s$, in each dual one constructs lists of $3^{O(s)}$ covectors transported exactly by every comparison, using the same cutoffs on both inputs. If the rank is at most $s$, their common kernels form a vanishing triple. Indeed for a maximal vanishing triple of total codimension at most $s$, the contractions on any two of its spaces span the annihilator of the third by maximality. The contractions with global probability at least $3^{-s}/4$ suffice, since any nonzero linear test on those values succeeds on at least $1/4$ of the rectangle, whose possible outputs number at most three to the codimension of the third space. The cited construction approximates every single output frequency to accuracy $\epsilon=(3^{-s}/4)^2/256$ by independent small-bias sets in the two input spaces. Fourier inversion gives the pointwise error bound. A common threshold in $[3^{-s}/8,3^{-s}/4]$ with distance greater than $2\epsilon$ from all empirical frequencies on both sides gives exact transport. Lists are used only after checking vanishing directly. Increase $s$ if needed.

On each vertex combine these lists in its dual. Ordinary TI can test a prescribed image of any selected list member by the [packing of named data](../HiddenFlagsAndTensorOrientation/algebra.md). Choose a basis from the union of the lists and recover its images successively by trying all possible images from the respective target lists. This gives one feasible joint quotient tuple or detects emptiness. Repeat on source self-comparisons with the same source lists. At each next basis mark try all images with previous marks fixed to identity, and complete every feasible choice greedily. These transversals generate the projected group, and the product of the numbers of distinct feasible next images is its order. The same procedure works for a sequence of quotient projections, first solving one and then working on the kernel with its maps fixed to identity. For each earlier generator and each cross comparison one completes the later projections by feasible choices. This requires polynomially many completions for a bounded number of stages.

Apply the lemma over the projected identity, each projected generator and one cross tuple. One lift of each generator and the kernel generate the full source group. Hence multiply the projected order by the count over the identity to obtain the total, and use the lifted signs and kernel signs to recover the sign space. In particular an actual signed comparison is obtained by composing lifts, even for many simultaneous sign requests. Divide by the cardinality of the sign image for each attainable sign tuple. This proves the second bound. There is no branching over the product of the lists.

### Application to the radical

An ordinary comparison of multiplication tables has the unique description
$$
         R=a\phi,\qquad S=\phi b',\qquad T=a\phi b'
$$
where $a=R(1), b'=S(1)$ are target units acting by multiplication on the indicated side and $\phi$ is a unital algebra isomorphism. Indeed $T(x)=R(x)b'=aS(x)$ implies invertibility of the two multiplication operators, and substitution proves the assertion for $a^{-1}T(x)(b')^{-1}$. Consequently the radical and all its powers are transported under all three maps. They and the explicit semisimple quotient are computed by the algebra algorithm in Section 1 applied to the left regular action. For ordinary TI tests we can retain the metric, the radical spaces and any pins on subquotients by the same named-data packing.

First recover the joint quotient action of $R,S,T$ on $A/J$. In the direct product of matrix factors take all elements supported in one factor of rank one over its center. The lists span over $k$ and have total size at most $3^{2b}$ times the number of factors, by writing a rank-one matrix as a column times a row. Every quotient map transports the list since algebra isomorphisms permute the factors by semilinear conjugation and the two unit multiplications are invertible on each side. The sequential basis procedure therefore applies. Reject ordinary infeasibility first, so source and target quotient sizes agree.

In each selected quotient comparison case the induced maps on $U$ and $K$ still have to be learned only in part. Both spaces are quotient bimodules since $J^3=0$. Use three systems of target primitive idempotents obtained from source matrix idempotents by
$$
    p_i^L=\bar a\bar\phi(p_i)\bar a^{-1},\qquad
    p_i^M=\bar\phi(p_i),\qquad
    p_i^R=\bar b'^{-1}\bar\phi(p_i)\bar b' ,
$$
where bars are quotient data already recovered. Thus the first input components $p_i U p_j$ go to $p_i^L U' p_j^M$, the second to the components indexed by $M,R$, and outputs to those indexed by $L,R$. In particular every local table goes to its matched target table under the actual maps. This is independent of radical parts of the two units or of idempotent lifts. The parameter $s$ is independent of the primitive matrix frames since changes of such frames act by units in the left, middle and right positions, and the two middle changes cancel in multiplication.

Construct the frequent-value lists separately on each local table in these frames. For the source kernel of the semisimple action all the components have fixed labels. For each selected match, use the lists on its two matched sides and the same procedure to prescribe quotient maps.

For the identity kernel use only the source frames and lists. For each generator or cross case use its own matched frames and paired cutoffs. **Apply the subsequent count and search within that case.** Specifically the kernel of the semisimple projection is the same source group for every feasible first-stage tuple. In one case complete one feasible source-to-target match on the local lists. On source self-comparisons with semisimple identity use the source lists of that case. They are transported by every such self-comparison. Use their stabilizer chain and the terminal lemma to obtain the kernel order, its signs and their witnesses. For a generator case one only needs one complete lift, and the cross case likewise. The kernel order and signs from the identity case suffice. This two-stage argument does not need lists or cutoffs common to different first-stage cases.

To describe the terminal lemma precisely, let $L_1,L_2\le U$ be the respective direct sums of the common kernels of all local input lists on each input component. On each output component of $K$ take the span of the listed vectors from the dual of the third argument, and let $D\le K$ be their direct sum. The local vanishing conditions imply
$$
                            L_1 L_2\subseteq D
$$
under the induced multiplication. For the two input modes take $H_1,H_2$ to be the inverse images of $L_1,L_2$ in $J$. For the third mode, namely $A^*$ with map $T^{-t}$, take $H_3=D^\perp$. Then the multiplication trilinear form vanishes on this product. The third quotient map is known from $T|_D$. For the first two quotients we know the maps on $J/H_i$ and $A/J$. To complete the maps on $A/H_i$ in adapted bases only a rectangular block remains. Prescribe it one column at a time, one coordinate at a time, by testing the column modulo the unused coordinate directions of $J/H_i$. Those directions are matched by the known map on that layer. The identity-kernel stabilizer chain uses at most three possible values for each next coordinate, since these residual maps act by translations of the block. This finishes all quotient prescriptions with polynomial overhead. For the identity case the local and residual transversals give the order and generators on these final quotients. All markings used here concern the prescribed quotients or are consequences of the original equations, so the terminal lemma introduces no extra comparisons.

This proves parts 1 and 2. In particular a split basic square-zero algebra has $b=1$, $K=0$ and $s=0$ regardless of the number and sizes of radical components or of the metric. For split basic cube-zero algebras the conclusion covers all systems where at least one leg in each nonzero local product has logarithmic dimension, with the small leg allowed to differ at each product. It also covers local products of low slice rank with all three legs large.

## 3. One large matrix block suffices for hardness

Here is a converse construction from a special orthogonal diagram. Its starting point is [the multiplication-tensor formulation, Section 10](../CoupledClassicalActionsAndMovingAlternatingForms/structure.md). We replace all nonzero products inside the radical by a single matrix action on several modules.

Write all old equations as bilinear arrows $f:V_i\times V_j\to V_l$ using a scalar vertex with ordinary scalar multiplication, which forces its map to be one. Linear maps, pins and forms can then be included by the usual scalar arguments. Keep the designated nonsingular symmetric space $X$ with its metric $B_X$. We may take $X$ even-dimensional by adjoining a fixed orthogonal unit line with named inclusion and retaining the original summand. Add unused pinned lines if needed so
$$
                 W=k\oplus\bigoplus_i V_i,\qquad n=\dim W
$$
has positive even dimension at least two. Every addition has a unique lift and leaves the measured sign unchanged. Write $\epsilon$ for the first projection of $W$ and $\pi_i$ for the others. Use the same form matrix for $X$ on both sides after determinant-one coordinate changes. As in the multiplication-tensor formulation, unequal determinant classes can be rejected in advance.

Set $E=M_n(k)\times k^m$ and $A=E\oplus J$ with $J^2=0$. Use the ordinary split extension product, so an $E$-bimodule specifies the whole multiplication. An arrow $i\to j$ means a separate summand of the radical between the indicated simple factors. Use at most one arrow for each ordered pair. An arrow between two scalar vertices is an arbitrary vector space. An arrow from the matrix factor to a scalar vertex is $W\otimes D$, with matrix action on $W$ alone. All matrix arrows use separate fresh scalar endpoints. All scalar arrows below initially use fresh disjoint endpoints. We distinguish the endpoints intrinsically by padding at the end.

Make the following **primary** arrows.

* One matrix arrow $U=W$ of multiplicity one, and one matrix arrow $Z_f=W\otimes V_j$ for each old equation $f:V_i\times V_j\to V_l$.
* Scalar arrows $L=k$, $F_i=V_i$, $C_i=V_i^*$ and, for every such equation, a further scalar arrow $C_f=V_j^*$.

For each primary arrow add a separate scalar arrow of its dual dimension and pair it perfectly with that primary arrow by evaluation. Add one more scalar arrow $X_0=X$ without a dual partner, with its metric $B_X$.

On top of these pairings include the following symmetric cross terms, given by the stated pairing and its transpose. There are no other terms among these arrows.

| Pair of arrows | Pairing |
|---|---|
| $U,L$ | $\epsilon(u)t$ |
| $U,C_i$ | $c(\pi_i u)$ |
| $F_i,C_i$ | $c(v)$ |
| $F_j,C_f$ | $c(v)$ |
| $Z_f,C_f$ | $c((\epsilon\otimes 1)z)$ |
| $Z_f,C_l$ | $c(f((\pi_i\otimes 1)z))$, using the linearization of $f$ |
| $X_0,C_X$ | $c(x)$ |

Even for $j=l$ the two partners of $Z_f$ are separate arrows. These terms prescribe an equation individually once the arrows are distinguished. The metric is nonsingular. Testing a radical vector of the metric on the dual partners kills every primary component. Testing next on $X_0$ kills that component, then the primary spaces kill their partners. In the order primary, partners, $X_0$ the Gram determinant is $(-1)^a\det B_X$ for total primary dimension $a$, by expansion along the partner rows.

Add two new scalar sinks $s_1,s_2$ and use $s_1$ as the endpoint of the arrow $L$ instead of a fresh endpoint. For each scalar vertex other than these sinks add two new scalar arrows from it into the two sinks, paired perfectly with each other. At the source of $L$ this would repeat an ordered pair, so omit both padding arrows there. Its outgoing dimension is one. Number the remaining nonsink scalar vertices from one and choose the common dimension of their two padding arrows to be $P_i=i(1+\dim J_{\rm initial})$, using the dimension before padding. All their outgoing dimensions are distinct and greater than one. The sinks have outgoing dimension zero and their incoming dimensions differ by one. These dimensions are intrinsic in the radical bimodule of the quotient. The matrix factor is unique. Consequently any algebra isomorphism preserves all the indicated central quotient labels, and any isotopy preserves every indicated radical arrow. Add one extra scalar vertex before padding if needed so the total number $m$ of scalar factors is even. Every new dimension is polynomial.

Make $E$ perpendicular to $J$. Put the form $\operatorname{tr}(xy)$ on the matrix factor and use a separate star on the scalar vertices. Its leaf diagonals are one, leaf cross terms zero, all center-to-leaf terms one and the center diagonal is the number of leaves plus $\xi$, where $\xi=\pm1$. Its determinant is $\xi$. The total dimension is even, and the freedom in $\xi$ makes the determinant of the whole metric a square, with the same choice on both sides. Change to the identity metric by determinant-one basis changes. The algebra need have no distinguished coordinates in the final input.

### Verification and exact lifts

Consider an isometric first map $R=a\phi$. Since $R$ preserves the radical it also preserves $E=J^\perp$. In particular $a=R(1)$ belongs to $E$, hence $\phi$ also preserves $E$. On scalar factors $\phi$ fixes the matched coordinates and $R$ is a common sign $\alpha$ by the connected star. On the matrix factor $\phi$ is conjugation by some $P$ by transport of matrix units. Write $a_0$ for the matrix component of $a$. Invariance of the trace pairing gives
$$
                        \operatorname{tr}(a_0 x a_0 y)=\operatorname{tr}(xy)
$$
for all matrices, so $a_0 x a_0=x$ by nondegeneracy. Thus $a_0^2=1$ and $a_0$ commutes with all matrices, giving $a_0=\pm I$. The determinant of $R$ on $E$ is one because $n$ and $m$ are even and conjugation has determinant one.

On each matrix arrow the map $R$ is $P$ tensored with an arbitrary invertible multiplicity map. Indeed after undoing the scalar and the conjugating matrix, intertwining with the matrix units forces this description. In particular writing $U_0$ for the actual map on $U$, the map on $Z_f$ is $U_0\otimes D_f$ for a unique $D_f$. On each scalar arrow an arbitrary invertible map is allowed by the multiplication.

Let the action on $L$ be $\delta=\pm1$, and denote the action on $F_i$ by $A_i$. The metric equations on the first four rows force
$$
       U_0=\operatorname{diag}(\delta,A_1,\ldots,A_t),\qquad
       R_{C_i}=A_i^{-t},\qquad R_{C_f}=A_j^{-t}.
$$
Here $t$ is the number of original variables after adding the prescribed vertices. Set $g_i=\delta A_i$. The fifth row forces $\delta D_f=A_j$, so $D_f=g_j$. The sixth now gives exactly
$$
                       f'(g_i v,g_j w)=g_l f(v,w).
$$
The last row forces $R_{X_0}=A_X$ and its metric requires $g_X$ to be isometric. All paired primary determinants and all padding determinants cancel. Thus
$$
                         \det R=\det A_X=\det g_X
$$
by even dimension of $X$. In particular scalar multiplication in the input diagram is genuinely imposed on the $g_i$.

Conversely each old comparison gives such maps for either $\delta$. The map $U_0$ fixes the required matrix conjugation uniquely, since $P$ must be proportional to $U_0$. Choose the two signs on the scalar and matrix parts of $a$ independently. The indicated radical maps give an algebra isomorphism $\phi=a^{-1}R$ because they respect the bimodule, and there are no radical products. Dual partners are forced, the padding pairs admit one free general linear map each and the right multiplier $b'$ is arbitrary. All choices are recovered from an isotopy. In particular the exact lift number is
$$
          8\, |A_{\rm target}^\times|
                   \prod_i |\mathrm{GL}_{P_i}(3)|,\qquad
          |A_{\rm target}^\times|=3^{\dim J}2^m|\mathrm{GL}_n(3)|.
$$
The displayed factor applies to the original diagram after the unique-lift preprocessing. For rejection at a metric mismatch one can take the same fixed algebra with a matrix factor of degree two on both sides and nonisomorphic square-zero scalar bimodules of equal dimension, for example a single off-diagonal arrow of dimension two versus two successive off-diagonal arrows of dimension one with products zero, on the same four scalar factors. Give both inputs the identity metric. The pair has even dimension and different outgoing dimension multisets, so an isotopy is impossible.

In the [witness transfer framework](../UniversalEngineReductions/README.md) the count is therefore recoverable by division and the tested sign is preserved on every lift. The even multiplier does not preserve parity. For the actual transformation on well-matched dimensions, even the abstract algebra depends only on the input format. All equation entries were placed in the metric before changing to orthonormal coordinates. The converse reduction to the unrestricted single-tensor problem merely forgets the algebra promise. This proves part 3.

The two sides of Theorem 1 separate two sources of difficulty. Many unrelated scalar vertices with all radical products zero admit the ordinary-TI reduction for every first metric. With one unbounded simple matrix factor, its left module action on several zero-product arrows can implement every bilinear constraint through the metric. A proof handling that one extra factor without loss would collapse special orthogonal TI to ordinary TI.
