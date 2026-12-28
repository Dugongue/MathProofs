# Joint recovery on linear, orthogonal and symplectic spaces

## 1. Statement

Work over $k=\mathbb F_3$. Comparisons of based diagrams preserve all named vectors, linear and bilinear arrows, inclusions and quotient maps. Ordinary three-tensor isomorphism (TI) decisions suffice for tests with these data by [the packing conventions](../HiddenFlagsAndTensorOrientation/algebra.md) and [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/pdf/2306.03135#page=14). We can pin a vector image, an entire matrix, or the image of a vector modulo an already matched subspace. We may pass to a self-comparison with different source and target pins.

Designate a list of spaces $V_i$ in a source diagram with corresponding target vertices. Each has ambient group $D_i$ equal to $\mathrm{GL}$, or the isometry group of a named nonsingular symmetric or alternating form. Write $G_i$ for the image on $V_i$ of the **actual** source automorphism group. Let
$$
                   \delta=\max_i\nu_3([D_i:G_i]).
$$
An empty maximum is zero. There is no independence hypothesis, and no group generators, invariant subspaces or comparison maps are supplied.

**Theorem 1.** Given a nonnegative integer $d$, one can recognize $\delta\le d$ and, on success, recover the entire simultaneous projected comparison coset in deterministic total cost
$$
                    3^{O(\sqrt{d+1})}\operatorname{poly}(N)
$$
including ordinary TI decisions for explicit input size $N$. Recovery means deciding emptiness or returning one jointly feasible tuple and generators for the joint projected source group. One can then read the affine space of determinant signs, including every correlation. The parameter bound can be capped at the maximum three-valuation of the ambient orders.

Thus a logarithmic-squared bound on the **individual** losses suffices for polynomial time. For example two copies of the same orthogonal action linked by an unknown change of basis can each have zero loss although fixing the first projected map removes all freedom on the second. Testing the maximum is separate from certifying an index for the joint action.

**Theorem 2.** The same recovery conclusion holds in cost $3^{O(b)}\operatorname{poly}(N)$ under the following local promise with integer $b\ge1$. On each general linear vertex take some complete flag and on each formed vertex some complete totally isotropic flag up to Witt index. At every term $E$ let $U_E$ denote the group of shears. In the linear case it is $1+\operatorname{Hom}(V/E,E)$. In either formed case it is the isometry group fixing $E$ pointwise and acting trivially on $E^\perp/E$. Require
$$
                        [U_E:U_E\cap G_i]\le 3^{b^2}.
$$
These flags need neither be known nor invariant. Recognition in Theorem 1 concerns the numerical bound.

Sections 2–3 produce invariant flags and describe their large simple sections. Sections 4–6 give the joint algorithm, including discovery of the identifications of projectively linked actions using only decisions. Section 7 removes the numerical promise. The proof also gives a useful sufficient condition without any index bound, stated in Section 6.

## 2. Passing the hypothesis through the right sections

We use two earlier single-projection results.

* For one linear vertex, [the affine sampling proof, Sections 1–4](../HiddenFlagsAndTensorOrientation/counting.md) recovers a projected comparison and group generators under the local promise. It also shows that an irreducible action in dimension greater than $32b$ contains the special linear group.
* For one formed vertex, [the quadratic sampling proof, Sections 1–5](../SpecialOrthogonalComparisonAndAlternatingForms/algebra.md) gives the same recovery assertion in both form types. For a vector $v$ on a totally isotropic line, the stabilizer action on $v^\perp/kv$ inherits the same bound.

For either type the numerical hypothesis gives the local one for $b=\max(1,\lceil\sqrt d\rceil)$. Indeed a Sylow three-subgroup is contained in an ambient one. The latter preserves a suitable flag and contains each $U_E$ for it. Intersection bounds the index. Linear invariant subquotients inherit the linear hypothesis by intersecting or projecting the flag and restricting the shear groups, as in the first result.

For a formed action and an invariant totally isotropic space $X$, the action on $X^\perp/X$ inherits the formed hypothesis. Successively fixing a basis along the quotient by its lines suffices, since the resulting group is contained in the projected action. We also need the **linear** hypothesis on $X$.

Choose a Witt basis adapted to the hidden isotropic flag $E_j=\langle e_1,\ldots,e_j\rangle$ in which $X$ is spanned by some $e_i$ and some $f_j$ with disjoint index sets. Here each $f_i$ is paired with $e_i$. To see this, start at $e_1$. If $X$ pairs nontrivially with it take $f_1$ in $X$. Otherwise, if $e_1$ lies outside $X$, choose a partner perpendicular to $X$, possible by independence, and make it isotropic by adding a multiple of $e_1$. If $e_1\in X$ any isotropic partner works. In all three cases split off this pair, adjust the other flag vectors by $e_1$ and induct in the perpendicular complement.

Order the selected $e_i$ increasingly and the selected $f_j$ decreasingly. Embed the linear changes on $X$ by the inverse transpose on its partner space and identity elsewhere, using dual bases. Every shear for a prefix in this order belongs to some ambient $U_{E_t}$, with the same $t$ for the whole prefix group. For a cut among the $e_i$ take $t$ the last included index. A source $e_j$ then has $j>t$, and every destination is inside $E_t$. For a cut among the $f_j$ take $t$ the largest remaining index, so all remaining sources are partners of vectors in $E_t$. At the boundary between the two segments either rule applies. To verify membership, an elementary change $v\mapsto v+u$ across the cut makes the opposite change on the partners. In the first case the destination lies in $E_t$ and the partner of the destination lies outside $E_t^\perp$. In the second case the source lies outside $E_t^\perp$ and its partner lies in $E_t$. In both cases the two changes fix $E_t$ and are trivial modulo it on $E_t^\perp$. These elementary changes generate the prefix group. Intersection with the original group now proves the linear bound.

## 3. Large irreducible formed actions

Write $S(V)$ for $\Omega(V)=O(V)'$ in the symmetric case and $\mathrm{Sp}(V)$ in the alternating case. On a nondegenerate subspace we always extend such a group by identity on its perpendicular complement.

**Lemma.** If a formed action is irreducible and its dimension $n>512 b$, the local promise forces $G$ to contain $S(V)$. The same conclusion holds for the projection on an invariant nondegenerate irreducible summand of dimension $n>512b$ in a larger formed action with the local promise.

We use the elementary fact that on a large formed space the two full line groups at a hyperbolic pair generate $S(V)$. In the symmetric case the two groups act transitively on nonzero isotropic vectors by the two-coordinate argument of [Section 6 on orthogonal groups](../SpecialOrthogonalComparisonAndAlternatingForms/algebra.md). Thus their conjugates include every line group, which generate $\Omega$. In the alternating case a line group can change the entire middle component of a vector pairing nontrivially with its line and can also freely change its coefficient along the line by the center. The opposite line group gives the reverse operation. On a nonzero vector in the common perpendicular a shear can first introduce a nonzero pair coefficient by nondegeneracy. Thus we again have transitivity. The centers now supply all symplectic transvections. These generate the symplectic group. For example transvections can match any two nonzero vectors with nonzero pairing using their difference, and otherwise use a vector pairing nontrivially with both. After matching the first vector $e$, match its partner by transvections along vectors perpendicular to $e$, using the difference of the partners if their pairing is nonzero. Otherwise first shift one partner by a nonzero multiple of $e$. Induct on the complement.

### Extracting a large family along a line

First work on the whole space of dimension $n$ without assuming irreducibility. In a Witt basis adapted to the hidden flag take $E=X\oplus Y$ with $X,Y$ the first and second segments of size $m=4b$. Write $W$ for the middle space of dimension $n-4m$ in $E\oplus W\oplus E^*$. The line and higher shear groups use the coordinates of [the quadratic sampling proof](../SpecialOrthogonalComparisonAndAlternatingForms/algebra.md),
$$
 u(A,Z)(x,w,c)=(x-A^*w+(Z-\tfrac12 A^*A)c,\ w+Ac,\ c).
$$
Here $A:E^*\to W$, $c'(A^*w)=B_W(w,Ac')$, and $Z$ is skew in the orthogonal case and symmetric in the symplectic case. The group law adds $A$ and adds $Z$ with correction $(A'{}^* A-A^* A')/2$. Every subgroup is a linear space in these parameters because the correction is half the commutator.

