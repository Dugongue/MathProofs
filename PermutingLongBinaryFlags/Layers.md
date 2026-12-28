# When a new layer breaks the symmetry

A symmetric family of blocks can cease to be symmetric at the next coefficient. Ordering the family arbitrarily at that point can remove every comparison. We give two ways of imposing the next layer on a graph without making this choice. Both allow unbounded triangular groups. The second applies to arbitrary permutations of large families of columns, including columns that run through several modes.

## 1. The state of a comparison

Work over $\mathbb F_2$ with three ordered modes, permutable blocks in each mode and complete flags. Write $U$ for the product of the upper unitriangular groups, $\Pi$ for the product of symmetric groups on blocks, and $N$ for total dimension. Maps act on forms by inverse substitution. Compare like formats, handling empty modes directly.

Use coefficients of level sum $s$ as a layer, levels starting at zero. Let $V$ be the binary space on its positions. There are at most $N$ layers and at most $N^3$ positions in all. Higher levels cannot affect a lower layer. At a common prefix $F$ of layers strictly below $s$, write

$$
 A=\operatorname{Stab}_{U\rtimes\Pi}(F),\qquad K=A\cap U,\qquad P=\pi(A)
$$

where $\pi$ forgets the matrices. On $V$ the map of $g\in A$ is

$$
 v\longmapsto \sigma v+b(g),\qquad \sigma=\pi(g).
$$

Indeed each substituted level is at most the specified one, with equality in all three needed to preserve the sum. The displacement $b(g)$ is the layer obtained from zero above the prefix. Thus $b(gh)=b(g)+\pi(g)b(h)$, and

$$
 D=b(K),\qquad z(\sigma)=b(g)+D\in V/D
$$

are a $P$-invariant subspace and a well-defined cocycle, respectively. The exact test on two current layers $v,w$ is

$$
 w+D=\sigma v+z(\sigma) \quad\text{in } V/D. \tag{1}
$$

All of $D$ must be taken at once. The same element of $K$ must realize every coordinate of a correction.

We recall the effective facts from *Simultaneous elimination for unordered binary flags*, Sections 1 and 3. With a block permutation prescribed one can compare prefixes, compute the pure kernel and lift any attainable layer displacement in polynomial time. Apply the prescribed permutation and work upwards using only $U$. At a common prefix take the images of the current pure kernel generators. Their span gives all corrections and multiplying the selected generators gives a lift. Apply it to the entire source. The new pure kernel is the kernel of the additive displacement map. Impose one bit at a time by the index-two Schreier rule with representatives $1,r$ when the bit is nonzero. Shorten lists by eliminating repeated leading nonzero upper entries ordered by increasing distance from the diagonal. On elements zero in all earlier entries the next entry adds under multiplication. Such elimination preserves the generated subgroup and leaves at most $N^2$ generators.

Maintain one coloured graph $G$ with the original blocks distinguished by mode, whose automorphisms project onto exactly $P$. It starts with just those sorts. At each step attach structures $C(v)$ and $C(w)$ to two copies of $G$ along the blocks. Their isomorphisms must induce exactly the solutions of (1). On success keep the target graph for the next step. Recover a block permutation by individualizing successive points in GI queries and lift it through this layer as above. Apply that comparison to align the whole source through this layer. The prefixes are now identical. On the target graph the same test with $v=w$ gives precisely the new projected stabilizer. Its generators follow from the point stabilizer chain, trying each possible next image and completing successful trials to witnesses.

Give each relation tuple a vertex with position-coloured ports to its entries. This also works for polynomially long ordered lists of polynomial total length. For ordinary GI, attach three pendant paths of lengths one, two and a colour-specific length at least three to each old vertex. Do this conversion only for the queries. Keep fresh sorts for each layer. We add polynomial size at each step, measured in $N$, without replicating the preceding graph.

## 2. Linear tests indexed by short tuples

