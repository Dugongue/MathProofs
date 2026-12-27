# Tensor comparison with determinant constraints is in every fixed modular counting class

**Theorem.** Fix a finite field $k=\mathbb F_q$ and an integer $m\ge2$. Ordinary and special-linear tensor isomorphism over $k$ belong to $\mathrm{Mod}_m\mathrm P$. This includes $\oplus\mathrm P$ for $m=2$. The result holds for diagrams of bounded tensor order with named spaces and any polynomial list of equations prescribing products of powers of vertex determinants. There is a polynomial-time predicate whose witness count is **one modulo $m$ on yes instances and zero modulo $m$ on no instances**. The stabilizer and its simple factors are unrestricted.

Here $\mathrm{Mod}_m\mathrm P$ uses the nonzero residue convention. We obtain the same upper bound for adaptive polynomial-time decision reductions to these problems. For each fixed prime $\ell$ we give algorithms in $\mathrm{FP}^{\mathrm{Mod}_\ell\mathrm P}$ to find a comparison, generators for a Sylow $\ell$-subgroup of the restricted source stabilizer, and the valuation and leading nonzero base-$\ell$ digit of the nonempty comparison count.

The proof counts pairs of cosets for an **ambient** Sylow subgroup. It needs no automorphism generators for the input. Testing a single pair takes deterministic polynomial time. Computing the residue using ordinary tensor decisions remains open.

## The counting identity

Let $G$ be the product of the general linear groups of the vertices. Write $X$ for the set of comparisons $x\to y$ obeying the prescribed equations. If nonempty it is $gH$ for $H$ the source stabilizer satisfying the homogeneous determinant equations. Take a Sylow $\ell$-subgroup $P$ of $G$ and put $\Omega=G/P$. Count pairs
$$
(A,B)\in\Omega^2\quad\text{such that}\quad B\in X A,
\qquad X A=\{uA:u\in X\}.
$$
Each pair counts once regardless of the number of comparisons giving it. For $A=aP$, $B=bP$ the test is
$$
X\cap bP a^{-1}\ne\varnothing . \tag{1}
$$

If $X=gH$, the number of accepted targets at $A$ is $[H:S_A]$ where $S_A=H\cap aPa^{-1}$. Put $r=v_\ell(|H|)$ and $u=|H|/\ell^r$. Points with $|S_A|<\ell^r$ contribute zero modulo $\ell$. Their union also has size zero modulo $\ell$, being a union of $H$-orbits of lengths divisible by $\ell$. At every remaining point the contribution is $u$. Thus the pair count $N$ satisfies
$$
N\equiv [G:P]\,u\pmod\ell \tag{2}
$$
on every positive instance. Both factors are units. On a negative instance $N=0$.

In fact the number of **single** cosets $A$ with $|S_A|=\ell^j$ is zero modulo $\ell$ for every $j\ne r$ and $[G:P]$ modulo $\ell$ for $j=r$. This statement uses only the source. The following constructions test both the pair predicate and the single-coset condition with unique coset encodings.

## In defining characteristic

Let $q=p^f$ and first take $\ell=p$. Use upper unitriangular matrices on each vertex. The order
$$
|\mathrm{GL}_n(q)|=q^{\binom n2}\prod_{j=1}^n(q^j-1)
$$
shows these give $P$. A coset is a basis modulo adding earlier columns to later columns. It has a unique code by successively reducing each column modulo the span of earlier ones, zeroing entries on the lexicographically first independent rows of the earlier column matrix. Equality of reduced columns is equivalent to membership in the same coset by induction. Check also that the matrix is invertible. We have $[G:P]\equiv(-1)^{\sum n_i}\pmod p$.

Pull the tables back by $a,b$. The determinant equations are constant on $bPa^{-1}$ and can be checked immediately. It remains to solve $v x'=y'$ with $v\in P$. The action is unitriangular on the space of tables. Order a primal basis with earlier positions at higher levels, reverse on duals and add levels on tensor products. On vectors of one level the action differs from the identity by terms of strictly higher levels. The representation has polynomial dimension at bounded order.