Use the shears $I+P$ on $E$ supported on $Y\to X$, acting contragrediently on $E^*$ and trivially on $W$. They lie in $U_X$, so the available $P$ in $G$ lose at most $b^2$ dimensions. Also restrict $U_E$ to the parameters $(A,0)$ with $A$ zero on $X^*$. These available $A$ lose at most $b^2$ dimensions by linearity of the parameter set, even though this slice need not be a subgroup.

For coordinate $i$ of $Y$ consider the possible $i$th column of $P$ when earlier columns vanish, and the possible $i$th column of $A$ on the dual basis when later columns vanish. By successive kernel dimensions the sum of column deficits on each side is at most $b^2$. At most $b^2/m$ positions have zero first column space and at most $b$ positions have second deficit greater than $b$. Choose one of the other positions. Fix such a $P$ with column $x\ne0$ and vary $A$ with column $w$ in a space of dimension at least $n-4m-b$.

Conjugating $u(A,0)$ by the lifted $I+P$ changes $A$ to $A+F$ where $Fc=c(x)w$, and keeps $Z=0$. Multiply by $u(-A,0)$. The product has parameter $F$ and central term $(F^*A-A^*F)/2$. This central term is supported on $x$ paired with $Y$, since $A$ uses only the dual $Y$ columns. The product is in the line group $U_{kx}$. Indeed it fixes $x$ and induces identity on $x^\perp/kx$, as also follows by setting $c(x)=0$ in the formula. Its translation parameter in $x^\perp/kx$ has component $w$ on $W$.

Consequently if $L_x$ is the space of translation parameters of $G\cap U_{kx}$ in $x^\perp/kx$, then
$$
                              \dim L_x\ge n-17b .
