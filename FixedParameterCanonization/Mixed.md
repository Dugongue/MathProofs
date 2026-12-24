[Proof index](README.md) · [Sources](Sources.md)

<a name="sec-mixed"></a>

# 2.1 · Canonical values at a homogeneous leaf

This section concerns a fixed action. All vector spaces, bases, ordered permutation domains and maps defining the action are part of the common data. A canonical image of an object belongs to its orbit and is constant on that orbit. We also return the coset of all elements taking the object to this image. Actions are on the right. The order used for comparing subspaces is the order of their reduced echelon matrices in the common coordinates.

<a name="lem-mixed"></a>

### Lemma 2.2

Take a homogeneous leaf of the ordinary vector problem of [YCL, Definitions 7.5, 7.14 and 7.19](Sources.md#ycl), of dimension $`m`$ over its endomorphism field $`E`$ of characteristic $`p`$. Thus the action $`\rho`$ of $`H`$ is absolutely simple, and homogeneous along the chosen chief series. The group is given on a permutation cover, as a section of a group in $`\widehat\Gamma_d`$. The module has a permutation source on $`a`$ points in the sense of [YCL, Definition 7.14](Sources.md#ycl). In particular this allows the indicated restrictions, subquotients, scalar changes and finite sums starting with an elementary abelian normal section of a permutation group. Write $`N`$ for the input length including the degree of the cover and $`p`$ by value, and suppose $`a\le (2^{O(\log^2(d+2))}N)^{O(1)}`$ with fixed absolute constants.

One can form a table with $`(m+2)^{O(1)}`$ rows, with a fixed action on its labels and genuine linear maps on its entries. Its value at $`\alpha`$ on input $`x`$ is

```math
z_\alpha=x^{\otimes 4}\pi_\alpha\in W_\alpha .
```

The list determines $`x^{\otimes 4}`$. For any given subgroup of $`H_\alpha`$, one can canonize a vector of $`W_\alpha`$ under that subgroup and return all maps to its canonical image in deterministic time

```math
2^{O(d\log^7(d+2))} N^{O(1)} .
```

Here the subgroup is given by compressed generators on the same cover, or its description length is included in $`N`$. This bound also pays for the table construction. The entry algorithm makes no table canonization requests. Canonizing the entire table under $`H`$ would suffice to canonize $`x`$ with its full transporter within the same additional time bound.

We prove the lemma using the restricted coordinates of [YCL, Chapters 7, 23 and 24](Sources.md#ycl). The main point is to canonize the mixed action at a single label. The cost in $`d`$ will come from explicitly arranging small sets of positions. We give the details of which groups are allowed to move the data at each step.

## Two conventions about canonical images

For $`J\le S`$, write $`S`$ as the disjoint union of $`rJ`$. To canonize an object $`X`$ under $`S`$, canonize each $`X^r`$ under the *same* $`J`$, take the least image and retain every branch giving it. Prepend $`r`$ to the corresponding transporters. Indeed the list of $`J`$-orbits with multiplicities depends only on the $`S`$-orbit. The union of successful pieces is a coset, since it consists of all maps to one object. To compress it, take one representative $`u`$ and generate the subgroup from the differences $`u^{-1}v`$ of representatives and the right-hand subgroups of the pieces written $`vJ_v`$. The coset is $`u`$ times this subgroup.

For a list with individually fixed indices, first canonize the first entry and apply one successful map to the whole list. Continue under the stabilizer of that canonical entry, and repeat. Different choices of a map leave the remaining list in a single orbit under the next group. This argument also applies to a sequence of equivariant functions of $`X`$, provided the functions already treated keep their values under the current group. At each stage we obtain a coset of all maps meeting the constraints so far. The next group is the stabilizer on the *image* side. We use fixed encodings of subgroups, so later choices are independent of generators produced by a search. For example, on an ordered permutation cover take the full ordered base and, at each level, for each possible image of the next point take the lexicographically first element of the corresponding coset. Successive point stabilizations find it in polynomial time. For a section use the full inverse image. Other elementary operations on presentations use [YCL, Chapter 3](Sources.md#ycl).

## Choosing a span modulo a commuting algebra

Let $`V`$ be a finite-dimensional space over an explicit finite field $`F`$ of characteristic $`p`$, and $`C\le\operatorname{End}_F(V)`$ a unital algebra. For a subspace $`U`$ we need an actual canonical image $`\overline U`$ under $`C^\times`$, and a unit taking $`U`$ there. Here and below $`p`$ is charged by value. The following construction is polynomial in the explicit data.

Use the direct sum of three tagged spaces $`C,V,U`$ with the three projections, and the following ordered list of maps extended by zero on the other summands.

```math
C\longrightarrow C,\quad a\longmapsto ba,\qquad C\longrightarrow V,\quad a\longmapsto va,\qquad U\hookrightarrow V .
```

Use all $`b`$ in a fixed basis of $`C`$ and $`v`$ in a fixed basis of $`V`$. A simultaneous intertwining isomorphism respects the summands. On $`C`$ it is right multiplication by the image $`c`$ of $`1`$, since it commutes with the left multiplications. Thus $`c\in C^\times`$. Evaluation of the second family at $`1`$ gives the map $`v\mapsto vc`$ on $`V`$. The last arrow requires $`Uc=U'`$, and conversely every such unit extends to an isomorphism.

Apply simultaneous conjugation canonization to this ordered tuple [QS, Corollary 1.2](Sources.md#qs). The stated Las Vegas bound there charges only $`\log |F|`$. In our cost model use deterministic finite field factorization and matrix algebra structure in place of the randomized routines of [QS, Theorems 3.2 and 3.4, and the discussion after Theorem 1.1](Sources.md#qs). The required outputs are roots in an explicit extension, the radical, the simple direct factors or an explicit matrix model of a simple algebra. These are available by [YCL, Sections 5.1–5.5 and Proposition 5.16](Sources.md#ycl) in deterministic polynomial time with $`p`$ by value. This substitution preserves the tuple algorithm's independence of the choices made in these routines.

Read the three tagged summands from the canonical tuple using echelon bases. On the first two, match the fixed maps back to the original $`C,V`$ by deterministic module isomorphism [YCL, Propositions 5.15 and 5.16](Sources.md#ycl). For this operation the algebra can be taken to be the one generated by the two systems of matrices acting diagonally on their direct sum. The chosen identification depends only on the canonical tuple and the fixed data. The image of the last arrow in the identified $`V`$ is $`\overline U`$. The preceding intertwiner argument shows that it is in the required orbit. Find a correcting unit by [YCL, Proposition 6.32](Sources.md#ycl). This also handles $`U=0`$ by taking the identity.

## The mixed problem and a fixed partition

We use the ambient groups of [YCL, Definition 6.34](Sources.md#ycl). There are $`k`$ positions. Some are letters in disjoint alternating groups. The others carry local groups $`L_j`$, with permutations allowed among positions of the same type $`\Lambda_j`$. The full ambient group is

```math
\widehat G=\prod_i\operatorname{Alt}(\Omega_i)\ \times\ \prod_j (L_j\wr\operatorname{Sym}(\Lambda_j)).
```

The given actual group $`H_0\le\widehat G`$ can impose arbitrary relations among these actions. Local groups have explicit regular fibers. The ambient group acts projectively on $`V`$ by lifts $`\rho(g)`$, commuting with $`C`$. Lifts of disjoint local wreath moves commute as matrices. We seek a canonical image of the cyclic space $`xC`$ under $`H_0`$. The zero space has the whole group as stabilizer. By [YCL, equation (6.48)](Sources.md#ycl), two generators of the same cyclic space differ by a unit of $`C`$. All our choices for this problem must therefore give the same image for such generators.

We need only the following parameters of the coordinate cover in [YCL, Proposition 24.8](Sources.md#ycl). Take $`d\ge5`$ by increasing it if necessary. There is a bound $`u\ge\max(5,k)`$, and with $`R=\lceil\log_2(d+u+2)\rceil`$ the log orders of the local groups are at most $`cR^2`$ for an absolute $`c`$. The actual position image lies in $`\Gamma_d`$ as defined in [YCL, Chapter 3](Sources.md#ycl), so its nonabelian composition factors embed in $`\operatorname{Sym}(d)`$. Each local group is given either as a permutation group of degree $`w_i`$, or as a subgroup of $`\operatorname{GL}(s_i,Q_i)`$ with $`Q_i`$ a power of $`p`$ and $`w_i=s_i\lceil\log_2 Q_i\rceil`$. Give each letter weight one. Write $`W=\sum_i w_i`$, including repetitions over positions. Trivial groups may always be given degree one. Denote by $`M`$ the size of these explicit data, including $`p`$ and the regular fibers. We will use time

<a name="eq-mixed-cost"></a>

**(2.3)**

```math
2^{O(W+u+d\log^7(d+2))}M^{O(1)} .
```

Put $`b=d\lceil\log_2(d+2)\rceil`$. We first pass to a subgroup of index $`2^{O(k)}`$ preserving each member of a partition into blocks of size at most $`b`$. On each orbit of the position image, build a tree by taking a maximal proper block system, allowing singleton children, and continuing inside each block under its setwise stabilizer. Transport the chosen systems to all siblings. This gives a group action on the tree, with equal numbers of leaves below siblings and primitive action of each node stabilizer on its children [YCL, Lemma 3.1 and proof of Lemma 7.27](Sources.md#ycl). Stop at the first nodes of size at most $`b`$. Fix the resulting terminal blocks individually as sets.

To bound the index, multiply the orders of the child actions over all internal nodes. This is an upper bound by fixing successive levels and restricting to the children. At arity $`j>d`$ the primitive group cannot contain $`\operatorname{Alt}(j)`$. Otherwise it has a simple section of order $`j!/2>d!`$, contrary to closure under sections [YCL, Lemma 3.12](Sources.md#ycl). Hence its order is at most $`4^j`$ by the primitive order estimate used in [YCL, Lemma 7.27](Sources.md#ycl). The sum of all arities is at most $`2k`$. At arity $`j\le d`$ each child has more than $`b/d`$ leaves. In the forest retaining only nodes of size greater than $`b/d`$, every such node still has all its children. Every internal node in this retained forest has either all its children or none, by equality of sibling sizes. Its leaves are disjoint sets of size greater than $`b/d`$, so the sum of the arities in question is at most $`2kd/b`$. Charging $`j\log_2 d`$ for these nodes gives log index $`O(k)`$.

Refine the ambient products along the terminal blocks. For alternating groups impose even parity on every nonempty piece and fix pieces of size below five pointwise. This costs index at most $`48^k`$ and allows us to omit fixed small pieces. For local wreath products give different blocks different types. All resulting ambient generators act by the old lifts. Disjoint alternating pieces commute in the lifts because the scalar commutator with a fixed commuting element is a character on a perfect group. Apply the coset convention above once, with the same restricted group for all branches. The required cosets can be traversed by generator search with membership given by the block, sign and point conditions. In the rest of the argument every terminal block is fixed setwise, and a union of whole blocks splits the ambient group into two commuting products.

## Canonizing the tests of a fixed batch

Keep $`u,R,b`$ fixed throughout. Let $`t`$ be the maximum of $`1`$, $`\lceil\log_2(u+1)\rceil`$ and the rounded-up local log orders. At a recursive node let $`H`$ denote the current actual group on the remaining positions, with the corresponding ambient factors, space $`V`$, lifts and commuting algebra $`C`$. A batch $`B`$ will be a nonempty union of whole remaining blocks. The choice and size are specified below. Write the ambient group as $`M_B\times\widehat Y_B`$ on the batch and its complement. We process the batches in fixed order. At any one batch let $`S\le H`$ be the current group after the preceding constraints. All subsequent projections and stabilizers are taken from the currently allowed group unless explicitly specified otherwise.

Form the span

```math
U_x=\langle x\rho(v):v\in\widehat Y_B\rangle_F .
```

Close the span under ambient complementary generators to compute it. For $`h=(g,v)\in S`$ and $`c'\in C^\times`$ we have $`U_{x\rho(h)c'}=U_x\rho(g)c'`$. Enumerate the projection of $`S`$ on $`M_B`$ with lifts. For each image $`g`$ find the canonical subspace $`\overline{U_x\rho(g)}`$ under $`C^\times`$. Select the least such subspace $`U`$. Keep every attaining $`g`$ with its full fiber in $`S`$. This is exactly the coset of maps to the chosen orbit of subspaces under units. Move $`x`$ by one attaining lift, followed by a correcting unit making its span exactly $`U`$. Only the group move is recorded in the transporter for $`xC`$. Replace $`S`$ by the image stabilizer of the unit orbit of $`U`$.

For this common span use the *full* batch group in the auxiliary definitions

```math
\begin{aligned}
 P&=\{g\in M_B: U\rho(g)c_g=U\text{ for some }c_g\in C^\times\},\\
 A&=\{c'|_U:c'\in C,\ Uc'\subseteq U\},\\
 s(g)&=(\rho(g)c_g)|_U\quad(g\in P).
\end{aligned}
```

The first projection of $`S`$ lies in $`P`$. The full $`P`$ and its lifts can be found by enumeration and the unit test. The restriction algebra $`A`$ is computed by linear equations. By [YCL, Lemmas 6.31 and 6.38](Sources.md#ycl), the possible choices for $`s(g)`$ are a single coset modulo $`A^\times`$, they normalize $`A`$ and they multiply modulo $`A^\times`$. They commute with the complementary lifts on $`U`$. A group move $`(g,v)`$ now updates the normalized vector by $`x\mapsto xs(g)\rho(v)`$, with ambiguity on the right by $`A^\times`$. The updated vector still spans $`U`$ under the ambient complement and represents the correct image of the original cyclic space in $`V`$.

Take all triples $`q=(I,U_0,J)`$ of subsets of $`B`$ with

```math
1\le |I|\le t,\qquad |U_0|\le1,\qquad |J|\le\kappa(|B|).
```

Here $`\kappa(s)=O(\log^3(s+2))`$ is the bound of [YCL, Proposition 4.14 and Definition 6.26](Sources.md#ycl). In $`P`$ let $`L_q`$ fix $`I\cup U_0`$ pointwise with trivial local maps, and fix $`J`$ pointwise as positions. Define

```math
D_q=\sum_{l\in L_q}s(l)A,\qquad Z_q=xD_q .
```

These are a unital algebra on $`U`$ and a cyclic space, respectively. All $`D_q`$ commute with $`\widehat Y_B`$ and $`s(g)^{-1}D_qs(g)=D_{q^g}`$. These identities follow from the lift rule and $`g^{-1}L_qg=L_{q^g}`$. In particular the list of $`Z_q`$ has a well-defined action

```math
(q,Z_q)\longmapsto(q^g,Z_q s(g)\rho(v)).
```

Right multiplication by a unit of $`A`$ has no effect on these spaces. This proves independence of the correcting unit used to reach $`U`$. It also shows that beginning with a different generator of the same $`xC`$ leaves the list unchanged after normalization by the same group element. Indeed the two normalized generators then differ by a unit of $`C`$ preserving $`U`$.

Here we canonize the list without any call to a general table procedure. Group its indices according to the set of terminal blocks meeting $`I\cup U_0\cup J`$. Each class is invariant under $`S`$, and we process the classes in a fixed order. In a class supported on a set of blocks $`\mathcal T`$, take the kernel in the current group of the position permutations on $`\bigcup\mathcal T`$. Use the coset convention for this kernel. Inside a branch, all row indices in the class are fixed individually. Canonize those entries successively, applying each chosen group move to the normalized vector and retaining all solutions for the entries already treated. Merge equal best lists at the end of the class. Use the resulting image stabilizer for the next class.

More explicitly, let $`T\le S`$ be the group at a single fixed row $`q`$. Pass to $`T_0=\{(g,v)\in T:g\in L_q\}`$ by the same coset convention. Every $`s(g)`$ for $`(g,v)\in T_0`$ is a unit of $`D_q`$, so on this row the action of $`T_0`$ is precisely the action of $`\operatorname{pr}_{\widehat Y_B}T_0`$. In each branch, after the initial coset move, make one recursive mixed call on $`U`$ with this actual projection, ambient group $`\widehat Y_B`$, algebra $`D_q`$ and the current vector. The algebra is unchanged by the initial move because $`T`$ fixes $`q`$. Pull back the answer with the full projection kernel. In particular all relations between the batch and its complement are respected. The next row is solved afresh under the new subgroup. This procedure never needs to turn a coset computed under a larger group into a canonical image under a smaller one.

The output for this batch consists of its selected $`U`$ and the normalized list of subspaces, together with the coset of all attaining group moves. To see why the list suffices after the span step, observe that every map to the chosen unit orbit is one selected map followed by an element of its image stabilizer. At that common span the action just proved on the list is genuine. Thus two choices of initial map yield lists in the same orbit, with identical sets of attainable final lists. Choices of generators, corrected lifts and representative maps do not affect the output constraints. At the next batch one may use any current generator in the original $`V`$. In particular an exact stabilizer of the current cyclic space satisfies every constraint imposed on it.

## Finishing after the batches

Require that every nonempty support of size at most $`t`$ be contained in a batch. Once all batches have been processed, let $`S`$ be the remaining image stabilizer and $`x`$ the current generator. We verify that every perfect $`K\le S`$ supported on at most $`t`$ positions stabilizes $`xC`$. Here support includes nonidentity local maps. Choose a batch containing the support and use its normalized generator $`z`$ with span $`U`$. Such a generator represents the current $`xC`$ because subsequent moves preserved the chosen unit orbit and list. For $`a\in K`$ the complementary action is trivial and $`a\in P`$ on the batch. Since the normalized list is fixed,

```math
(zD_q)s(a)=zD_{q^a}\quad\text{for every }q .
```

In particular $`zs(a)=zd_q`$ for some $`d_q\in D_{q^a}`$. Both operators commute with the entire ambient complementary action, whose translates of $`z`$ span $`U`$. Consequently $`s(a)=d_q`$ on $`U`$. Since all target indices occur and the same argument applies to $`a^{-1}`$, the lifts of $`K`$ lie in $`(\bigcap_qD_q)^\times`$. The small-support conclusion of [YCL, Lemma 6.38, equation (6.62)](Sources.md#ycl) now gives $`s(K)\subseteq A^\times`$. Its hypotheses hold for the projective batch action corrected on $`U`$, with every triple of Definition 6.26 included for every support of size at most $`t`$. Lifting units of $`A`$ back to $`C`$ proves $`xC`$ is fixed by $`K`$.

Let $`D`$ be the remaining number of positions. The subgroup $`K_t(S)`$ generated by these perfect subgroups is normal in $`S`$. It can be formed by taking, on each support of size at most $`t`$, the last derived subgroup of the kernel of the action outside that support, and generating their join. This works since each perfect subgroup lies in every derived subgroup of any group containing it. There are at most $`2^D`$ supports. By [YCL, Lemma 6.23 and Proposition 6.24](Sources.md#ycl), one can find a solvable $`R_0\le S`$ with

```math
[S:K_t(S)R_0]\le 2^{245D}.
```

Indeed $`t`$ bounds both $`\log_2 D`$ and all local log orders. Normality makes $`K_t(S)`$ act trivially on the entire $`S`$-orbit of $`xC`$. Enumerate cosets $`r(K_t(S)R_0)`$, canonize $`(xC)^r`$ under $`R_0`$ and restore the full $`K_t(S)`$ in each answer. The coset convention gives an actual canonical cyclic space and all maps to it. More precisely, for two inputs in the same orbit, the batch procedure leaves the same sequence of constraints and the same residual group. Their current cyclic spaces are in one orbit under that group because each stage retained all attaining elements. The last operation therefore chooses the same cyclic space for both. Every exact map to it satisfies all the retained constraints.

For completeness, the solvable calculation here needs only the following special case. The position permutation image of $`R_0`$ has order $`2^{O(D)}`$. This follows by the primitive hierarchy argument above, as a solvable primitive group of degree at least five cannot contain the alternating group, and the smaller degrees cost at most $`4^j`$ as well. Take the kernel of that permutation image. Its projections to local permutation groups have orders $`2^{O(w_i)}`$ by the same argument. For each local linear group take a composition series on its natural module for the projected solvable group. The image on the direct sum of the factors is solvable and completely reducible, hence has order at most $`Q_i^{3s_i}`$ by [Wolf](Sources.md#wolf). The kernel on the factors is block unitriangular, hence a $`p`$-group. Taking the common kernel of these local maps gives a $`p`$-subgroup $`P_0`$ of index $`2^{O(W)}`$ in $`R_0`$. All operations are effective by module decomposition and the explicit local lists. One may traverse the cosets by testing the defining kernel conditions. Use the coset convention to reduce to $`P_0`$.

To canonize a subspace under this last group, replace a subspace $`Z`$ by

```math
\{f\in\operatorname{End}_F(V): Vf\subseteq Z\}.
```

Conjugation by the lifts is genuine and equivariant, and the sum of the images recovers $`Z`$ [YCL, equations (6.71)–(6.72)](Sources.md#ycl). A $`p`$-group acting linearly in characteristic $`p`$ admits a full invariant flag with trivial action on its successive lines. Find one by taking fixed vectors successively in quotients. A nonzero quotient has a nonzero fixed vector by counting orbits modulo $`p`$.

Here is a polynomial procedure on a genuine module with such a flag. Canonize the intersection of the subspace with the penultimate flag space recursively. If the subspace lies in that flag space this finishes the problem. Otherwise, under the stabilizer of the chosen intersection, the sole remaining datum is the class modulo that intersection of a vector with last coordinate one. This vector class determines the entire subspace. On the quotient module the images of the original flag, with repetitions removed, give a flag with trivial factors. Canonize a vector there from the last coordinate downwards. Once higher coordinates are fixed, the displacement in the next coordinate is an additive homomorphism on the current stabilizer, by triangularity with diagonal one. Select a fixed representative of the additive coset by prime-field elimination, lift the change using generator images and keep the kernel. The kernel is obtained by point stabilizations on the prime-field coordinates, each on $`p`$ points. This proves the claim with full transporters. There is only one recursive subspace call per dimension, and no endomorphism encoding is passed to a smaller mixed problem.

## Paying for all recursive calls

Keep the blocks fixed along a path of the recursion and retain

```math
P_*=\bigl\lceil b R^3\log_2(b+2)+R^4\bigr\rceil .
```

With at most $`P_*`$ positions enumerate the actual group and choose the least cyclic space. This includes the empty position set. Otherwise take an initial union of whole remaining blocks in a fixed order until at least $`P_*`$ positions have been taken. It has at most $`P_*+b`$ positions. Add to this union any set of at most $`t`$ other whole blocks, including the empty choice. Use all resulting batches. They cover every support of size at most $`t`$, and every one is individually invariant. Each has size at most $`P_*+(1+t)b=O(P_*)`$.

There are at most $`(u+1)^t`$ batches. Each has at most $`(u+1)^{t+1+\kappa(|B|)}`$ triples, of log count $`O(R^4)`$. A triple meets $`O(R^3)`$ blocks. Thus even enumerating the entire permutation image on the blocks of its class costs at most

```math
(b!)^{O(R^3)}=2^{O(P_*)}
```

branches. At a fixed row, the further index $`[T:T_0]`$ is bounded by the number of images of at most $`t+1`$ marked regular-fiber points and $`\kappa(|B|)`$ marked positions. Its logarithm is at most

```math
(t+1)(\log_2 u+cR^2)+\kappa(|B|)\log_2 u=O(R^4).
```

The complete fibers of these homomorphisms or point conditions are retained. A class is finished and merged before the next class, and the same is true for successive rows inside a branch and for successive batches. Consequently the number of recursive calls per node is at most $`2^{O(P_*)}`$. In particular the full enumeration of $`M_B`$ for span normalization and construction of $`P`$ occurs *before* these calls and contributes no multiplicative factor to their number.

Each call discards at least $`P_*`$ positions. The recursive tree therefore has at most $`2^{O(k+P_*)}`$ nodes. At a node the full batch group has log order at most $`O(P_*(R^2+\log_2(u+1)))=O(P_*R^2)`$. The same bound holds for the base-case enumeration. Computing the test algebras by linear spans, maintaining all subspaces and group presentations, and solving the final solvable problems thus cost $`2^{O(P_*R^2+W+u)}M^{O(1)}`$ per node. The polynomial exponent is uniform. Indeed, recursive objects use subspaces of the initial space, the same coefficient field, algebras of dimension at most the square of the initial dimension, and compressed groups on subsets of the original permutation domain. Tuple canonization and the endomorphism encoding are local operations. Neither enlarges the records passed down the recursion. Outputs of the subcalls are ordinary subspaces and compressed cosets.

Finally $`P_*R^2=O(dR^7)=O(d\log^7(d+2)+u)`$. For the last bound use $`u\le d^2`$ or else $`d<\sqrt u`$ and $`\log^7(u+2)=O(\sqrt u)`$. The initial passage to blocks costs a further $`2^{O(k)}`$ factor. This proves [2.3](Mixed.md#eq-mixed-cost) by induction on the number of positions.

## From mixed cyclic spaces to a vector entry

**Proof of Lemma [2.2](Mixed.md#lem-mixed).** Use the coordinate family of [YCL, Lemmas 7.20 and 23.16 and Definition 7.21](Sources.md#ycl). Scalar extensions in this construction are fixed as part of the action. The maps $`\pi_\alpha`$ are jointly injective on the fourth tensor power and the linear transitions satisfy

```math
\pi_\alpha D_{\alpha,g} =\rho(g)^{\otimes4}\pi_{\alpha^g},\qquad D_{\alpha,g}D_{\alpha^g,h}=D_{\alpha,gh}.
```

They give the asserted table. Fix a label $`\alpha`$ and a subgroup $`J\le H_\alpha`$. The vector zero is immediate. First consider the line $`Fz`$ of a nonzero entry in its coefficient field $`F`$.

By [YCL, Lemma 7.23 and Proposition 24.8](Sources.md#ycl) the projective action of $`H_\alpha`$ factors through a homomorphism $`\varphi:H_\alpha\to A_\alpha`$ into a formal slot group. There is a subgroup $`A_\alpha^1`$ with a cover as in that proposition. Use $`J_1=J\cap\varphi^{-1}(A_\alpha^1)`$ and the coset convention for $`J_1`$ in $`J`$. The index is at most $`[A_\alpha:A_\alpha^1]`$ and membership is the slot test of the proposition. In each branch take as actual group on the cover the full inverse image of $`\varphi(J_1)`$. The kernel acts by scalars. The ambient projective action and all required complementary actions come from the same cover. The letter and slot permutation action factors through $`\varphi(J_1)`$ because the covering kernels in the classical slots act within individual local groups. Its image belongs to $`\Gamma_d`$ by closure under sections.

We spell out why the sizes and fields permit the preceding algorithm. Use $`u=u_\star`$ of [YCL, equation (24.8)](Sources.md#ycl), so $`k\le u`$. At a retained compressed alternating slot the construction either uses individual letters or gives a permutation action of degree $`s_v+2`$ including the sign pair. In the latter case $`s_v+2<\lceil\log_2(u+2)\rceil`$. Whole uncompressed slots of small order have had their local group removed at the stated index cost. The other surviving nontrivial local groups act on their natural spaces in the *coefficient characteristic* $`p`$, with $`s_i\lceil\log_2 Q_i\rceil=O(\log(d+2))`$. These are exactly the alternatives in the proof of [YCL, Proposition 24.8](Sources.md#ycl). In particular all local log orders are $`O(R^2)`$, including the permutation slots. By [YCL, Corollary 24.9](Sources.md#ycl),

```math
W+u+\log_2[A_\alpha:A_\alpha^1] =O(\log(a+2)+\log(m+2)).
```

The explicit length $`M`$ is at most $`(2^{O(\log^2(d+2))}N)^{O(1)}`$ by that construction. The source bound is used on the original homogeneous leaf. No permutation source on the tensor power or its coordinates is needed.

Apply [2.3](Mixed.md#eq-mixed-cost) with $`C=F\,1`$ to the line in each branch. Project the attaining cosets through the cover and take full inverse images in $`J_1`$. These are exact because the action on lines factors through both maps. Choose the least resulting line and merge all attaining branches. This yields a common line and all maps to it within the claimed bound.

To recover vectors, take the vector $`e`$ on the canonical line with first nonzero coordinate one. After one successful move write the entry as $`\lambda e`$. The image stabilizer of the line acts by a multiplicative character with image of order $`r`$. Its kernel and preimages are computed by [YCL, Lemmas 5.18 and 5.19](Sources.md#ycl) with the genuine transition matrices. The integer $`r`$ divides the order of a permutation group on the cover, so its prime factors are bounded by the degree of that cover and can be found by trial division. The orbit of $`\lambda`$ consists precisely of the $`r`$-th roots of $`\lambda^r`$ in $`F^\times`$. Choose one deterministically from $`\lambda^r`$ alone by peeling off the prime factors of $`r`$ in sorted order and taking a prescribed root in $`F`$ at every step. To justify that each step extends, if $`r=\ell r'`$ and the current value is $`\mu^r`$, its $`\ell`$-th roots are $`\mu^{r'}\zeta`$ with $`\zeta^\ell=1`$. Each $`\zeta`$ is an $`r'`$-th power in the cyclic group of $`r`$-th roots of unity in $`F`$. All branches therefore have continuations. Polynomial factorization in these prime degrees is deterministic in our cost model. Lift the chosen multiplier and keep the kernel. This gives a canonical vector and the whole transporter under $`J`$.

Finally, if the table itself has been canonized, joint injectivity fixes the fourth power of the moved input. Two nonzero vectors with the same fourth power are proportional by contraction against a linear form nonzero on the first vector in three factors. The ratio belongs to the original field by comparison of a nonzero coordinate and has fourth power one. The table stabilizer therefore acts on the resulting line by at most four scalars. Traverse this orbit, take its least vector and retain every attaining map. Zero is detected by the all-zero table. This establishes the last assertion without further table calls.

∎

<a name="lem-weighted-partition"></a>

### Lemma 2.4 · Partition by the weights of the children

Let the actual position image on $`k`$ positions belong to $`\Gamma_d`$, where $`d\ge5`$. Suppose that the positive integer weights $`w_i`$ are constant on position orbits, and that the local groups have log orders $`\ell_i\le w_i^2`$. A letter has weight one and trivial local group. Put $`W=\sum_i w_i`$ and $`\ell_*=\max(\{0\}\cup\{\ell_i\})`$. There is a partition into blocks, each of size $`O(d)`$, whose individual setwise stabilization costs log index $`O(k+W)`$ in total. For every block $`B`$ we have

```math
\sum_{i\in B}\ell_i=O(d+\ell_*).
```

In particular the full ambient product restricted to $`B`$, with all type-preserving permutations inside $`B`$ allowed, has log order $`O(d\log(d+2)+\ell_*)`$. The construction takes polynomial time apart from listing the cosets, which takes $`2^{O(k+W)}`$ times a polynomial in the explicit size.

**Proof.** Set $`r=\lceil\log_2(d+2)\rceil`$. Build the primitive block trees on the orbits as above, including the singleton leaves. At each internal node the children have equal total weight, since the node stabilizer acts transitively on the children. Start at the roots. At a node of arity $`j`$ with child weight $`e`$, fix all its children as sets and continue inside them if $`j>d`$ or $`e>r`$. Otherwise stop at this node. A leaf reached in the descent is a singleton block.

The nodes with $`j>d`$ cost at most $`4^j`$ each, by the primitive order bound in the proof of [YCL, Lemma 7.27](Sources.md#ycl). Indeed an alternating subgroup of degree $`j`$ would yield a simple section of order $`j!/2>d!`$. The sum of the arities is at most $`2k`$. For nodes with $`j\le d`$ and $`e>r`$ charge $`j\log_2 d`$. In the original forest keep only nodes of weight greater than $`r`$. An internal node there still has all its original children by equality of their weights. The leaves of the retained forest are disjoint and each has weight greater than $`r`$, so the sum of its arities is at most $`2W/r`$. This bounds the second total charge by $`O(W)`$.

At each stopping node which is not a leaf we have $`j\le d`$ and $`e\le r`$. Partition the children in a fixed order into $`\min(j,e^2)`$ nonempty parts of sizes differing by at most one. The union of the children in each part is one block. Fix each such union as a set. The index is at most the number of assignments of children to these named parts, so its logarithm is bounded by $`2j\log_2 e\le 2je`$. These stopping nodes are disjoint, and $`je`$ is the weight of a node, giving total cost $`O(W)`$. In particular the choice $`e=1`$ costs nothing. Each block contains at most $`\lceil j/e^2\rceil`$ children. A child has at most $`e`$ positions, and its sum of local log orders is at most $`\sum_i w_i^2\le e^2`$, with the sum taken over that child. Consequently the block has size at most $`j/e+e`$ and local log order at most $`j+e^2\le d+r^2=O(d)`$. For a singleton reached directly use $`\ell_*`$. Adding $`\log_2(|B|!)`$ gives the claimed ambient bound. The tree is constructed by permutation group operations, and the subgroup and cosets can be found by orbit traversal of the ordered partition. The additional restrictions on signs and short alternating pieces from the mixed construction cost at most $`48^k`$ and do not enlarge any block.

In the coordinate cover of [YCL, Proposition 24.8](Sources.md#ycl) the weights on repeated slots agree. They are one on letters and trivial slots, $`s_v+2<\lceil\log_2(u+2)\rceil`$ on the retained compressed permutation slots, and $`s_i\lceil\log_2 Q_i\rceil=O(\log(d+2))`$ on the classical slots. Thus $`\ell_i\le w_i^2`$ and $`\ell_*=O(\log^2(d+2)+\log^2(u+2))=O(d+u)`$, including an isolated large compressed slot. The one-block log order is therefore $`O(d\log(d+2)+u)`$. By [YCL, Corollary 24.9](Sources.md#ycl), $`W+u=O(\log(a+2)+\log(m+2))`$ on the original leaf. Passing to subgroups, splitting types by blocks and restricting to complements retain the old weights on the surviving positions. The new commuting algebras and restrictions of the coefficient space do not add positions. Hence the original $`W`$ bounds every remaining weight sum, and the original $`u`$ may be kept throughout.

∎

<a name="sec-move"></a>

# 2.5 · Allowing the small batches to move

We improve the homogeneous cost to $`2^{O(d\log(d+2))}N^{O(1)}`$. A table operation on the positions is local work. Its cost need not multiply the number of complementary calls.

<a name="lem-fibertable"></a>

### Lemma 2.6

Suppose $`H`$ is a subgroup of a product of wreath products on $`k`$ positions with explicit regular local groups of order at most $`L`$. Letters use trivial local groups. For any explicitly given action on rows with atoms as in Definition [1.3](Tables.md#def-atom), a table over $`H`$ can be canonized in $`2^{O(k)}(LN)^{O(1)}`$ time with all maps. Here $`N`$ includes the table and the regular domains.

**Proof.** First solve $`\mathcal D(H)`$. Canonize the top permutation by marking its graph on the square of the $`k`$ positions. The two coordinates move by the two top permutations in the actual paired image. Theorem 2 of [Liston](Sources.md#liston) takes $`2^{O(\log^2(k+2))}`$ time on this domain after compression. Lift the answer and remove the chosen top by a fixed lift in $`H`$. The residual element is a tuple of local values. The two multipliers have matching tops, so a tuple entry moves to a new position by a specified bijection of local values.

On $`j`$ remaining positions preserved by the current group split into halves differing by at most one. Try the cosets of the subgroup preserving both halves, of index at most $`2^j`$. In each branch canonize one half and then the other under the resulting stabilizer. A singleton uses an orbit on at most $`L`$ values. This costs $`2^{O(k)}(LN)^{O(1)}`$ since the lengths along a path sum to $`O(k)`$. The same method solves $`\mathcal D(H\wr U)`$ when $`U`$ acts on at most $`k`$ points. First solve the paired top on $`U`$, then halve the tuple of $`H`$-values, using the preceding algorithm for $`\mathcal D(H)`$ at a singleton. The residual paired coordinates there project to a subgroup of $`H^2`$. The two halving trees in succession still have total log cost $`O(k)`$ apart from polynomial work on the explicit data.

Use Theorem [1.5](Tables.md#thm-tables) with the alternating case of Theorem [1.6](Tables.md#thm-shorttables). A simple section of $`H`$ comes from the position group or one local group. Filter first by the kernel on positions and then by coordinate kernels, and refine after restriction. Local sections have order at most $`L`$. Among sections from $`S_k`$, nonalternating simple groups and the small alternating exceptions have order at most $`2^{O(\log^2(k+2))}`$ by [YCL, Lemma 4.11](Sources.md#ycl). Use enumeration at these links. For larger factors the alternating construction has width at most $`k`$, by [YCL, Proposition 4.18](Sources.md#ycl). Short strings use [Liston, Theorem 2](Sources.md#liston). The remaining visit bounds depend polynomially on the row count. All model stabilizers are returned by the calls. The other operations are stabilizer chains, orbit transport, chief factors and images and kernels of permutation groups. These steps need no intersection oracle with parameter the regular degree.

∎

## Complementary calls

Use Lemma [2.4](Mixed.md#lem-weighted-partition) instead of the first block cut. Retain $`u,R,k,W,t`$ from the mixed algorithm. Thus $`t=O(R^2)`$. Put $`P_0=\lceil R^4\rceil`$ for all descents. Use the surviving pieces of the original blocks, with their separate types. At most $`P_0`$ positions are handled by enumeration. Otherwise form a fixed union $`B_0`$ of pieces in order until their total size first reaches $`P_0`$. Use all batches

```math
B=B_0\cup A,\qquad A\subseteq B_0^c,\quad |A|\le t .
```

They are permuted by the current group and cover every support of size at most $`t`$. The log order of a full batch group is $`O(d\log(d+2)+R^6)`$. Use the partition bound for the last piece in $`B_0`$. The remaining positions in the batch cost at most $`O((P_0+t)(R^2+\log(u+1)))`$.

At $`B`$ use the ambient $`M_B,\widehat Y_B`$ of [YCL, Definition 6.35](Sources.md#ycl). Keep the span $`U_x`$ under the complement and the indexed cyclic spaces $`xD_q`$ of the mixed proof, up to simultaneous change by a unit in $`C`$. Construct the algebras at the current span. A move $`h`$ taking $`B`$ to $`B'`$ conjugates both ambient factors to their counterparts. A map $`\rho(h)c`$ for $`c\in C^\times`$ carries the span onto the new span and conjugates the corrected lifts modulo the new units. It carries $`D_q`$ to $`D_{q^h}`$, since the marked positions and trivial local maps are preserved by relabeling. Scalars have no effect. This is the coordinate change in [YCL, Lemma 6.38](Sources.md#ycl). At a common span, units preserving the span induce precisely the units of its restriction algebra, which preserve each test space. A standard description therefore uses the canonical span modulo $`C^\times`$ and any correcting unit. We have a genuine action on descriptions, independent of the cyclic generator.

To store one batch as an atom, move it to its model location. In its stabilizer try cosets of the subgroup in $`M_B\times\widehat Y_B`$. Only pieces cut by $`A`$ cost index. Parity on the two sides and pointwise fixation of alternating pieces smaller than five cost a constant factor per cut piece, hence $`2^{O(t)}`$ trials. In a trial canonize the span by enumerating the batch projection as in the mixed proof. Under the residual group form the table of triples $`q`$ and their cyclic spaces. To store each as an atom use the stabilizer of its model triple. Pass there to the subgroup with batch projection in $`L_q`$. The index is at most $`2^{O(R^4)}`$ by the marked point count. In each coset there is one complementary mixed call with algebra $`D_q`$, since the surviving batch lifts are units of $`D_q`$. Use the actual complementary projection and pull back the full coset.

Apply Lemma [2.6](Mixed.md#lem-fibertable) to these stored atoms in the span stabilizer. This canonizes the list with no further complementary calls. Compare the complete descriptions over the parity and point trials. This gives a canonical batch atom with all maps. Apply Lemma [2.6](Mixed.md#lem-fibertable) again to the table of all batch atoms under the current group. Both uses act on regular fibers, even when there are kernels on row indices.

The resulting stabilizer may permute batches. Every perfect subgroup supported on at most $`t`$ positions fixes a batch containing its support and acts trivially outside. Its projections to the small fixed pieces and parity quotients are trivial by solvability. It therefore belongs to the restricted product there and preserves the normalized list. The argument with $`s(K)`$ and [YCL, equation (6.62)](Sources.md#ycl) applies verbatim. Finish by the solvable subgroup argument of the mixed proof. Every exact map to the final cyclic space passes these tests by equivariance.

There are at most $`2^{O(R^4)}`$ batches, triples per batch and trials contributing complementary calls per triple. Each child discards at least $`P_0`$ positions. Hence there are $`2^{O(k+R^4)}`$ nodes, each costing $`2^{O(W+u+d\log(d+2)+R^6)}M^{O(1)}`$ including the two table operations. Only subspaces of the original space, restricted actions and algebras of at most the original squared dimension enter a child. Since $`R^6=O(d+u)`$, this proves the improvement of Lemma [2.2](Mixed.md#lem-mixed) by its final coordinate argument.

[Next proof](Affine.md)
