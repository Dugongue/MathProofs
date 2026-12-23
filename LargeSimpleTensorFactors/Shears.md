# Recovering hidden flags of shears on a single tensor mode

Let $k=\mathbb F_q$ be fixed, of characteristic $p$. Write the comparison as $B(gx)u=vA(x)$ for pencils labelled by $X$. Let $H\le\mathrm{GL}(X)$ be the image of the source automorphism group on the labels. This is the **actual** image, with no generators given. For a subspace $D\le X$ put

$$
 U_D=\{1+z: \ zX\subseteq D,\ zD=0\}.
$$

Call $D$ a cut if $U_D\le H$. Define $w(H)$ as the least possible maximum dimension increment in a flag of cuts from zero to $X$. Assume positive mode dimensions. In particular $w=1$ means $H$ contains a conjugate of the full upper unitriangular group. There is no common basis requirement on the two inputs.

**Theorem.** For dense length $N$ the following hold.

1. There is a deterministic $q^{O(w)}\operatorname{poly}(N)$ algorithm with ordinary TI decisions of polynomial size to find $w$, decide TI_SL against any target, and recover counts and witnesses for every joint determinant triple. By trying each bound on all three modes, one can use the best single mode, and there is no restriction on the other two modes.
2. Using the earlier [triangular label algorithm](../TensorDeterminantsWithRestrictedLabels/Triangular.md) and [bounded diagonal block algorithm](../TensorDeterminantsBeyondTriangularLabels/Blocks.md), for each **constant** $b$ the condition $w\le b$ is recognizable and the comparison on this class has a deterministic polynomial-time algorithm **without a TI oracle**. This also gives a same-field many-one reduction by decision. This second conclusion is a transfer of those written algorithms.
3. The structural reason is a canonical flag. On every successive quotient either the dimension is at most $w$ or the group contains the full special linear group there, supported on that quotient in adapted coordinates. No upper bound on the dimensions of the latter simple modules is needed.

Ordinary isomorphism does not force a particular determinant triple. We explain how to recover joint determinants even when arbitrary endpoint determinants accompany a lift on the labels.

## 1. The lattice and its canonical intervals

The cuts are closed under sums and intersections. For the sum write a map into $D+E$ killing $D+E$ as a sum of maps into the two spaces, both killing $D+E$. For the intersection write a map into $D\cap E$ killing it as a sum of maps into that intersection with functionals from $D^\perp$ and $E^\perp$. In both cases cross products vanish, so the corresponding shears multiply as required.

The group permutes its cuts. A cut is $H$-invariant precisely when comparable by inclusion with every cut. Indeed if $D,E$ are incomparable a shear in $U_E$ moves $D$ by adding an element of $E\setminus D$ to an element of $D\setminus E$. Conversely comparable translates of equal dimension coincide. The invariant cuts therefore form a canonical chain, including both ends.

Take consecutive invariant cuts $F<E$. Choose a complement $V$ of $F$ in $E$ and an outside complement to $E$. If an intermediate cut exists, choose one with minimal positive image dimension in $E/F$. Call its image $A$. Some $H$-translate gives a distinct image $B$. Then $A\cap B=0$ by minimality. The supported shears into $A$ killing $A$ on $V$, extended by identity on both complements, are available, and likewise for $B$. In a basis adapted to the disjoint spaces these include all elementary additions between the two sets of coordinates in both directions. Commutators through the other set supply the within-set additions. They generate the full special linear group on $A+B$, supported there. Thus all subspaces of $A+B$ of dimension $\dim A$ are images of intermediate cuts. If $\dim A>1$, two of them intersect in dimension $\dim A-1$, a contradiction. Hence $A$ is a line.

The sum of the translates of this line is the whole quotient, since their sum lifts to an invariant cut. Choose a basis from those translates. The supported shears onto these lines yield every elementary addition on $V$. Hence $\mathrm{SL}(V)$ is supported in $H$. Every intermediate subspace now lifts to a cut, by the elementary shear generators together with $U_F,U_E$. Indeed a shear into $F+D$ killing $F+D$ splits into maps into $F$, maps from outside $E$ into $D$ and supported shears into $D\le V$.

Consequently each interval either has no interior cuts or has every subspace as an intermediate cut. Every chain of cuts can be refined to include the canonical chain. The maximum of one and the sizes of intervals without interior cuts is precisely $w(H)$. Furthermore **any** chosen cut can be included in a flag attaining this minimum.

## 2. Finding a short step without knowing the flag