$$
In the alternating case this implies that the full center of the line group is present. The translation space has dimension greater than half the quotient dimension, hence contains two parameters pairing nontrivially, whose commutator generates that center. Thus all lifts of the available translations in the line group are present in either case.

For the summand assertion first remove hyperbolic pairs in its invariant perpendicular complement by the point stabilization and quotient argument of Section 2. The remaining action on the summand plus a space of dimension at most two still has the local bound. Its subgroup on the summand lies in the original projected group. The remainder is anisotropic and its isometry group has order prime to three. Hence the line shears just found fix this remainder pointwise. For any element with nonzero translation, the image of its difference from identity contains $x$ by applying it to the middle space. Thus $x$ belongs to the summand, and its translation parameters belong to the corresponding perpendicular quotient in that summand. The same bound using the summand dimension follows.

### From translations to the whole group

Now take the irreducible group in dimension $n$. A translate $y$ of $x$ pairs nontrivially with $x$ since the orbit spans. Rescale $y$ to make a hyperbolic pair, which leaves the line group and dimension conclusion unchanged. Identify both translation spaces inside the common perpendicular. Their intersection has codimension at most $34b$ there. Its radical has dimension at most that codimension, so it contains a nondegenerate subspace of dimension at least $n-2-68b$. The two full line groups supported on this subspace plus the hyperbolic pair lie in $G$. Therefore $G$ contains $S(M)$ on a nondegenerate subspace $M$ of codimension at most $68b$.

Choose such an $M$ of largest dimension. If proper, the translates of $M$ span the whole space. The projections of these translates on $M^\perp$ therefore span it. Some one or two translates together have projections spanning a subspace which is not totally isotropic. Otherwise all such projections together would span a totally isotropic space. Thus the sum of $M$ and these translates contains $M\perp D$ for some nonzero nondegenerate $D\le M^\perp$ of dimension at most two. Meanwhile their common intersection has codimension at most $204b$ and contains a hyperbolic pair, since after removing its radical the dimension is at least $n-408b$. Fix that pair. On each of its lines the available translations from the various copies of $S(M)$ add, covering the perpendicular quotient for $M\perp D$. Indeed projection perpendicular to the pair maps each summand into itself. In the alternating case the centers were already present. Thus both full line groups on the enlarged space occur, contradicting maximality. This proves the lemma. $\square$

## 4. Finding the sections and identifying coupled actions

On each original vertex separately use the single-projection algorithm to obtain generators and, for an isomorphic pair, one feasible projected comparison. Generate the matrix algebra of the action by closing a linear basis under multiplication starting from the identity. Find simple submodules by linear algebra and the explicit radical and simple quotient algorithm of Rónyai as stated in [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18), deterministic in fixed characteristic. In detail the subspace killed by the radical is nonzero on every nonzero module, by nilpotence. There take a nonzero vector in the image of a diagonal matrix unit of one simple block and take its span under that block. The result is a copy of the column simple module.

On a linear vertex take an invariant composition series. On a formed vertex choose an irreducible submodule. Its form radical is invariant, so it is either nondegenerate or totally isotropic. In the former case record this orthogonal summand and continue on its perpendicular. In the latter case record the linear action on the submodule and continue on the perpendicular quotient. The opposite quotient action is forced by duality. This produces a filtration with linear sections and their opposite partners, and a nondegenerate middle part decomposed orthogonally. Indeed one may postpone recording the nondegenerate summands until the middle, since the later isotropic subspaces in the complement lift perpendicular to all of them.

For the large-section assertion there is one detail when a nondegenerate direct summand was removed earlier. At the current stage keep all the nondegenerate summands so far in the ambient middle space. Its group inherits the formed hypothesis at every isotropic quotient by Section 2. The linear sections obtained there inherit the linear hypothesis. The nondegenerate simple summands all satisfy the summand assertion of Section 3. Thus for each recorded section of dimension $n>512 b$ the image contains
$$
 S=\mathrm{SL}_n(3),\qquad \Omega_n(3),\qquad\text{or}\qquad\mathrm{Sp}_n(3)
$$
as appropriate. Smaller sections will simply be called small.

Carry the chosen source markings to the target by the individually feasible matrices. Every comparison respects the resulting matches by invariance. We do not need a joint lift of the initial choices. Include all the sections as named subquotient vertices, without changing the original comparisons.

### Elementary facts in the large dimensions

For each listed large group $S$, the ambient group $D$ has abelian quotient by $S$ of order at most four and prime to three. Representatives can be taken to be one signed diagonal per determinant in the linear case, identity in the alternating case, and products choosing at most one reflection of each of the two norms in the symmetric case. A list with redundancy is sufficient. For the orthogonal facts, including perfectness and transitivity, see [the elementary group arguments in Section 6](../SpecialOrthogonalComparisonAndAlternatingForms/algebra.md). In the symplectic case transvections generate and are commutators in a line group as above. In the linear case the elementary commutator rule applies.