Fix a constant $k$. For each ordered tuple $a$ of at most $k$ blocks, including the empty tuple, let $P_a$ be its pointwise stabilizer. Compute

$$
 B_a=\{q\in D^\perp\mid hq=q,\ \langle q,z(h)\rangle=0
               \text{ for every }h\in P_a\}.
$$

The pairing is defined on $V/D$. It suffices to impose the equations on generators, by the cocycle law. Stabilizer generators follow by individualization in $G$.

**Theorem 1.** The step (1) reduces to GI by an additive graph extension if

$$
 \sum_{|a|\le k} B_a=D^\perp . \tag{2}
$$

The condition can be tested in polynomial time given the preceding graph and a GI oracle. It requires neither an invariant complement of $D$ nor a section of $A\to P$.

**Proof.** For each orbit representative $a$ take a basis of $B_a$. For a basis element $q$ and $x=p a$ in this orbit define

$$
 q_x=pq,\qquad c_x=\langle q_x,z(p)\rangle.
$$

Both are independent of the choice of $p$. Replacing $p$ by $ph$ adds $\langle q,z(h)\rangle=0$ to the second value. For $\sigma\in P$,

$$
 c_{\sigma x}=c_x+\langle q_{\sigma x},z(\sigma)\rangle .
$$

Also $B_x=pB_a$, by conjugating the stabilizer and using the cocycle law. Explicitly, the terms from $z(p)$ and $p h z(p^{-1})$ cancel against $pq$ when $h q=q$. Therefore the transported bases cover the sum in (2).

Use a relation for each representative and basis index. Mark every tuple $x$ in that orbit by the bit $\langle q_x,v\rangle+c_x$, using $w$ on the other side. A permutation from $G$ preserves these marks between the two sides precisely when the discrepancy in (1) pairs to zero against all $q_{\sigma x}$. By (2) that discrepancy is zero. All data use polynomially many tuples, coordinates and generator lifts. $\square$

A test can read a dense combination of coefficients even when its index is one block. If $z=0$ and $D$ has an invariant complement, the transpose of the equivariant projection with kernel $D$ maps coordinate vectors onto a spanning family of $D^\perp$. Each such test is fixed by the stabilizer of its three block names, so $k=3$ suffices in this case. Theorem 1 also works after preceding steps where bare permutations no longer lift.

## 3. Passing from a subgroup to the full action

Suppose $B\le P$ has polynomial index. Suppose an auxiliary structure $E(v)$ on the blocks, with its own auxiliary vertices, realizes precisely the solutions of (1) **in $B$** between any two layers. Here the block action of $E$ itself enforces membership in $B$. It need not include $G$.

**Lemma 2.** One can perform the step for $P$ by adding $[P:B]$ copies of such structures, together with their incidences, to $G$.

**Proof.** For each left coset $pB$ choose a representative and make a separate copy indexed by it. Use as input any representative $v_p$ of the affine image of $v+D$ by $p^{-1}$, so

$$
 v_p+D=p^{-1}(v+z(p)).
$$

In this copy link local block $i$ to global block $p i$. A fresh vertex marks the copy and is incident with all its local vertices. All copies have the same sorts. If the global map is $\sigma$, sending the copy for $p$ to that for $r$ forces the local permutation $r^{-1}\sigma p$. Thus $rB=\sigma pB$ is necessary. For this unique destination, the local test is exactly (1) in the two chosen frames by the affine action law. If (1) holds, every copy can be sent to its prescribed destination independently. Conversely a successful match of even one copy implies (1). $\square$

No normality of $B$ is required. Cosets of polynomial index can be listed by traversing the generator action, using membership in $B$ to test equality. A single copy per coset suffices even when many lifts give the same permutation.

## 4. Generators for simultaneous changes

There is a second criterion, this time using $D$ itself. Let $B\le P$ have polynomial index, with generators available. For a position $e$ let $B_e$ be its stabilizer in $B$. For an ordered tuple $a$ of at most $k$ blocks define

