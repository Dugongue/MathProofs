# Simultaneous linear observations for permutable binary flags

One long flag can be incident with many positions. A change of adapted basis must serve every one of them. We give a sufficient condition for expressing that requirement in a single graph, even with arbitrarily many interchangeable long blocks. We exhibit flags where both a code and its dual need superpolynomial invariant spanning sets, yet all the required systems have polynomial size.

## 1. What has to be copied

In Yuya Uezato, [*An Undecidable Automata Problem Easier than the Halting Problem*, v1](https://hexagonmath.org/2612.07767v1), Lemmas 4 and 10, a single factor passes the format test, the validity test and all bit tests. A partial list of bits gives agreement on those bits. When the observations determine the input, validity and determinism recover the record.

Here is the finite version we use. For a linear space of valid records $L$ and linear readings $a,b$ on it, matching the $a$-profile forces agreement on $b$ precisely when $\ker(a|_L)\subseteq\ker(b|_L)$. Indeed subtract the records, and for necessity compare with zero. Thus a valid copy can recover the entire visible change even if many hidden witnesses produce it. Our binary records are $(x,y)$ with $Mx+Ny=0$ and the profile is $x$. The graph must allow exactly the changes

$$
D=\{x\mid \exists y,\ Mx+Ny=0\}. \tag{1}
$$

Every occurrence of a hidden coordinate reads the **same** bit of $y$. For example $x_i=y$ at all positions allows the two constant strings, whereas independent witnesses permit every string. We use the simultaneous-copy argument only, with no transfer of Turing degrees.

## 2. A graph for a linear presentation

Let $H$ act on the visible indices $S$, the hidden indices $J$ and the equation indices $I$. Assume the incidence matrix $(M\ N)$ is unchanged under these simultaneous permutations. At a representative of each equation orbit, suppose the equation stabilizer preserves a rooted binary tree on its incident variables, or a forest with individually distinguished roots. Empty equations can be discarded. Transport these structures to the other equations. Invariance under the stabilizer makes the result well defined.

**Lemma 1.** There is a graph template with visible sites $S$ and a pair of points at every site. A map permuting its sites by $p$ sends the points at $s$ by

$$
(s,b)\longmapsto (ps,b+x_{ps}).
$$

Every such map induced by a graph automorphism has $x\in D$. Conversely, for every $p\in H$ and every $x\in D$, the indicated map extends. The size is polynomial in the numbers of indices and incidences, using trees without unary vertices.

**Proof.** Give each hidden index a pair too. In every equation join the forest roots by a fixed binary bracketing, and put a fresh pair at every internal vertex. At a gate with children $u,v$ and parent $w$, record all triples of points satisfying $b_u+b_v=b_w$. Allow exchange of the children by including both orders, keeping the output role distinguished. Attach the gate to its nodes, and each leaf to its variable, using the variable pair for that leaf. Mark the zero point at the root. A singleton equation directly singles out zero at its sole incidence. Keep variable sorts, equation ownership, tree incidences and pair ownership in the structure.

Any map shifts each pair by a bit. The triples force the parent shift to be the sum of its child shifts, including when children are exchanged. The root shift is zero. Reading all shifts in target coordinates gives a single solution $(x,y)$ of all target equations. Conversely, use the action of $p$ on all indices and the transported trees. Choose one $y$ witnessing (1). Partial sums give the internal shifts and all roots have zero shift. This proves both implications. There is no need to exclude accidental permutations of the hidden indices.

These relations give a coloured graph by one vertex per tuple and a separate port of each argument colour linked to its entry. To remove colours give each old vertex three pendant paths of lengths one, two and a colour-specific length at least three. Old vertices are exactly those of degree at least three. $\square$

The tree assumption is automatic for a $2$-group acting on the summands. Take each orbit separately. On a nonsingleton orbit choose an invariant partition of smallest block size greater than one, allowing the one-block partition. The setwise stabilizer of a block acts transitively and primitively on it, since a smaller nontrivial block would give a finer invariant partition. A nontrivial faithful primitive $2$-group has degree two. A central involution has an invariant partition into its orbits and has no fixed point by transitivity, so it must be transitive. Thus the blocks are pairs. Repeat on the quotient. For a polynomial construction try all pairs and close each under the generators and equivalence, choosing the smallest resulting nonsingleton block size. Each closure takes only polynomially many joins. Orbit and point stabilizer generators can be obtained by the usual Schreier method, retaining short generating lists by permutation group algorithms.

**Layer consequence.** Suppose a base graph induces exactly $P$ on the sites, and the comparison is $w+p v\in D$. If the presentation and tree hypothesis hold for $H=P$, mark the point $v_s$ at each source pair and $w_s$ at each target pair. Lemma 1 gives precisely the desired permutations. This also handles an affine term $z(p)=t+pt+D$ by translating both layers by $t$. In particular it extends the ordered summation in *Permuting long binary flags*, “When a new layer breaks the symmetry”, Theorem 3. A coefficient stabilizer may permute its contributing variables by a $2$-group of unbounded order. The entire group $P$ need not be a $2$-group. The argument does not eliminate a general affine cocycle.

## 3. Recovering an entire flag

Consider a binary trilinear form on ordered modes. The first has unordered blocks of dimension $d$ with complete flags, and each of the other two consists of unordered lines. A piece at one long block and two lines is a covector on the block. Here are details for the required special case of the multiset normalization in *Graph reductions for tensors with unordered complete flags*, “Local refinement and a graph reduction for binary complete flags”, Sections 1–3. Work through the rows in order, keeping the normalized multiset of occupied prefixes and the permutation group induced on distinct prefixes by its triangular stabilizer. Initially there is just the empty prefix, with its multiplicity. If $S$ is the current set of prefixes and $H$ the induced group, the next multiplicities are a coloring of $S\times\mathbb F_2$, allowing zero counts. The group available on these children is generated by $H$ acting on the first coordinate and the maps $(s,b)\mapsto(s,b+\ell(s))$ for linear forms on the prefix coordinates. Indeed every allowed prefix map lifts with last row unchanged, and the new row may independently add any combination of earlier rows. These generators form a permutation $2$-group. Canonize the coloring under it, carrying the occurrences along, and restrict the stabilizer of the resulting coloring to the occupied children. This gives exactly the data for the next step. A change already made in earlier rows extends by identity on all remaining rows.

For clarity, canonical coloring under a permutation $2$-group on an ordered finite domain can be obtained recursively, returning a transporter and generators of the stabilizer of the chosen image. On an invariant subset being processed, if the action is intransitive, choose the orbit of the least point, normalize it first and then process the rest under the stabilizer of the first answer. On a transitive subset of size greater than one use the binary block construction of §2, choosing the first eligible pair in the fixed order at each stage. The subgroup fixing the two top blocks individually has index two. Process the two cosets by transporting first by their representatives and then normalizing under this subgroup. Take the lexicographically smaller resulting coloring on the subset. In a tie adjoin to the stabilizer inside the subgroup the quotient of the two transporters taking one chosen image to the other. This recovers the full stabilizer since the subgroup has index two. Singleton subsets need no change. Groups are retained on the full domain throughout, including their kernels on processed subsets. Orbit and partition choices depend only on the group and ordered subset. Thus changing the input by a group element merely permutes the candidates or changes a representative within the same orbit. The recursion is polynomial, with at most four half-size calls in the transitive split and additive work on disjoint parts otherwise. For example the sum of cubes of child sizes has slack for the recursion overhead when each node is charged a fixed polynomial in the original input size and generators are shortened by standard permutation group routines.

Normalize the blocks independently and color each by the resulting multiset. Blocks of equal color now have the same set $S$ of distinct covectors. The image $H$ of the multiset stabilizer on $S$ is a $2$-group because the triangular group is unitriangular.

In a template of this colour put $r_i(s)=s(e_i)$ in an adapted basis and write

$$
D_i=\langle r_1,\ldots,r_i\rangle\subseteq\mathbb F_2^S,\qquad D_0=0.
$$

For a multiplicity-preserving permutation $p$ of the sites, with $(p r)(ps)=r(s)$,

$$
p\in H\quad\Longleftrightarrow\quad
r_i+p r_i\in D_{i-1}\quad(1\le i\le d). \tag{2}
$$

Indeed the displayed changes are precisely the freedom to add earlier rows to each row. The choices of coefficients assemble into one unitriangular matrix, also when some rows are dependent. Inverting the matrix if required gives the prescribed convention for the covector action.

**Theorem 2.** Suppose a fixed polynomial-time rule on the normalized colour supplies polynomial-size presentations (1) of all $D_{i-1}$, with incidence-preserving actions on the indices supplied for generators of $H$. Then the comparison reduces by a polynomial-time many-one reduction to ordinary graph isomorphism. No cut quotient bound is required. A permutation of the original blocks and lines extends to a graph comparison exactly when it extends to a tensor comparison.

**Proof.** Attach the graph of Lemma 1 separately for each $i$, sharing its visible sites and marking $r_i(s)$ in its own pair at $s$. Mark site multiplicities. Every induced permutation satisfies (2), even if the auxiliary indices admit extra symmetries. Conversely each $p\in H$ extends through every template by that lemma. Trees exist by the $2$-group observation. These choices need be common only within one normalized colour.

Use a copy of this template at each long block, recording ownership. For every pair of lines and each long block record the incident site in one relation with the block and both line names. Any graph comparison now uses a single permitted site permutation at the block and hence a single triangular matrix on all pieces there. Conversely every tensor comparison extends in the normalized frames by the template property. The graph has polynomial size even with one relation per piece. $\square$

Two simple sources of presentations are an $H$-stable spanning list of $D$ (use $x=\sum_j y_j d_j$) and one of $D^\perp$ (use all its checks). One can also use sums, intersections and inverse images under equivariant linear maps. For sums share the output of $x=x_1+x_2$ with the inputs of the two presentations, for intersections share $x$ itself, and for inverse images insert the map equation. All auxiliary variables can be retained. The size bound concerns the resulting system.

## 4. When neither spanning list is small

We construct full flags where the intermediate variables in (1) avoid an exponential orbit on **both** sides of one prefix. The group even has unbounded nilpotency class. This distinguishes presentation sizes, without giving a lower bound for unrestricted graph encodings.

On four coordinates let $A$ be the even-sum space, $C=\langle1111\rangle$, and $B=A/C$. The dot product induces a nondegenerate pairing on $B$ because $A^\perp=C$. The three nonzero vectors of $B$ are the three partitions into two pairs. The kernel of the permutation action on them is the four-group $V_4$ of double transpositions and the identity. Each nonconstant word of $A$ can be sent to its complement by $V_4$.

Take large $n$ divisible by three. Choose a basis $a,b$ of $B$. In $B^n$ let $T$ be spanned by the constant words $\bar a,\bar b$ and a word $c$ taking the values $0,a,b$ on successive thirds. There exists an $n$-dimensional subspace $Q$ containing $T$ such that every nonzero word of either $Q$ or $Q^\perp$ has more than $n/16$ nonzero positions. Indeed the number of words of weight at most $n/16$ is at most

$$
16^{n/16}(1+3/16)^n=o(2^n).
$$

Each nonzero element of $T$ has weight at least $2n/3$. Choose $Q/T$ uniformly among the $(n-3)$-spaces of $B^n/T$. A fixed word outside $T$ belongs to $Q$ with probability $(2^{n-3}-1)/(2^{2n-3}-1)$. Dually $Q^\perp$ is uniform among the $n$-spaces of $T^\perp$, giving probability at most $(2^n-1)/(2^{2n-3}-1)$ for each fixed nonzero word. The union bound proves existence. Finding such a space is unnecessary for the reduction.

Replace each of the $4n$ coordinates by a cell of $m=2^h$ points, choosing $m$ tending to infinity with $m\le\log_2 n$. Group the cells into $n$ ordered packets of four. Let $\pi$ sum on each cell, and let $F_i$ be the kernel of the four sums inside packet $i$, supported there. Set $F=\bigoplus_i F_i$. Build a full flag on the $4mn$ points as follows.

1. Add the $F_i$ in order, refining inside each by a complete flag invariant under $W_h^4\rtimes V_4$, with $W_h$ the full group of the binary tree on one cell. Such refinements exist for any binary representation of a $2$-group. Nonfixed vector orbits have even size, so a positive-dimensional space has a nonzero fixed vector. Repeat on quotients.
2. Above $F$ use inverse images under $\pi$. Add the $n$ constant lines of $C^n$ one at a time. Between $C^n$ and $A^n$ lift a full flag of $B^n$ starting with $\bar a,\bar b,c$ in that order and passing through $Q$.
3. Finish above $A^n$ by adjoining odd parity in one packet at a time.

Take a basis adapted to this full flag as the rows $r_i$. Its columns are distinct and nonzero by invertibility, and serve as the incident covectors with equal multiplicity. They can occur once each against a set of lines and a singleton line. The local group $H$ is exactly the permutation group preserving the full row flag by (2).

It contains the independent packet groups $W_h^4\rtimes V_4$, since the four-group acts trivially on $B$. In particular its class is unbounded. The commutator subgroup of $W_h$ inside the product of the two child groups projects onto $W_{h-1}$ at either child by commuting a one-child element with the child swap. Hence the derived lengths grow at least as $h$.

Conversely $H$ fixes every packet by the successive supports at the ends of the $F_i$ steps. It respects the cells since $e_s+e_t\in F$ for distinct points exactly when they share a cell. The induced linear actions on the $n$ copies of $B$ fix $\bar a$ and send $\bar b$ to $\bar b$ or $\bar b+\bar a$. Hence they are identical, either all trivial or all the transvection fixing $a$ and adding it to $b$. The latter changes $c$ by the word equal to $a$ on the last third and zero elsewhere. This word is outside $T$, contradicting preservation of $T$. Thus the action on each $B$ is trivial.

All steps have small presentations. During step 1 use a spanning list closed under packet orbits. Each packet image has order at most $2^{4m}$ since it is a $2$-subgroup on $4m$ points and the exponent of two in $(4m)!$ is less than $4m$. In step 2 introduce the cell sums as variables. For the initial constant lines impose equality within each included packet and zero elsewhere. For the middle steps require even packet parity and read the two quotient bits of each packet in $B$. To express a quotient bit by incidences invariant under $H$, take a linear functional on the four cells extending that bit on $A$, and impose its equation with the same output bit for **all** its packet translates. They agree on $A$ and there are at most $16$ such forms. The output bits are fixed indices. Impose any defining linear equations of the desired subspace of $B^n$ on those bits. Step 3 needs only the remaining packet parity checks. These presentations can be obtained from the normalized flag itself. The packet sizes give the stopping dimensions, the supports and pair tests recover packets and cells, and arbitrary fixed choices of quotient bases in that template suffice. One can try all admissible $m$ and check the displayed invariant conditions. Normalizing merely permutes sites and adds earlier rows, preserving the flag.

Finally take the prefix

$$
D=\pi^{-1}\{u\in A^n:u+C^n\in Q\}.
$$

Any spanning list for $D$ has a member with nonzero image in $Q$. In more than $n/16$ packets its four cell sums have weight two, and independent four-group elements can complement these patterns. Its orbit thus has size at least $2^{n/16}$. The dual $D^\perp$ is the image under $\pi^\mathsf{T}$ of the inverse image of $Q^\perp$ in $A^n$. Indeed annihilating $F$ forces cellwise constants, annihilating $C^n$ forces even packet parity, and the remaining pairing is the one on $B^n$. The same argument applies to every spanning list of $D^\perp$. Both invariant lists therefore require superpolynomial size in the number of points, while the simultaneous presentations remain polynomial.

The obstruction concerns lists stable under the full local group. It does not preclude other graph constructions. The general question is whether all normalized binary flags admit polynomial-size presentations of the kind used in Theorem 2.