The groups $S$ are perfect with scalar centers and simple projective quotients in this range. We recall details to make explicit the group facts used in learning the couplings. In the linear case use the doubly transitive action on lines. In the formed cases act on isotropic lines. The action is transitive on ordered pairs of distinct lines of each of the two types, perpendicular or not. Complete the pair to Witt bases and in the symmetric case correct the class modulo $\Omega$ by reflections in the remaining complement. Both graphs of these types are connected. Two nonperpendicular lines have an isotropic line in their common perpendicular, and two distinct perpendicular lines have a line nonperpendicular to both by adding their dual partners. The action is therefore primitive. The kernel consists of scalars. Fixing every isotropic line forces equal multipliers along perpendicular lines by considering sums, and these vectors span. In the linear case use all lines.

In each action the point stabilizer has an abelian normal subgroup whose conjugates generate $S$. Use all shears into the line in the linear case, the line group in the orthogonal case and its center in the symplectic case. A normal subgroup outside the action kernel is transitive by primitivity. Modulo that subgroup all conjugates of the indicated abelian group have the same image since the point stabilizer surjects onto the quotient. The quotient is then abelian and perfect, hence trivial. The commuting ring of $S$ is scalar as well. A commuting endomorphism preserves each distinguished line since that line is the common fixed space of the corresponding full line group, and the same sums argument applies. A matrix centralizing $S$ projectively centralizes it exactly since the scalar discrepancies define a character of a perfect group.

Polynomial generating lists consisting of order-three matrices differing from identity by rank at most two are available. Use elementary transvections for $\mathrm{SL}$, and on each of two opposite formed lines take generators for the translations from a basis of the perpendicular quotient and a generator for the center when needed. The generation assertion in Section 3 applies.

### The diagonal classes

Let $H$ be the actual automorphism group of the marked source. Its derived group $H'$ projects to $S_i$ on each large recorded section $i$. Its image in the product of the projective simple groups is a product of diagonal simple groups. To see this, append one simple factor at a time. The kernel above the preceding image is normal in the new factor, hence full or trivial. In the trivial case the last projection is a surjective homomorphism from the preceding product. The factor images are commuting normal groups, forcing the map to come from one factor by an isomorphism. Call each such group of linked indices a class.

For a single class take its projective preimage in $H'$ with all other classes trivial, then take the derived group of that preimage. It fixes all other large factors exactly since their earlier images were central. It still projects onto $S_i$ throughout this class, since a subgroup surjecting modulo the center contains the derived group. Hence one representative per class admits independent $S_i$ motions.

Within a class, two elements of $H$ agreeing at $i$ agree projectively at $j$. Indeed conjugation on the projective image of $H'$ respects the diagonal identification. An element fixing $i$ centralizes the projective simple group on $j$ and thus is scalar there by the commuting-ring argument. We can now determine the classes by asking whether a specified nonidentity order-three generator at $i$ and identity at $j$ lift together. This happens precisely for distinct classes. All of these tests are ordinary decisions.

## 5. How to learn a projective identification

We need actual matrices on the partners of a representative. We will not need a classification of isomorphisms between finite simple groups or of their outer automorphisms.

**Small displacement lemma.** For any projective identification in Section 4, a generator $T$ of the indicated type on the representative goes to a projective element with a unique order-three lift $T_j$ in $S_j$. Its difference from identity has rank at most $128$.

To see existence take any lift. Its cube is scalar, so its fourth power has order three and is in the same projective class. Uniqueness follows since scalar signs have order dividing two. The same power taken on a simultaneous lift retains $T$. Projective conjugacy of these order-three elements lifts to ordinary conjugacy by uniqueness.

Write $n,m$ for the representative and partner dimensions. The order of each projective simple group in dimension $l$ is between $3^{l^2/6}$ and $3^{l^2}$ in our range. For the lower bound use upper unitriangulars for $\mathrm{SL}$ and, for a formed space of Witt index $h\ge(l-2)/2$, the group of shears at a maximal isotropic space together with the triangular unipotents on that space. Their joint order is at least $3^{h(h-1)}$, from the two triangular parameter sets alone. These three-groups lie in $S$ and inject projectively. Thus $n\le3m$.

The conjugacy class of $T$ has size at most $3^{4n}$ by factoring a rank-at-most-two difference into rectangular matrices. On the other side put $L=T_j-I$, $r=\operatorname{rank}L$ and
$$
                     P=\operatorname{im}L\cap\ker L,\quad t=\dim P.
$$
Since $L^3=0$, the blocks of sizes two and three show $r/2\le t\le m/2$. In a formed space $P$ is totally isotropic since the image of $L$ is perpendicular to its kernel. The full ambient orbit of $P$ has at least $3^{t(m-t)}$ elements in the linear case by graph subspaces. In a formed space it has at least
$$
                 3^{t(m-2t)+t(t-1)/2}
$$
elements by applying the shear group at an opposite $t$-space. The images are distinct since the graph over the original $P$ recovers the parameters $A,Z$ in the shear formula. Hence the conjugacy class in $S_j$ has size at least $3^{tm/5}/4$ in both cases. Comparing with $3^{4n}$ proves the rank bound.

### Recovery by paired ordinary tests

