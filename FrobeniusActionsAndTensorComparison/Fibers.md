# Comparing differences on moving sets of coordinates

## 1. Results

The lengths and multiplicities of corrected Frobenius cycles can both be arbitrary in the following reductions. One criterion uses the group induced on the cycles, including cases where cycle permutations lift only with unknown rotations. A second criterion uses how the cycles meet in individual coefficient rows. The first works even for unrestricted interactions. The second needs no group computation to check its hypothesis.

Use the geometric line hypotheses and conventions of [Compression, Sections 1–5](../TensorComparisonBeyondBoundedIncidence/Compression.md). In particular, smooth geometric stabilizer schemes with one-dimensional torus weight spaces in each named space suffice. Use the corrected Frobenius $\tau$ on lines, the signed coefficient incidence matrix $B$ and the full exponent matrix

$$
                     A=\binom{B}{P_\tau-qI}.
$$

For each residual prime $s$ the modulus $h=s^b$ is polynomial in the explicit input length $N$, and $s\nmid q$. Permitted support matches preserve the rows and columns with their incidence data. Their coefficient test is the ordinary colors and

$$
             d=y-\pi x\in K_h,\qquad
             K_h=(\operatorname{im}_{\mathbb Q}A\cap\mathbb Z^m)\bmod h .     \tag{1}
$$

Here $m$ is the number of rows, including arrows. The coordinates of $x,y$ are the given marked residues. Different tests below can be used at different primes.

**Theorem 1.** Get a match and generators on the unweighted support by GI, returning zero if none exists. Identify the two supports using that match. One may also impose any of the required ordinary colors before doing this. Let $P$ be the common support group and $Q$ its image on the set of cycles of $\tau$. Either of the following conditions suffices for a polynomial-time reduction of the exact comparison count to GI and complete finite-field factorizations.

1. Generate $D\triangleleft Q$ by all elements moving at most $t$ cycles, for a fixed $t$. Require that the orders of the nonabelian composition factors of $Q/D$ be bounded by a fixed constant.
2. For every ordered tuple of at most $t$ cycles, let $S$ be the set of cycles fixed individually by the tuple stabilizer in $Q$. Generate $D$ by the subgroups of $Q$ supported inside the various $S$. Use the same test on $Q/D$. This includes simultaneous movements in many synchronized copies.

One may even replace $S$ in the second test by the union of all orbits of the tuple stabilizer on which it induces groups with nonabelian composition factors of bounded order. Arbitrarily many cycles can then move in a single generator. There need be no section of $P\to Q$. Section 4 explains the quotient test and a more general version.

For example, if $Q$ contains the independent alternating groups on the members of a system of blocks, and its action permuting the blocks has bounded nonabelian factor orders, the first test works with $t=3$. Indeed three-cycles generate the indicated alternating groups, and modulo them the kernel on blocks is a subgroup of a product of groups of order at most two.

**Theorem 2.** For each residual prime choose a polynomially bounded power $w_0$ of $s$ at least the number of lines. Call a cycle of length $k$ large at this prime if $s^{v_s(q^k-1)}>w_0$. It suffices that each coefficient row meet at most two distinct large cycles at that prime. There is no restriction on how often the other cycles occur in a row, or on the permutations of cycles of any length. A single pair of graphs suffices for the coefficient and arrow test under this hypothesis. Section 5 gives an extension by separating the rotation characters, allowing many large cycles in one row.

Over a fixed field a sufficient condition is that in every row and for every three distinct cycles met there, the greatest common divisor of their lengths be at most $c\log_2 N$, for a fixed $c$. This permits long cycles in every named space. In particular for single three-tensors it suffices to have logarithmic lengths in just **one** of the three spaces. In variable fields one may use $q^g\le N^c$ for the indicated greatest common divisors $g$.

Indeed if three large cycles of lengths $k_i$ occurred together, their common divisor $g$ would satisfy

$$
         s^{v_s(q^g-1)}
           = \min_i s^{v_s(q^{k_i}-1)}>w_0 ,
$$

by the Euclidean algorithm for $q^k-1$. Round the corresponding polynomial bound up to a power of $s$, increasing it to cover the number of lines. For the single three-tensor with three distinct named spaces the common divisor is at most the length in the specified space.