Maintain the coset $v_0 K$ of solutions through the earlier levels, starting with $P$. On $K$ every scalar coordinate of the current level of $v x'-x'$ is additive by $(uv-1)x'=u(v-1)x'+(u-1)x'$. The required value is the corresponding coordinate of $v_0^{-1}y'-x'$. Impose one prime-field coordinate at a time. With nonzero image choose a correcting element and pass to the kernel. With zero image check consistency. At the end this gives an actual solution and the subgroup, or certifies emptiness. On self-comparison with $b=a$ and homogeneous conditions it computes $S_A$ in conjugated coordinates.

Order upper positions by increasing distance above the diagonal, breaking ties arbitrarily, and split entries into prime-field coordinates. An elementary shear for each coordinate gives a list with one leading coordinate per element. Ordered products with exponents $0,\ldots,p-1$ are distinct by the first differing position. They fill $P$ by order. For a nonzero scalar homomorphism use the last list member of nonzero image. Correct earlier members by multiplying on the right by powers of that member, then delete it. Leading positions of the survivors are unchanged, so the ordered products are still distinct and fill the kernel by its index. This proves the polynomial bound and gives the exact order throughout.

### A flag form of the identity

For this characteristic one can discard the graded basis vectors of the **source** flag. Use one canonically selected frame per tuple $F$ of complete source flags, for instance by echelon bases of the successive subspaces. Still use all target cosets. The contribution at $F$ is $[H:H\cap U_F]$ where $U_F$ acts trivially on all graded lines of $F$. The stabilizer of $F$ in $H$ modulo $H\cap U_F$ embeds in a product of multiplicative groups, of order prime to $p$. Hence all flags with $|H\cap U_F|<p^r$ lie in $H$-orbits of size divisible by $p$. The total flag count is a product of factors $1+q+\cdots+q^{i-1}$, so the residue of the new pair count is precisely $u$.

A small source-independent list of flags cannot guarantee even one surviving term. Realize $H=U_F$ on one space by naming the subspaces via inclusions and fixing each successive quotient with a linear map onto a pinned line. These auxiliary actions are forced. The only full flag on the original space preserved by $U_F$ is $F$, by the common fixed line and induction on the quotient. Thus a list covering every such input must project onto every possible original flag. This example allows easy recovery from the given data.

## Other primes

Suppose $\ell\ne p$. We construct $P$ from blocks of bounded dimension. For odd $\ell$ take $d$ the multiplicative order of $q$ modulo $\ell$. Write $n=dt+s$ with $0\le s<d$. Put a Sylow $\ell$-subgroup of $\mathrm{GL}_d(q)$ on each full block, permute the blocks by a Sylow $\ell$-subgroup of the symmetric group on $t$ letters, and fix the remainder. Indeed only multiples of $d$ contribute in the group order, with
$$
v_\ell(q^{dj}-1)=v_\ell(q^d-1)+v_\ell(j).
$$
For $\ell=2$ take $d=2$. The formula holds for the even exponents $2j$ as $q^2\equiv1\bmod 8$, and each odd exponent contributes $v_2(q-1)$. Include a Sylow two-subgroup on the residual line if present. Both valuation formulas follow by factoring powers of exponent prime to $\ell$ and expanding successive $\ell$th powers by the binomial theorem. Thus in either case the construction has the required order. Local groups can be fixed in advance. On a block of $\ell^i$ letters use iterated wreath products of cyclic groups of order $\ell$ permuting the $\ell$ equal children recursively. Taking disjoint copies according to the base-$\ell$ digits of $t$ gives the required symmetric group part by summing $\lfloor t/\ell^j\rfloor$ over positive $j$.

These groups act faithfully on the polynomial-size sets of nonzero vectors supported in single blocks of the individual vertices, including any residual subspace as a block. Dual vectors have the same property. Permutations there determine all matrices by their values on the basis. Use point stabilizer chains on this domain. For a unique representative of $aP$, minimize the columns of $av$ in order over $v\in P$. At each step the possible images of a basis vector are obtained from its orbit under the subgroup fixing earlier ones, followed by the current coset representative and $a$. The minimizing image leaves a coset of the next point stabilizer. All choices are deterministic with fixed ordering. This also gives canonical representatives modulo any supplied subgroup of $P$.