With $T$ pinned at $i$ the only possibilities at $j$ are $T_j$ and $-T_j$. The positive lift here refers to order three. It has a fixed space of codimension at most $128$ and the negative lift has no nonzero fixed vector. In any $129$-space try all nonzero vectors as fixed pins at $j$ until one succeeds. With that pin retained the matrix at $j$ is unique.

For completeness, recover this matrix column information without a search oracle. Grow a pointwise fixed subspace until its codimension is at most $128$ by repeating the test in a disjoint $129$-space. On the quotient try every possible next vector image. With the quotient action fixed, recover each remaining lift coefficient by asking the image modulo an appropriate hyperplane of the fixed subspace. All such subspaces are pointwise fixed. These tests cost polynomial time with an absolute constant. They are a version of [the near-comparison procedure](../HiddenFlagsAndTensorOrientation/circuits.md). For a variable displacement bound $r$ the cost is $3^{O(r)}\operatorname{poly}(N)$.

Now suppose a feasible comparison map $F$ has been prescribed on the representative. For each generator $T$ learn the partner $T_j$ on the source and learn $T'_j$ on the target using the pin $FTF^{-1}$ on the representative. Its rank difference and class bound are unchanged. The unknown comparison map $Y$ on this partner satisfies
$$
                           YT_j=T'_j Y .
$$
These linear equations have a one-dimensional solution space. Indeed some invertible solution exists, the learned order-three matrices generate a group projecting onto the projective simple group and hence equal to $S_j$ by perfectness, and its commuting ring is scalar. Thus only two matrices need testing. The proof never prescribes maps on two linked factors independently without verifying feasibility.

## 6. Simultaneous recovery

**Theorem 3.** Suppose matched invariant filtrations are already available whose large recorded actions contain their respective $S_i$, with large meaning dimension greater than a bound $c\ge512$. The sections can be linear or nondegenerate formed, with opposite sections determined by duality allowed. There is no condition on the kernel on the filtration. Then ordinary TI decisions recover the simultaneous projected coset in cost $3^{O(c)}\operatorname{poly}(N)$. The condition is testable on the marked action by the generating lists of Section 4. For arbitrary supplied markings the conclusion concerns comparisons preserving them.

Here are the steps to include all correlations and the kernel.

1. Check ordinary feasibility. Choose a representative of each diagonal class. Fix a reference isometry between corresponding formed sections by Witt reduction, or the basis identification for linear sections. At each representative try the reference composed with the bounded list of ambient quotient representatives from Section 4. Some choice extends, since one can precompose by any $S_i$ independently of the other representatives. Retain one success at each step. Redundancy in a list is harmless.
2. For generation on the representatives, include each independent $S_i$ generator. Also fix earlier representatives to identity, try each listed candidate at the next representative on a self-comparison and complete each success through later representatives by step 1. Modulo the independent groups these are stabilizer transversals, possibly with repetitions. They generate the full joint projection on representatives.
3. Lift each chosen tuple, including the cross-comparison, by the two partner candidates from Section 5, always keeping a feasible continuation. Use all vector images one basis vector at a time on the small sections. For the kernel on representatives, start at all representative identities and take one completed lift for each possible next datum with all previous data fixed at identity. For a partner the datum is its full scalar matrix and for a small section one vector image. This gives generators by successive stabilizer transversals.
4. The other half of a paired section has its exact map forced by the perfect pairing. With all graded maps fixed, refine each column image modulo progressively shorter prefixes of earlier layers in an adapted basis. Every intermediate subspace has a known image since the full graded maps are fixed. Each next coefficient uses at most three tests. Again use one lift per generator and the transversals in the graded kernel, continuing at the identity. This recovers all designated matrices.

Only identity branches continue for generation. Other choices require one greedy completion apiece. The number of separate lifting stages is bounded by an absolute constant, and the costs are polynomial in $N$ and $3^c$. Taking $c=512b$ and applying Sections 2–4 proves Theorem 2.

## 7. Certifying the numerical hypothesis

Test the original projections separately on the source. Run the single-projection algorithm with $b=\max(1,\lceil\sqrt d\rceil)$ and its stated list and dimension bounds. Reject the numerical hypothesis if a required choice or completion fails. Use the resulting matrices to propose the invariant filtration of Section 4. Their completeness is guaranteed only under the hypothesis. In all cases let $K$ be the **actual** projected source subgroup preserving the proposed markings, by adding these markings to the original diagram. Test all large $S_i$ inclusions in $K$ by elementary lifts, rejecting the numerical hypothesis on failure.

For these marked groups the preceding proof gives $\nu_3(|K|)$ exactly. On the representatives add the three-valuations of the orders of their $S_i$, since the remaining quotient has order prime to three. Pin the representatives to identity. The linked partners have only scalar actions, so pin them to identity as well. At each next step on the small sections and on the triangular kernel add the three-valuation of the number of feasible next images or digits with all earlier choices fixed to identity. These are the actual successive stabilizer indices. No invisible automorphism on the rest of the diagram is counted.

For a linear space of dimension $l$ the ambient valuation is $\binom l2$. For a formed space of Witt index $h$ it is
$$
          \binom h2+h(l-2h)+
          \begin{cases}
           \binom h2&\text{symmetric},\\
           h(h+1)/2&\text{alternating}.
          \end{cases}