On any of these domains use [Compression, Section 5](../TensorComparisonBeyondBoundedIncidence/Compression.md) on the resulting permutation coset to impose simultaneous determinant products and convert to the exact rational count. This works for GL and SL. In polynomially bounded characteristic the arithmetic is deterministic polynomial time. At arbitrary characteristic one can use the unique sorted complete factorization transcript. On the fixed-field greatest-common-divisor domain, both decisions are GI-hard already on single concise three-tensors by the split encoding of [Descent, Section 9](../TensorStabilizersByFlagsAndWeights/Descent.md). Choose the constant large enough to include length one. Thus each of the two-sided unambiguous polynomial-time placements on this domain is equivalent to that of GI and to total unambiguous polynomial-time counting, with zero on test failure. The same equivalence holds on the union with the other test domains. No two-sided unambiguous placement of unrestricted GI is assumed in constructing the reductions.

## 2. A graph for a local image test

Here and in the next section a symmetry group acts by permutations on rows and columns and preserves a rational matrix. No column rank hypothesis or row order is needed. Clearing a common denominator does not change the rational image. Write $\Gamma$ for a family of groups whose nonabelian composition factors have bounded order, with a fixed uniform bound. Subgroups also have bounded nonabelian factor orders, by intersecting a composition series with the subgroup and refining. We may enlarge the bound once, or use the equivalent condition of bounding factor orders throughout.

**Lemma 3.** Given a matrix $M$ with $r$ rows, a group of matrix symmetries, and modulus $h=s^b$ of polynomial size, suppose the group induced on the rows belongs to $\Gamma$. Then the relation

$$
            v\in(\operatorname{im}_{\mathbb Q} M\cap\mathbb Z^r)\bmod h
$$

can be imposed on translation offsets of $h$-cycles in a polynomial-size graph. The construction respects every given symmetry.

**Proof.** We include the argument since an order of the entire set of summands need not have polynomial orbit. Put $L=\operatorname{im}_{\mathbb Q}M\cap\mathbb Z^r$. Obtain an integral endomorphism $f$ of $\mathbb Z^r$ killing $L$ and inducing the identity modulo $L$, using a basis extending a basis of this saturated lattice. Average its entries on each group orbit on ordered row pairs. This gives the rational group average without enumerating the group. Multiply by the least common multiple $D$ of those orbit sizes to obtain an integral $F$. It kills $L$ and induces multiplication by $D$ on the quotient, since every conjugate of $f$ induces the identity there. Put $a=s^{v_s(D)}\le r^2$, treating the empty domain separately. As in [Compression, Sections 3 and 7](../TensorComparisonBeyondBoundedIncidence/Compression.md),

$$
              v\in L\bmod h
              \quad\Longleftrightarrow\quad
              \exists V\equiv v\bmod h,\quad FV=0\bmod ha .
$$