For (1), first impose each determinant equation on $v\in P$ after the scalar corrections from $a,b$. Each is a prescribed value of a homomorphism to $k^\times$ of bounded size. Find its image and representatives by closure, update the current solution and replace the subgroup by its kernel. Pull the tables back accordingly.

The remaining problem is color comparison in a permutation $\ell$-group. For each table use tuples of nonzero single-block arguments in its dual test spaces, colored by the scalar value of the tensor there. Include the table name. This is a polynomial-size set by bounded order. It includes the basis evaluations, so matching all colors is precisely the original condition. The vector domain for faithfulness may be retained with constant colors. Use the action on tests contragredient to the table action.

We give the needed special case of the [color algorithm of Luks](https://ix.cs.uoregon.edu/~luks/iso.pdf). Given a coset $zK$ and a $K$-stable test set, find the members matching colors there. In the intransitive case process the orbits successively, retaining the current solution coset. For a singleton just test the color. For a nontrivial transitive set choose a maximal proper invariant partition under coarsening. Starting from singletons, repeatedly try merging two classes, closing the equivalence under the generators, and accept any merge leaving more than one class until none works. The induced group on classes is primitive and an $\ell$-group. A central subgroup of order $\ell$ in that induced group is transitive since its orbits form a nontrivial invariant equivalence unless it acts trivially or transitively. Its centralizer on the classes is cyclic of order $\ell$. Thus there are $\ell$ classes and the kernel has index $\ell$. Split into the $\ell$ cosets of this kernel and process their classes successively. Combine successful solution cosets using one successful representative, their subgroup generators and differences from that representative. This works because the full solution set on a stable domain is itself a coset of a color stabilizer. The transitive step gives at most $\ell^2$ calls on sets of size $n/\ell$, and intransitive sizes sum to $n$. The number of calls is polynomial, for instance the sum of cubes of child sizes is at most the parent cube minus one at a nontrivial split.

For clarity the permutation list operations here require only polynomial space and time per node. Use tables of representatives of point images fixing the preceding points. Sift by correcting successive images on the left. A missing image adds a representative at that level. To complete the tables, compute orbits under the current representatives at and below each level, filling missing images. For each orbit representative $t$ and generator $s$ at that level or below, sift $\overline{st}^{-1}st$ at the next level, where the bar chooses the representative of the new image. Repeat upon insertion and include inverse generators in the orbit calculations. These differences generate the next stabilizer by telescoping any word. Starting by sifting the input generators, only quadratically many insertions are possible and all entries belong to the input group. At termination the tables give the group order by the product of orbit lengths and polynomial generating lists by their entries. The same telescoping rule gives generators for the kernels of the small quotient actions above. Thus the recursion returns actual maps and stabilizer orders as required.

## Normalization, search and further consequences

Binary witnesses use fixed-length codes with out-of-range strings rejected, including unique padding. Over a prime $\ell$, raising the witness count to $\ell-1$ by independent copies normalizes it to zero or one modulo $\ell$. For a prime power $\ell^c$ use an exponent divisible by $\varphi(\ell^c)$ and at least $c$. Combine the counts for the prime powers dividing $m$ by disjoint tagged choices with nonnegative constant multiplicities equal to the Chinese remainder idempotents modulo $m$. This proves the stated normalization for each fixed $m$.

An adaptive deterministic polynomial-time decision algorithm using a $\mathrm{Mod}_\ell\mathrm P$ oracle can be simulated at the residue level. Guess the unique purported vector of answers along a run, with unused positions forced to zero. Require acceptance and multiply the normalized counts for answers guessed yes and their complements for answers guessed no. The complement uses one unconditional choice and $\ell-1$ copies by disjoint union of the normalized predicate. Only the true transcript can contribute a unit. The number of factors is polynomial and the witnesses are concatenated, so this is again a polynomial witness predicate. The same argument works for a nondeterministic outer computation by retaining its own choices. Thus the oracle is low for this modular counting class. For the tensor decisions this works for every prime, so the prime-power and composite normalization also applies to their adaptive decision reductions.

An oracle for nonzero counts modulo $\ell$ recovers any residue by adding known constants. Apply (2) and the single-coset tests for all possible $j$ up to $\log_\ell|G|$. This gives the claimed valuation and unit digit. Given a nonzero count modulo $\ell$, impose successive bits of the witness code. At least one continuation has nonzero residue. This finds an accepted pair and hence a comparison by the local algorithm. The single-coset predicate at $j=r$ similarly gives $A$ for which $S_A$ is Sylow in $H$, with generators from the local calculation.

## A projection and a cross-comparison map from parallel queries

Let $k$ have characteristic $p$. Assign a polynomial-dimensional space $V_x$ to each object and a polynomial-time computable matrix $\rho(g)$ to each comparison, respecting composition and identity. Use the source and target groups $H,H'$ with homogeneous constraints and the comparisons $X$ with the requested determinant values. Suppose $X$ is nonempty. Use the coset predicate for $\ell=p$. At each $A$ compute the generators of $S_A$ by the local self-comparison test. Choose, by deterministic elimination, a projection $Q_A$ of $V_x$ onto $V_x^{S_A}$. For each accepted pair choose the comparison $g_{AB}$ given by the local algorithm. Form
$$
T_{xy}=\frac1N\sum_{(A,B)\ \mathrm{accepted}}\rho(g_{AB})Q_A
$$
over $k$. Equation (2) permits the division.

For fixed $A$ all comparisons inducing the same $B$ differ on the right by $S_A$. Thus the summands do not depend on the choice of comparison. Left multiplication by $H'$ permutes the accepted targets at $A$, so the image lies in $V_y^{H'}$. On $V_x^H$ every summand agrees with every genuine comparison, giving exactly the common action there after normalization. On a self-comparison with homogeneous conditions this is a projection onto $V_x^H$. Choosing $V$ to be a space of linear maps yields intertwiners. Taking the original spaces on a rigid pair recovers the entire comparison.