$$
These terms count triangular motions on a maximal isotropic space and the parameters of its shear group. This gives the full valuation by the fixed-line argument in [the isotropic flag proof](../SpecialOrthogonalComparisonAndAlternatingForms/algebra.md). Quotienting by $S_i$ has no effect on the valuation.

Accept the projection precisely when the ambient valuation minus $\nu_3(|K|)$ is at most $d$. This is sound since $K\le G_i$. Under the numerical hypothesis the original filtration was indeed invariant, every large-group test succeeds and $K=G_i$. Thus the test is complete as well. After success on all vertices apply Theorem 2 to the original comparison. This proves Theorem 1. $\square$

## 8. Exact projected orders

The same proof gives the order of the joint projected group. At every point stabilizer step count feasible images rather than taking their valuations. On the large representatives the image modulo the product of the $S_i$ has order given by multiplying the numbers of **distinct** feasible next quotient choices with previous ones fixed to identity. Full representative identities are legitimate here because independent $S_i$ motions are available. The only question about distinctness is in the orthogonal case. There the four listed representatives are distinct modulo $\Omega$.

For completeness, reflection parity and the product of reflection norms modulo squares are two independent characters. To see well-definedness for the second one, use the Clifford algebra with $v^2=q(v)=B(v,v)/2$. Products of increasingly ordered distinct orthogonal basis vectors form a basis. They span by the relations, and independence follows from acting on the exterior algebra by exterior multiplication plus contraction with $B/2$, applying the products to the unit. The leading exterior monomials are independent by degree. If two reflection products give the same isometry they have the same parity. The quotient of the corresponding invertible Clifford products is even and centralizes every vector by the reflection formula. An even element with this property is scalar, since conjugating by a basis vector negates exactly the even monomials containing that vector. Reversing a product and multiplying by the original yields its product of $q$-values, so the two products of values differ by a square. This proves the character assertion. Perpendicular representatives of both types exist, giving four distinct pairs. The quotient by the derived group has size at most four by the reflection argument.

The ambient orders used in this calculation are elementary. For $\mathrm{GL}$ count independent columns. For $\mathrm{Sp}_{2s}(q)$ a hyperbolic pair has $(q^{2s}-1)q^{2s-1}$ choices, then pass to its complement. For orthogonal spaces over any odd finite field of size $q$, count ordered orthogonal bases of a specified diagonal type one vector at a time. In dimension $j$ and determinant class $\Delta$, the number of vectors of prescribed nonzero norm $t$ is
$$
 \begin{cases}
 q^{2a-1}-\chi((-1)^a\Delta)q^{a-1} & j=2a,\\
 q^{2a}+\chi((-1)^a\Delta t)q^a & j=2a+1,
 \end{cases}
$$
where $\chi$ is the quadratic character. The complement has determinant class $\Delta/t$. To verify the counts, in dimensions one and two use the square equation and either the split product or the quadratic field norm. Appending a hyperbolic plane to dimension $j$ changes a count $M(t)$ to $(q-1)q^j+q M(t)$, by counting the solutions of a product equation. Every form of dimension at least three contains a hyperbolic plane since two nonzero binary square coefficients represent every nonzero value by the intersection of two sets of $(q+1)/2$ field elements. This also gives diagonal classification by dimension and determinant via repeated splitting.

Multiply the representative quotient order by $\prod_i |S_i|$ over representatives, and by all subsequent stabilizer indices. This counts the actual projection. For any list of product signs on this projection the attainable set is an affine binary space read off from the generators and one comparison. Every attainable sign tuple has the same number of projected comparisons, the computed order divided by the cardinality of that affine space.

## 9. Alternating triples and the remaining tensor equations

The [two and three alternating forms theorem](../SpecialOrthogonalComparisonAndAlternatingForms/circuits.md) concerns a measured vertex with each form named and all other data still present. We give two applications in which the additional data may correlate many vertices.

### Independent bounds on the original sign sections

Use the [dual-closed algebra construction](../SpecialOrthogonalComparisonAndAlternatingForms/structure.md) on the ordinary diagram pair and the requested determinant product. Up to an explicit constant, surviving signs are on natural sections of degree $r_i$ over their center fields. These are unpaired linear sections or orthogonal sections with odd field degree. On an alternating triple of full noncommutative rank no unpaired sign from the measured space survives. The composition multiplicity inequality in the alternating proof gives this even when all scalar combinations are singular.

For the following test let $D_i$ be the general linear group of the underlying ternary space or the orthogonal group of the nonsingular ternary trace form. Let $G_i$ be the projection of the entire source group on this section. Let $\beta_i$ be the local two-valuation in [the local index theorem, Section 2](../SpecialOrthogonalComparisonAndAlternatingForms/structure.md). That parameter uses the preimage of just one classical factor of the isometry algebra with other factors fixed, so in general it is different from the two-valuation on the unrestricted projection.

**Corollary 4.** Fix $a\ge1$. For every surviving section of degree $r_i>2a+2$ suppose at least one of
$$
               \nu_3([D_i:G_i])\le a^2,\qquad
               \beta_i\le a