First consider an abstract group on a space $W$ of dimension $n$. Use two tests. One is membership for individual matrices. The other, for nonzero $x$, returns the subspace
$$
 B_x=\{f\in W^\vee:f(x)=0,\quad 1+t x f\in H\text{ for every }t\in k\}.
$$
This is linear since the elementary changes add for fixed $x$. Individual membership tests certify a proposed cut by testing the elementary additions from a complement into it, with coefficients in a prime-field basis.

Let $D$ be the penultimate canonical cut and let $a=n-\dim D$. For $x\in D$ the space $B_x$ contains $D^\perp$. For $x\notin D$ it lies in $(D+kx)^\perp$, since every member of $H$ preserves $D$. Hence
$$
 D=\{0\}\cup\{x\ne0:\dim B_x\ge a\}.
$$
If the last interval has interior cuts, equality $B_x=(D+kx)^\perp$ holds for every $x\notin D$, by using the cut $D+kx$.

Test a width bound $b\ge1$, stopping on spaces of dimension at most $b$. When $a\le b$, recover a candidate for $D$ by trying the thresholds $j=1,\ldots,b$. Treat the corresponding dimension test as membership in a subspace of codimension $j$. Scan a basis and retain independent representatives modulo the proposed subspace. For the next basis vector try subtracting every combination of the current representatives. A successful difference goes into the candidate subspace basis. Otherwise keep the new representative. Abandon a trial if more than $j$ representatives are needed. With a genuine membership test this gives a basis by elimination. Even on a false trial require the resulting span to have the proposed codimension and be a certified cut. This costs $q^{O(b)}\operatorname{poly}(n)$ tests.

If $a>b$ but width at most $b$ is possible, the last interval has interior cuts. Here $a\ge2$. Among vectors of any basis take those with minimum $\dim B_x$. They are exactly the ones outside $D$, and their images span $W/D$. Intersect their annihilators $B_x^\perp=D+kx$ to recover $D$. Any hyperplane containing this intersection is a cut. Again certify the proposed hyperplane. These two procedures together find a proper cut with step at most $b$ whenever one is required and width at most $b$ is possible.

Recurse inside the cut $W$ just found, taking as local group the maps supported on $W$ and extended by identity on a fixed complement. For $D\subseteq W$ the local cut condition is equivalent to the original one. Indeed the missing shears from the complement into $D$ already belong to $U_W$. The local tests are therefore the original tests with the functionals extended by zero. No generator computation for a setwise stabilizer is necessary. Since every cut lies on an optimal flag, choosing the first certified success requires no backtracking. Successive trials of $b$ starting at one compute the optimum.

First refine the flag until no cuts can be inserted. A subspace $L$ is a cut precisely when $B_x^\perp\subseteq L$ for every vector $x$ of a basis of $L$. Indeed this says that $L^\perp\subseteq B_x$ for each basis vector, which gives all the elementary generators of $U_L$. Enlarge $L$ by these annihilators and repeat until stationary. The result is the least cut containing $L$, since each enlargement lies in every cut containing the old space.

For adjacent members $F<E$ of our flag, try $L=F+kx$ for representatives of all nonzero elements of $E/F$. Insert the resulting least cut if it is strictly smaller than $E$. Every intermediate cut would supply such a representative. Each search costs at most $q^b$ closures, each with at most $\dim X$ strict enlargements, and only linearly many insertions are possible. The saturated flag contains every invariant cut by comparability.

To recover exactly the canonical chain from the saturated flag, test each interior member with its two neighbors held fixed in the **saturated** flag. On the interval between the neighbors test for the full supported special linear group by elementary additions. Whenever it is present, delete the middle member. Make all decisions before performing any deletions. A noncanonical cut is strictly inside a full interval and both its neighbors are in that closed interval, so the test passes. A canonical cut is invariant and some elementary addition across it moves it, so it survives. This also works for a flag found with a nonoptimal bound.

## 3. Implementing the tests on a raw tensor