All these matrices use only polynomially many **nonadaptive** $\mathrm{Mod}_p\mathrm P$ queries. For each matrix entry sum its prime-field coordinates by accepting with the corresponding multiplicities on the pair witnesses. The number of queries to recover each such residue is bounded by $p$. Neither a preliminary Sylow search nor a valuation query is needed. The raw sum over all of $H$ can vanish on the entire representation.

In particular over $\mathbb F_3$ use the one-dimensional representation given by any determinant product $\chi$, with ordinary unrestricted comparison as the pair predicate. The result is its common sign when $\chi(H)=1$ and zero when both signs occur. Indeed the target fixed space in the latter case is zero, and $Q_A=1$ always since $S_A$ is a three-group. Each summand is just $\chi(b)\chi(a)^{-1}$ on an accepted pair. This gives a formula for the entire affine sign space of a three-slot tensor using only the seven nonempty products and the ordinary pair count. In binary notation the products of fixed sign are the annihilator of the automorphism image. Their values give the equations of its translated affine space. The all-special-linear target is feasible exactly when it satisfies those equations.

## A single ternary coefficient

For $k=\mathbb F_3$ use the flag predicate twice independently. Encode its deterministic Boolean verifier by a polynomial-size circuit over $k$ with a ternary variable for each input bit and gate. Require each input to be Boolean, for example by the indicator $1-(b(b-1))^2$. Use factors $1-(z-f)^2$ for each gate equation $z=f$, with gate arity at most two and polynomial gate expressions of degree at most two. Require output one. Every accepted binary input has exactly one legal extension. For the product $J$ of all these factors and $a$ variables the answer is
$$
(-1)^a [u_1^2\cdots u_a^2]\operatorname{rem}_{u_i^3=u_i} J .
$$
Indeed the ternary sum extracts this coefficient. The degree, number of variables and circuit size are polynomial. This coefficient is the exact zero or one answer **including at stabilizer orders divisible by arbitrarily high powers of three**. The gate factors encode the coset test and are additional arithmetic constraints. They are not ordinary isomorphism arrows.

The class bound gives a comparison with the [SPP theorem for graph isomorphism of Arvind and Kurur](https://eccc.weizmann.ac.il/eccc-reports/2002/TR02-037/index.html). Here the counting predicates can depend on the modulus. No single gap function with exact integer values zero and one is constructed. In particular we claim neither SPP membership by this argument nor the unrestricted reduction to ordinary TI.