$$
holds. Then the full sign set for the requested product is deterministically recoverable by ordinary TI decisions in $3^{O(a)}\operatorname{poly}(N)$ cost. We need no indication which alternative holds where, no ordering of the sections and no bound on a sum of losses. This also decides reversal and promised fixed signs. The disjunction itself is a promise.

Indeed first check ordinary feasibility. Recognize the three-bound separately on every indicated section by Theorem 1. If it fails anywhere, the local two-bound there forces an actual reversing automorphism by the local index theorem. Both signs are then attainable. Otherwise use Theorem 1 on all the large sections at once. Lift one projected comparison, the projected identity and each projected source generator for sign purposes. Pin the full indicated tuple for each test. The remaining small natural degrees permit either product sign to be tested by exterior powers over the center fields and norm multiplication, as in the dual-closed construction. Thus one learns the sign image of the kernel, the possible signs above each generator and a comparison sign. The lifts together with the kernel generate the source group. No joint lift is inferred from independently feasible single-section choices. This proves the claim.

Even without the disjunction promise one can select all passing sections, pin the same list of projected cases and reduce the remaining signs to sections failing the three-bound. On full noncommutative rank triples the remaining large sections are orthogonal. For a fixed sign their individual local two-losses must be at least $(r_i-2)/2$. This gives an explicit restriction on what survives both methods.

### A criterion from the tensor tables

Consider a system of named tensors of order at most three with ordinary, orthogonal or symplectic changes on named spaces. Each argument may be dualized and spaces may recur. A bilinear arrow is a tensor with three legs. Treat a pointwise fixed scalar output as a constant, so named bilinear forms contribute two moving legs. Work with the supplied presentation. For each moving vertex $i$ take $D_i$ as in Section 1 and put $d_i=\nu_3([D_i:G_i])$ for the original projection. Let
$$
                 d_*=\max_e\ \min_{i\text{ occurring in }e} d_i ,
$$
where $e$ ranges over the equations with three moving legs. Take zero for an empty maximum. One may delete identically zero tables on both sides first.

**Theorem 5.** In deterministic total cost
$$
                   3^{O(\sqrt{d_*+1})}\operatorname{poly}(N)
$$
with ordinary TI decisions one can recover the full affine space of joint determinant signs and the **exact number of complete comparisons** realizing any requested list of determinant product signs. No bound on $d_*$ is required as input. This includes arbitrary further bilinear forms and constraints, provided every three-leg equation is charged in the maximum. For a single tensor with a metric on one slot, just **one** qualifying slot suffices, including either of the other two slots.

**Choice of vertices.** Check ordinary feasibility first. Double the square-root budget starting from one and recognize all individual three-bounds by Theorem 1. Stop as soon as the passing vertices meet every three-leg equation. This occurs within a constant factor of the stated square-root budget. Designate all passing vertices. Use Theorem 1 and Section 8 to recover the joint projected coset and group order. For the sign image lift one cross comparison. Use source self-comparisons for the projected identity and each projected source generator, substituting that tuple on all occurrences including duals and repetitions. The kernel on the designated vertices and any one lift per generator suffice. It remains to show how to get all signs on each of these feasible fibers and count the entire kernel.

**Linear data after substitution.** Substitute the pinned maps on the chosen vertices, including the dual actions, using compatible bases for these fixed legs. Taking all components leaves scalar equalities, vectors, covectors, linear maps and named bilinear forms on the remaining spaces, including all original required metrics. No information is lost since all components are used. Dual spaces carry their evaluation pairings. To treat vectors and covectors uniformly add a common scalar line with its fixed metric, encode all constants of arity one using linear or bilinear data with this line, and allow the scalar line to move by sign for now. Eventually require sign one on it. Simultaneous negation on all remaining spaces and the line preserves every homogeneous unary map and bilinear form, so the line character is onto on the homogeneous source group. The original kernel has index two in that group. This convention works even if the line is not used.

We recall the algebra argument to verify that signs on these fibers are exact. Make every linear map, every bilinear form regarded as a linear map to a dual and all transpose arrows part of a linear system. Use original and dual vertices paired by evaluation, with the standard hyperbolic pairing on their sum. For a bilinear form on arbitrary dual positions use the corresponding labels and include its transpose. Endomorphisms respect labels including the original and dual tags. For comparisons include both objects in the algebra with morphisms between them in the off-diagonal corners. Use **all** intertwiners of the linear systems in each corner. The algebra is closed under the hyperbolic adjoint $*$ by the transpose arrows. An isometry of these data is a comparison of the homogeneous system exactly, because preserving the hyperbolic pairing forces inverse transpose on every dual. In particular for the source endomorphism ring $R$ the homogeneous automorphism group is the entire unitary group
$$
                          \mathcal U(R)=\{u:u^*u=1\}.
$$
There are no residual equations with three moving legs.