Membership in $H$ for a specified label map is strict equivalence of two matrix tuples. On the direct sum of the endpoints take the two vertex projections and all arrows from the first endpoint to the second, extended by zero. Module isomorphism on this list is the required comparison, computable by [Brooksbank and Luks](https://ix.cs.uoregon.edu/~luks/ModIso.pdf).

Here is a construction of $B_x$ by ordinary TI decisions. Require a self-comparison fixing $x$ and inducing identity on $X/kx$. Its label matrix is $1+xf$ with $f(x)=0$. For each element $t$ of a prime-field basis add a separate comparison with free endpoints and label map conjugated by the fixed map scaling $x$ by $t$ and fixing a chosen complement. This gives $1+t x f$. Impose the conjugations by linear intertwining maps. Additivity supplies all $t\in k$. Coordinate values $f(y)=c$ can be imposed by the pin $y\mapsto y+cx$. This includes the zero conditions on outside complements in the recursive calls. Each test packs by the [named-system construction](../TensorVolumeReduction/Branch.md#packing-the-named-data).

To construct a basis, for a current span $L$ of known functionals test $f(y)=1$ on successive basis vectors of the annihilator of $L$. On success complete the functional one coordinate at a time, testing all values, and enlarge $L$. Failure for the whole basis implies equality by duality and scalar closure. This is polynomial work over a fixed field.

For the oracle-free version, the possible $f$ with $1+xf\in H$ and $f(x)=0$ form an additive subgroup. Require the label matrix to belong to the group of all such shears before intersecting with $H$, including any outside zero conditions. This is an explicitly generated triangular label restriction in a basis beginning with $x$. The earlier triangular label algorithm returns the generators of the feasible label image. Their functionals span it over the prime field. Intersect its inverse scalar multiples over $k^\times$ to recover $B_x$ by prime-field linear algebra.

## 4. From a canonical interval to actual determinant witnesses

Recover the source and target flags with the same width bound, rejecting failure on the target or incompatible canonical interval dimensions or types. Every ordinary comparison conjugates the two projected groups. Thus it carries the canonical flags and interval types to their counterparts. Choose bases adapted to the canonical flags.

Each supported elementary addition on a full interval lifts to a self-comparison with **all three** determinants one. Indeed take any lift and raise it to the power $1-q$ using inverses. This exponent is one modulo $p$ and zero modulo $q-1$. Thus the elementary addition remains and all determinants become one. The same applies to elementary shears between intervals. It follows that all supported special linear changes on a full interval lift with unit determinants, even if no group section is given.

Precompose any comparison to make its diagonal map on each full interval diagonal with entries $1,\ldots,1,\delta$, using the determinant $\delta$ of that quotient map in the selected bases. The correcting matrix on the source has determinant one on that interval. We may therefore require an upper block triangular comparison with scalar steps on full intervals and the original steps on all remaining intervals. This narrower requirement preserves exactly the attainable triples. In original bases use the matching coset of this block upper triangular group. For constant $b$ the bounded diagonal block algorithm gives the promised polynomial decision and witnesses.

For the oracle version, obtain a representative and generators of the projected comparison coset **within the narrower requirement**. This requirement amounts to carrying a prescribed refined flag to its counterpart. Keep the full tensor comparison, flag inclusions and quotient projections. In flag order choose images of successive quotient basis vectors, testing at most $q^b$ values per step. Then choose full lifts, proceeding from the bottom of the flag upward. For a vector whose image is known modulo an earlier subspace on which the full map is already specified, refine that modulus down a complete flag of this subspace, trying $q$ values at each step. A requirement $g y\in y'+D'$ with $gD=D'$ is imposed by the subspace mark $D\oplus0+\langle(y,1)\rangle$ and its counterpart in the sum with a pinned scalar line. All choices are tested for extendibility.

On self-comparisons follow the identity choices and complete one witness for every feasible next image at each step. The source group fixing the preceding choices acts on these images because it preserves the modulus. Successive orbit and stabilizer decompositions give the order by multiplying orbit sizes and generators by taking the completed representatives. The extra cost of completing all trials is still $q^{O(b)}\operatorname{poly}(N)$. Add the supported elementary generators within full intervals to recover the whole label group by the normalization just proved. The index of the narrower self-group is the product, over full intervals of dimension $d$, of the number of complete flags in $k^d$. Indeed the unrestricted group preserves the canonical flag and the independent special linear actions are transitive on those refinements. Each factor is $|\mathrm{GL}_d(k)|/((q-1)^d q^{d(d-1)/2})$.

Lift the generator and representative matrices by strict equivalence. The kernel is the unit group of the strict endomorphism algebra of the tuple. Its order and generators for its determinant image with witnesses are computed by the [finite algebra and norm calculation](../FilteredTensorComparison/DenseRelations.md#graph-bound-and-determinant-recovery). Multiply the label order by the kernel order. Traverse the constant-size group of determinant triples on the lifts and kernel witnesses, keeping witness products. The representative translates this image. Every attained triple has count the full order divided by the image size.

The bound applies in particular with no prescribed coordinates when the label group contains a Sylow $p$-subgroup of $\mathrm{GL}(X)$, since then $w=1$. At the other extreme a scalar projected group in dimension $n>1$ has no interior cut and $w=n$. The width hypothesis is not automatic.