One direction uses an exact lift. In the other pass to the free quotient by $L$ and cancel the $s$-part of $D$. All lattice bases and changes of basis have polynomial bit cost by [Kannan and Bachem](https://doi.org/10.1137/0208040).

For one representative output row take its point stabilizer and partition the summands by its orbits. Order these orbits arbitrarily as a list of sets. On each orbit take an invariant hierarchy of partitions as follows. A transitive action has a maximal proper invariant block system or is primitive. A maximal proper system here means one with primitive action on the blocks. For a primitive action take singleton blocks. Recurse inside a block with its setwise stabilizer, transporting the construction to the other blocks by group elements. The stabilizer is transitive on its block, and the transported hierarchy is independent of those choices. Stop at singletons. Block systems can be found by taking the invariant equivalence closure of a pair of points and passing to a quotient when the partition is nontrivial and proper, repeating until the quotient is primitive. If every distinct pair generates the universal relation the action is primitive.

For each node with $j$ children the induced action of its stabilizer on these children has order polynomial in $j$ by [Babai, Cameron and Pálfy, *On the orders of primitive groups with restricted nonabelian composition factors*](https://doi.org/10.1016/0021-8693(82)90323-4). Thus take the whole orbit of a chosen order of the children. At that node impose that its output is the sum of the child outputs, using one chain of ternary additions for every order in this orbit. All orders at a node share the **same child outputs**. The lower subtrees are built once, so the sizes add over nodes. Use scalar multiplication at leaves for the entries of $F$ and add the orbit sums in their fixed order. Transport this construction to every output row in the original group orbit, and do this for every output orbit.

Use directed cycles of length $ha$ with the graphs of reduction and scalar multiplication, and ordered addition tables as in [Corrections, Section 3](../TensorComparisonWithLargeSmithFactors/Corrections.md). Mark zero on required zero outputs. For each output row bind its private sum tree to that row. Bind its leaves to the corresponding input positions and each order to its node and ordered children. The descendants' leaf sets distinguish the nodes. A compatible symmetry therefore transports these equations, and an isomorphism must satisfy them by the actual tables of triples. The ordered relations have bounded arity and the usual incidence encoding gives a colored graph. This proves the lemma. $\square$

## 3. Local differences force a trivial action on the error

Take an equivariant family of column subsets $S$ indexed by ordered tuples of positions of bounded length. The positions may include the forced vertices for Frobenius cycles, linked by membership to their lines. Use the pointwise stabilizer of the indexing tuple, which may be smaller than the setwise stabilizer of $S$. Assume its action on $S$ belongs to $\Gamma$. An ordered list of positions inside $S$ is unnecessary.

For each $S$ write $a_i$ for the full rows of $A$ and take the following matrix of **distinct** row differences,

$$
                   M_S=\{a_j-a_i\mid \operatorname{supp}(a_j-a_i)\subseteq S\}.
$$

Index each distinct difference by its set of ordered pairs $(i,j)$ witnessing it. Its permutation is therefore forced by that of the support. The action on these distinct differences factors through the action on $S$, even if the action on the pairs themselves is large. Impose on $d$ the following conditions.

* For each listed difference, the value $d_j-d_i$ must be the same for all pairs representing it.
* The vector of those values must belong to the reduction modulo $h$ of the saturated column image of $M_S$.

The first condition uses subtraction tables on the offsets. Use Lemma 3 for the second, first for one representative tuple and then by transport. Every tuple stabilizer preserves the construction. All copies use common original row offsets, and all other variables are private. Mark the original cycles at the supplied source and target residues to obtain $d$ over a comparison. The resulting graph represents exactly membership in a subgroup $R\le(\mathbb Z/h)^m$ preserved by $P$, defined by the two tests for all $S$. Its generators are also computable directly by linear congruences.

**Lemma 4.** We have $K_h\le R$. If $g\in P$ fixes every column outside some $S$, then $g$ acts trivially on $R/K_h$.

**Proof.** An exact integral vector in the rational column image gives all required difference values from one rational preimage. This proves the inclusion by reduction. Conversely, for a particular $S$ and $d\in R$ a rational column $z_S$ exists such that each listed difference has integral evaluation on $z_S$ reducing to $d_j-d_i$. This follows from the second condition and uses the same $z_S$ for the entire list. Put $u=Az_S$, which may be nonintegral. If $g$ fixes the complement of $S$, every $a_{g^{-1}i}-a_i$ is supported in $S$. Hence

$$
             gu-u\in\mathbb Z^m,\qquad gu-u\equiv gd-d\bmod h .
$$

The rational column image is stable under $g$, so $gd-d\in K_h$. $\square$

More generally one can use a tuple-indexed rational subspace of row vectors in place of a coordinate set $S$. Take all differences lying in the subspace and require that the indexing stabilizer act on their distinct values as a permutation group in $\Gamma$. The same proof works for any $g$ for which all $a_{g^{-1}i}-a_i$ lie in that subspace. For the coordinate theorem only pointwise stabilizers of columns are needed.

## 4. Removing the error and proving Theorem 1

Let $N_0$ be generated by the pointwise stabilizers in $P$ of the complements of the chosen sets $S$. It is normal by equivariance and is computable by permutation group operations. By Lemma 4 it acts trivially on every error group $E=R/K_h$. We first prove that it suffices to have $P/N_0$ in $\Gamma$.

Obtain by GI the coset of graph comparisons for the simultaneous relaxed tests, or conclude emptiness. Use the standard individualization procedure for a match and generators, projecting to the support. Pull the target back by one match. For the resulting source group $J\le P$, the displacement $c(g)=gx-x+K_h$ and the required displacement $y-x+K_h$ lie in $E$ by construction. The law $c(gu)=c(g)+g c(u)$ gives the affine action on $E$. It remains to send zero to the required displacement in every factor. This reduction is as in [Corrections, Lemma 2](../TensorComparisonWithLargeSmithFactors/Corrections.md).

The linear image on $E$ is a subquotient of $P/N_0$ and belongs to $\Gamma$. The affine image over it has abelian kernel. For clarity, a faithful permutation action of polynomial degree for the abstract quotient $P/N_0$ need not be constructed. Filter $E$ by its multiples by $s$. In each remaining coset after satisfying the earlier layers, pull the target back by the representative. The new source group has displacements in the current term, as does the target difference. Modulo the next term they give affine vector transport over $\mathbb F_s$. A last homogeneous coordinate realizes this as an ordinary matrix action. It is a homomorphic image of the current permutation group, with bounded nonabelian factor orders. Every prime divisor of its order is bounded by the faithful permutation degree upstairs. The matrices on the quotient layer are computable by normal forms.

For this image the vector stabilizer algorithm of [Miyazaki, Theorem 4.1.2(i)](https://www.cs.trincoll.edu/~miyazaki/eugene.pdf#page=59) takes polynomial time. A vector transport decision follows by taking two independent copies and an interchange and testing whether the stabilizer of the pair of vectors has a generator exchanging copies. The degree doubles and the extra prime is at most two. This gives a decision procedure **also on every subcoset upstairs**, by changing the target by the inverse of its given representative and taking the matrices of the subgroup generators. To get a representative upstairs, fix successive point images, testing those subcosets by this decision procedure. To generate the homogeneous stabilizer upstairs, at each level of a fixed pointwise stabilizer chain take one successful extension per attainable next image with previous points fixed, using the homogeneous target. These generate by successive stripping. Thus no inversion of the matrix representation is needed. Continue with the single surviving coset, or stop on emptiness. The number of layers and moduli is polynomial.

One can test the quotient bound without representing the quotient faithfully. Compute a composition series of $P$ by [Luks's algorithm](https://ix.cs.uoregon.edu/~luks/compfac.pdf) and project it modulo $N_0$. For successive subgroups $P_i\ge P_{i+1}$ compare the orders of $P_iN_0$ and $P_{i+1}N_0$, given by generators. The factor is either trivial or the same simple group by simplicity. For a surviving factor above the size cutoff, testing commutators of generators for membership in the next subgroup determines whether the factor is abelian. These group operations use [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0).

Now choose the column sets for Theorem 1. Take all lines in the indicated unions of cycles. For the first test take all ordered tuples of at most $t$ cycles and just the union of those cycles. For the second take the unions determined by their stabilizers. In each case the tuple stabilizer acts on the selected cycles as a group in $\Gamma$. Its kernel on the cycles acts on their lines by rotations, since it commutes with $\tau$. This is an abelian subgroup of a product of cyclic groups. Thus the action on the selected lines is in $\Gamma$ as required for Lemma 4. All the selections and stabilizer tests are polynomial for fixed bounds. For the enlarged second test one checks the action on each orbit by composition factors. The action on the union embeds in the product of the selected actions.

**Lifts with rotations.** For each selected cycle set $S_0$ let $D_{S_0}$ be the subgroup of $Q$ supported there. Its full preimage in $P$ acts outside the corresponding set of lines by rotations. Consequently the commutator subgroup of that preimage fixes every outside line. It therefore belongs to $N_0$ and projects onto $D_{S_0}'$. In the first test the $D_{S_0}$ generate exactly the group of bounded-support moves in the statement. In the second they generate $D$ by definition. To conclude that the image of $N_0$ removes all the large factors one must also account for interactions between different sets.

For any two selected sets take their union, indexed by the concatenation of their defining tuples with the break recorded. Include the difference tests for these unions from the start. The stabilizer still induces a group in $\Gamma$ on this union, by restriction to the two constituent sets. Two elements lifted from $D_{S_0}$ and $D_{S_1}$ commute outside the union since both act there by rotations. Their commutator lies in the resulting $N_0$. Thus modulo the image of $N_0$ all generators of $D$ commute. The residual quotient of $Q$ is an extension of a quotient of $Q/D$ by an abelian group. The additional kernel upstairs is a quotient of a group of rotations. Hence $P/N_0$ belongs to $\Gamma$, proving Theorem 1. $\square$

The proof allows the support action to be arbitrary on the complement of each individual selected set. For instance, suppose the action on the cycles is the simultaneous action of a single alternating group on many named copies of its natural set, possibly together with fixed cycles. Three specified indices in one copy force the corresponding cycles to be fixed in every copy by the tuple stabilizer. The second test then captures the three-cycles acting in parallel without any bound on the number of copies or any alignment of their origins.

## 5. Meeting only two cycles at a time

Here is the independent proof of Theorem 2. Localize at the given prime $s$, with $\Lambda=\mathbb Z_{(s)}$. Let $L$ denote the row lattice of $A$ over $\Lambda$ and let $L_2$ be the sum of its sublattices of vectors supported on at most two coordinates. All arrow rows belong to $L_2$. A sufficient condition is

$$
                             wL\subseteq L_2                 \tag{2}
$$

for a polynomially bounded power $w$ of $s$, by [Local presentations, Theorem 1](../TensorComparisonWithLargeSmithFactors/Local.md) with empty distinguished set and relation length one. In that theorem if $w$ kills $L/L_2$, each generator multiplied by $w$ is already an individual relation modulo $L_2$. Thus the short-relation quotient is killed by $w$ as required.

Quotient the full row ambient module by the sublattice generated by the arrows. The result is

$$
                U=\bigoplus_i \Lambda/(q^{k_i}-1)
$$

with one summand per cycle of length $k_i$, since $e_{\tau j}=q e_j$ in this quotient. Use any origin on each cycle to give its generator. Write $\bar L$ for the image of $L$. Any member of $\bar L$ supported on at most two cycle summands belongs to the image of $L_2$. Indeed, lift on the two chosen origins and use that the full arrow sublattice belongs to $L$. If each coefficient row meets at most two large cycles, its image multiplied by $w_0$ has this form. This proves (2) with $w=w_0$ and hence Theorem 2. $\square$

### Rotation characters

Use the support group and let $H$ be its kernel on the set of cycles. Take $w_0$ as in Theorem 2. On the large cycles attach the following characters of $H$, where $t_i(g)$ is the number of steps by which $g$ rotates cycle $i$.

* For odd $s$ use $\chi_i(g)=q^{t_i(g)}\bmod s$ in $\mathbb F_s^\times$.
* For $s=2$ and $q\equiv1\bmod4$ use the trivial character.
* For $s=2$ and $q\equiv3\bmod4$ use $\chi_i(g)=(-1)^{t_i(g)}$. Large cycles in this case have even length, since an odd length gives valuation one and $w_0$ may be taken at least two.

**Proposition 5.** The same graph reduction holds if in each row at most two distinct large cycles of **each individual character** are met. There is no bound on the total number of large cycles met in a row. For the test it suffices to compare character values on generators of $H$. Only the group on the common support is needed. One can alternatively check condition (2) directly on the lattice without using any group.

**Proof.** For odd $s$ put $e=\operatorname{ord}_s(q)$ and $a_0=v_s(q^e-1)$. Every large cycle has length divisible by $e$ and

$$
                     v_s(q^{k_i}-1)=a_0+v_s(k_i).
$$

This follows by factoring off powers of $s$ in the exponent and applying the binomial expansion, since $s\nmid e$. Thus on $w_0U$ every cyclic coordinate is killed by $s^{a_0}$, and its rotation multiplier depends only on $\chi_i(g)$. Indeed two powers of $q$ equal modulo $s$ differ in exponent by a multiple of $e$ and so are equal modulo $s^{a_0}$. For different characters, some $g$ has multipliers differing by a unit.

It follows that the projection of any $v\in w_0\bar L$ to a single character class belongs to $w_0\bar L$. For a target character $\chi$ and any other character $\psi$ choose $g$ distinguishing them and take the operator

$$
                 (g-\lambda_\psi I)/(\lambda_\chi-\lambda_\psi)
$$

where $\lambda_\chi,\lambda_\psi$ are the corresponding powers of $q$ for $g$, chosen on one representative cycle of each class. This operator fixes the target components and kills the components of the other class. It preserves $w_0\bar L$ since $H$ preserves the row lattice and the denominator is a unit. Multiplication over the other classes gives the projection. Applying it to each original row multiplied by $w_0$ proves (2), since each resulting piece is supported on at most two cycles.

For $s=2$ and $q\equiv1\bmod4$ the single character case is Theorem 2. For $q\equiv3\bmod4$ and even $k_i$, factoring differences of squares gives

$$
                v_2(q^{k_i}-1)=v_2(q+1)+v_2(k_i).
$$

Thus the action on $w_0U$ is exactly by the indicated signs. For one target character $\chi$ choose $l=\lceil\log_2(2m)\rceil$ elements $g_j$ of $H$ separating it from all other characters. Such a list exists because for each other character exactly half of $H$ separates it from $\chi$, and fewer than $m$ other characters must be distinguished. Counting tuples missing at least one gives a proportion at most $m2^{-l}<1$. Then

$$
                 \prod_{j=1}^l (I+\chi(g_j)g_j)
$$

is $2^l$ times the desired projection on $w_0U$. The same two-coordinate argument gives (2) with $w=2^l w_0\le4m w_0$. The choice of separating elements is used only in the proof, and the local graph construction does not guess them. $\square$

### Scope

These tests do not impose bounds on the incidence degrees or require small fields. The two-cycle rule can hold on the row lattice even if the action tests fail, and the action argument does not impose any restriction on which cycles occur together in a row. The conclusions above give sufficient domains for the graph reduction. They do not establish the reduction on all geometric line systems, or an unconditional two-sided unambiguous polynomial-time upper bound on the GI-hard domains.

## 6. Applying the symmetry test only to active cycles

There is a direct combination with [Frobenius phases, Lemma 2](Prime.md). Choose the polynomial cutoff of that lemma separately at each prime. Then Theorem 1 needs the group test only on the **active** cycles. All cycle permutations outside that action are unrestricted. For instance the action on the active cycles may contain all even permutations within each named length and space and need have no splitting through the rotations. The action on the other lengths can be unrelated. One may use the action on active cycles from the graph of the phase construction before adding the local difference tests.

**Proof.** Keep the full comparison graph with its free terminal cycles. Use one identification to put the graph on a common copy, with group $G$ obtained by GI. At prime $s$ the phase lemma requires the terminal offsets modulo $hw$ to be in the reduction of the saturated rational column image of

$$
                              \binom{w B_0\ell}{I}.
$$

Here the columns are the active phases and the rows comprise the distinct coefficient vectors from the phase construction together with the phases themselves. The row permutation is forced by the column permutation. The rational matrix respects these permutations. An active cycle is partitioned into its phases, and an element fixing that cycle setwise permutes its phases by a rotation. Thus the proofs of Sections 2–4 apply to this matrix, using the image of $G$ on phases, with its quotient on active cycles. A cycle with just one phase causes no difficulty. The empty phase set has trivial image.

Add the difference tests as graph relations on the existing terminal offsets instead of marking any new starting points. Keep the full graph group, since offsets may vary between extensions of the same support map. In the resulting graph the translations of every remaining map on the terminal cycles belong to $R$. For a chosen identification $f$ write $\pi_f$ for its terminal row permutation and $d_f$ for its offset. For a source automorphism $g$ the new offset is $d_f+\pi_f d_g$. Thus modulo $K_{hw}$ the affine action of source maps must send zero to $-\pi_f^{-1}d_f$. The linear part is still induced by the phase action. Its image on the error group has bounded nonabelian factor orders by the same commutator argument, and the additional translation kernel is abelian. Use the successive layer computation of Section 4 on the full graph group. Finally project to the original support. By the equivalence in the phase lemma, the projected answers are exactly the feasible comparisons. Independent attachments and successive affine corrections work for all these primes together. $\square$