**Signs.** Use the explicit semisimple quotient of the two-object algebra with its adjoint. The maps between corresponding simple sections are repeated with their composition multiplicities. To see this, filter by radical powers and use the matrix units to split each layer into column simples. Project the resulting filtrations to the two objects. The projections of each simple summand are matched since an actual comparison and its adjoint are inverse on the two corners. Keep basis corrections for every measured space. On paired simple types use a perfect intertwining pairing and on a self-dual type take a nonzero symmetric or alternating part, preferring an alternating solution whenever one exists. These are found by linear equations. The restrictions to the two corners are perfect because the two object projections are self-adjoint. If the pairing matrices are $B,B'$ and the corresponding maps $g,h$, then $g^t B'h=B$. This gives the following rules, applied simultaneously to all measured signs.

* For two different paired types the product of their simple determinants is the known ratio $\det B/\det B'$. Use one variable binary sign for the pair.
* A self-dual alternating type gives the known Pfaffian ratio. This includes the case of nontrivial adjoint on the center field, since then multiplication by a nonzero anti-invariant scalar converts a symmetric pairing to an alternating one.
* For the remaining symmetric type the center $E$ is fixed pointwise by adjoint, and trace duality gives a perfect symmetric $E$-form $C$ with trace $B$, by $\operatorname{Tr}_{E/k}(a C(v,w))=B(av,w)$. In common field bases the ternary determinant of an isometry equals the norm of its field determinant. For even $[E:k]$ it is $(\det C/\det C')^{(|E|-1)/4}$, a known constant. For odd degree use one variable sign.

These calculations are also developed in [the dual simple factor proof](../SpecialOrthogonalComparisonAndAlternatingForms/structure.md). Here **all the variable signs are independently attainable** before the line sign is fixed. Indeed on the source let $J$ be the radical of $R$. Every isometry of $R/J$ lifts. For any unit lift $v$, the self-adjoint $v^*v$ is in the odd-order group $1+J$. A power $s$ of it satisfies $s^2=(v^*v)^{-1}$, so $vs$ is isometric. The quotient isometry group is the product over adjoint orbits of simple factors. On a paired orbit an arbitrary general linear matrix and its forced partner occur, giving either sign by norm surjectivity. On an odd-degree orthogonal factor a reflection gives a negative sign. This source quotient is the corresponding corner of the two-object quotient, since the radical of a corner is the corner of the radical and the remaining matrix corners are semisimple. Composing any one existing comparison with these units attains all choices. Thus no comparison witness is needed to set the variable signs. Multiply with the recorded multiplicities and frames, impose the scalar-line sign one by binary linear algebra and include the prescribed signs on the designated vertices. This gives an exact affine space for each fiber.

**Kernel order.** For the projected identity use the source ring $R$. The kernel of reduction to $R/J$ has size $3^u$, where $u$ is the ternary dimension of $\{x\in J:x^*=-x\}$. The Cayley map $x\mapsto(1+x)(1-x)^{-1}$ is a bijection to the isometries in $1+J$, with inverse $(v-1)(v+1)^{-1}$. The denominators are units by nilpotence and odd characteristic.

The paired factors in the quotient give general linear orders. The fixed blocks with pointwise fixed center have symplectic or orthogonal orders as in Section 8. For a fixed block with nontrivial field involution the order needed is that of a unitary group. Indeed an involution on a full matrix algebra is transpose followed by the field action and conjugation by some matrix, by comparing the resulting linear automorphism on matrix units. Squaring forces the defining matrix to be Hermitian up to a norm-one multiple, which can be removed by rescaling since $z\mapsto z/\bar z$ is onto the norm-one subgroup by cyclicity. In the pointwise fixed center case the two possibilities are symmetric and skew. In the unitary case over $\mathbb F_{q^2}$ diagonalize and use norm surjectivity to normalize to the identity. The number of norm-one vectors in dimension $j$ is
$$
                          q^{j-1}(q^j-(-1)^j).
$$
Indeed all nonzero norms have the same count $M_j$ and a scalar norm has one preimage at zero and $q+1$ otherwise, giving $M_j=(q+1)q^{2j-2}-qM_{j-1}$ with $M_0=0$. Multiply over the successive dimensions. Thus all orders are obtained by linear algebra and integer operations of polynomial bit length. The order of the original kernel is $3^u$ times the product of these quotient orders divided by two for the scalar line.

Multiply by the projected order to obtain the total comparison count. The computed sign sets above the identity and the generators span the full source sign image, and a cross sign translates it. For any list of product signs take the corresponding binary linear image of this affine space. A requested tuple outside that image has count zero. Every tuple inside has the same count, the total divided by the cardinality of the image, by the coset formula. This proves Theorem 5. $\square$

### Limits

The threshold is attached to the original actions. In a diagram with no remaining three-leg equations the linear argument alone handles the signs once ordinary feasibility is known. In a system of alternating triples the remaining three-leg equations can be arbitrary. In particular a triple consisting of the three elementary alternating $3$-by-$3$ matrices tensored with a large symmetric form can carry arbitrary extra data linked to the underlying orthogonal vertex. The three-form equivalence permits a rigid action there. The individual three-loss of such an action can be quadratic in dimension, and the special orthogonal problem on arbitrary inputs is not settled by these bounds.