$$
 L_a=\{d\in D\mid B_a\text{ fixes }d,\quad
             d_e=0\text{ whenever }B_e\not\le B_a\}.
$$

Use pointwise stabilizers of tuples. Thus at a coefficient affected by the variable for $a$, the coefficient names determine $a$ equivariantly. No bound on the number of coefficients affected by one variable is intended.

**Theorem 3.** The step (1) reduces to GI if the following conditions hold.

1. There exists $t\in V$ with $z(h)=t+ht+D$ for every $h\in B$.
2. For fixed $k$ we have $\sum_{|a|\le k}L_a=D$.
3. Either $B=P$, or an auxiliary graph of polynomial size on the blocks with possible extra vertices induces exactly $B$ and is polynomial-time available.

The first two conditions can be checked by linear equations given generators and lifts. In particular this is a test for arbitrary $P$ with $B=P$.

**Proof.** The equation in the first condition suffices on generators by the cocycle law. After translating $v,w$ by $t$, the test in $B$ becomes $w+hv\in D$, writing $v,w$ for the translated layers. For each orbit of tuples take a basis of $L_a$ and carry it around the orbit by the group action. This is well defined, as the tuple stabilizer fixes every basis member, and $L_{ha}=hL_a$. Use separate indices for the orbit and basis member even when vectors coincide. Call the resulting list $d_j$.

Make a binary variable for each $j$, represented by a pair of interchangeable points attached to its tuple with the indicated index colours. A map carrying this pair to the pair for $hj$ is addition of a bit $u_{hj}$ in their local numberings. Every position $e$ is attached to its ordered block names and level triple. Order its incident indices $\{j:(d_j)_e=1\}$ at one representative of each orbit of positions and transport that order. This is well defined because $B_e$ fixes every such index. All these orbits, stabilizers, containment tests and lists are obtained by polynomial-time permutation group operations.

At position $e$ impose the parity of the ordered list with right side $v_e$. More precisely the relation on the points of the pairs consists of the choices adding to $v_e$. Realize it by a chain of fresh pairs for successive partial sums, with the initial zero point and final $v_e$ point distinguished. At each addition include all four triples with output equal to the sum of the two inputs. Link the chain and its successive roles to the position. A match extends across the chain precisely if

$$
 w_{he}+v_e=\sum_{j:(d_j)_e=1}u_{hj}.
$$

Indeed the partial sum shifts are forced from the initial zero shift. An empty list just marks the position by the bit. Since the same pair is used at every occurrence of its index, the conditions together say exactly $w+hv\in D$. Every allowed correction supplies the required shifts by the spanning hypothesis.

If $B=P$, use $G$ itself to restrict the permutations. Otherwise include the auxiliary graph of condition 3 in this local construction and use Lemma 2. $\square$

The ordering requirement is important. Arbitrary permutations of the inputs of a long binary sum need not preserve a chosen chain. Here the order is fixed only in each position stabilizer. Distinct positions may permute freely as the group allows.

## 5. Symmetric columns in the prefix

Partition some of the blocks into disjoint families. Each family has $m\ge5$ columns. A column consists of one block of each of a fixed list of roles, with the same role in the same mode in every column. Simultaneously permuting the columns permutes all the role copies in parallel. Family lengths and numbers of roles can vary. Blocks outside the families are fixed by these actions.

**Theorem 4.** Suppose $P$ contains the independent alternating groups on the indicated columns. Then $P$ contains the product $B$ of the corresponding symmetric groups. If $[P:B]$ is polynomial, the next step reduces to GI by Theorem 3 with $k=1$. There is no assumption of symmetry on the new layer. The lists of roles and columns may be supplied for this step alone.

**Proof.** By the supported cycle argument in [Symmetries of packets](Boundary.md), put both common prefixes in the same frames so that $B$ acts with identity matrices. This uses lifts of prescribed three-cycles, available as in Section 1. The independently supported constructions can be done for all families. These changes act on the full inputs, leave the permutations labelling the preceding graph unchanged and give $z|_B=0$.

For a column $i$ let $U_i$ denote the full product of groups on its roles, identified across the family. Put $H_i=K\cap U_i$, with identities elsewhere. Let $K_0$ be the subgroup of $K$ constant across the columns of each family, allowing arbitrary components at fixed blocks. We claim

$$
 K=\left(\prod_i H_i\right) K_0 . \tag{3}
$$

For $x\in K$ and two columns $i,j$ in one family, the product of $x$ with the inverse of its transposed tuple belongs to $K$. Its only possible nonidentity entries are $x_i x_j^{-1}$ and its inverse on $i,j$. By conjugation under the pure symmetric group one can keep the first entry at $i$ and put the inverse at any other column. Now the element with **only** the first entry preserves the prefix. For each coefficient involving $i$ choose the other column outside its at most three columns. On that coefficient the substitution agrees with a known element of $K$. Coefficients missing $i$ are unchanged. This proves $x_i x_j^{-1}\in H_i$. Choosing a reference $j$ in each family and clearing all these differences leaves a constant tuple in $K$, proving (3).

The image of $K_0$ under $b$ is fixed by $B$, so it lies in $L_{\varnothing}$. For $H_i$ choose any one block $a$ of column $i$. Its stabilizer in $B$ fixes every role of $i$, hence fixes $b(H_i)$ pointwise by equivariance. A displacement from $H_i$ can affect only coefficients mentioning $i$. Each such coefficient stabilizer fixes $a$, so $b(H_i)\subset L_{(a)}$. Additivity and (3) prove the spanning condition. To realize $B$ use one colour per family, one vertex per column linked to its blocks by role, and individual marks at the fixed blocks. Apply Theorem 3. $\square$

This proof uses the locality of the equations defining the kernel, even though the resulting changes on the entire layer can satisfy long joint relations.

For a version requiring no proposed column system, try the transpositions of single blocks within each mode and test membership in $P$ by GI. Successful pairs, with equality, form equivalence classes since conjugating two adjacent transpositions gives the third. Use every class of size at least five as a family of single-block columns. Their symmetric groups act independently. Compute the index by the group orders. More general given systems can be checked by testing the generating cycles and the index. Failure of a particular choice makes no assertion about other choices.

## 6. Composition and an example

**Corollary 5.** With fixed bounds, a polynomial-time Turing reduction to GI works if at every proper target prefix one of the tests of Theorems 1, 3 or 4 applies with the specified data. It also suffices to reach a prefix whose projected group belongs to the class $\mathcal B_a$ of [Permutation restrictions](Groups.md).

Indeed, the tests can be mixed in any order by Section 1. For the last assertion, from this prefix on, every projected group lies in the class. At each later step lift its generators and adjoin the generators of $K$ to obtain $A$. Use the action

$$
 g(e,i)=(\sigma e,i+b(g)_{\sigma e})\quad (e\text{ a position},\ i\in\mathbb F_2)
$$

together with $\sigma$ on the block names. This group is an extension by a binary vector group. Transport the marked subset $\{(e,v_e)\}$ to $\{(e,w_e)\}$ by the colour procedure of that note. Its target stabilizer projects to the next $P$, so no further graph is needed. In all versions one can recover an actual comparison.

For an example let the first two modes have $m,n$ blocks respectively of length $d\ge2$, the third mode a single line. Let $J$ denote the reversal matrix and $E$ the matrix with just the bottom right entry one. For an arbitrary binary $m$ by $n$ matrix $C$ use pieces

$$
 J+C_{ij}E .
$$

Every proper prefix admits the full independent symmetric groups. For $m,n\ge5$ the last step therefore allows arbitrary $C$. The pure kernel there still contains a copy of the entire unitriangular group, since simultaneous changes preserving $J$ work on every piece of the prefix.

More explicitly the transformed reversal matrices are $J x_i y_j^{-1}$ for independent upper unitriangular $x_i,y_j$. This follows by conjugating inverse transposes in the first mode by $J$. The term $E$ is fixed. To preserve the proper prefix one needs $x_i y_j^{-1}\in\{1,1+e_{1d}\}$, with $e_{1d}$ the matrix unit. Fixing one column shows all $x_i,y_j$ lie in a common right coset of this two-element group. Conversely all such choices work. Thus $D$ at the last step consists precisely of the arrays $r_i+c_j$. Separate checks on individual entries lose all information. Rectangular sums generate the dual tests, since zero sums on all rectangles give this representation by fixing a row and column.

When $m$ is even this last space has **no** invariant complement under $S_m\times S_n$. Otherwise there is an equivariant retraction to $D$. A matrix unit in position $(i,j)$ must map to a linear combination of the all-ones matrix, row $i$ and column $j$ with coefficients independent of the position. This follows from invariance under permutations fixing $i,j$ and the row-plus-column description. Summing over $i$ would send column $j$ to a constant matrix, a contradiction. Hence even with all block permutations available and arbitrarily large triangular groups the layer criterion need not be a splitting argument.

These are sufficient conditions. For a general projected group, neither the requisite spans nor polynomial index of a product of symmetric groups has been established. In particular the proof does not give an unrestricted GI reduction.

## 7. Finishing through small orbits of a normal subgroup

There is a further way to finish after the graph steps, even if the remaining projected groups contain large alternating factors. Fix $a$ and let $R=R_a(P)$ be the smallest normal subgroup of $P$ with $P/R\in\mathcal B_a$. Use the affine action in (1) on $V/D$.

**Theorem 6.** Given generators of the projected group at an aligned prefix, one can finish the entire comparison in deterministic polynomial time without further GI queries if, at each remaining target layer, the orbit

$$
 R_a(P)\cdot (w+D)
$$

has polynomial size with a fixed bound. Here $P$ and $R_a(P)$ are recomputed at each layer. No product bound on these orbit sizes is needed.

**Proof.** By Sections 5.1 and 5.2 of [Permutation restrictions](Groups.md) compute $R$ and a subgroup $C\in\mathcal B_a$ with $P=CR$. Enumerate the orbit of $w+D$ under $R$, retaining representatives $r_i$ and generators of the stabilizer $R_w$ by the Schreier rule. Cosets are compared by linear algebra. Each orbit step uses the cocycle evaluated from a prescribed lift. Stop if the specified size bound is exceeded, reporting failure of the hypothesis.

For each $i$ test whether some $c\in C$ takes $r_i\cdot(w+D)$ to $v+D$. Use a representative of this starting vector and the signed action in Section 6, restricting the lifts to the inverse image of $C$ in $A$, including the **entire** pure kernel. This is an extension by a $2$-group on projection to $C$ and the colour test applies. The representatives of the quotient vectors may differ by elements of $D$, which these pure lifts can supply. Thus the signed comparison gives exactly the required test in $C$. Inverting a successful $c r_i$ gives the desired permutation from source to target.

For the new target group repeat with $v=w$. The trials return the stabilizer $C_w$ in $C$ from the identity trial and one successful product $c_i r_i$ for every successful orbit point. Together with $R_w$ these generate the full new projected group. Indeed any successful $c r$ has $r=r_i r_0$ with $r_0\in R_w$, and $c c_i^{-1}\in C_w$. Shorten this list in the permutation representation on blocks. Align the whole source by a successful lifted comparison before passing to the next layer. There is only one continuation, retaining the entire target group. $\square$

In particular a sufficient condition at such a layer is that the affine displacements of its target value under $R$ span a space of dimension $O(\log(2+N))$. The orbit formulation also permits linearly independent displacements of much higher rank, provided there are only polynomially many distinct values.
