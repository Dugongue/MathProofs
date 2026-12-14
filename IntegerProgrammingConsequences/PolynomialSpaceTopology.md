# Polynomial space in a pair of spheres

**Theorem.** Let $f$ be any nonnegative integer function computable in deterministic polynomial space with polynomially many output bits. There is a deterministic polynomial-time construction, on input $x$, of a finite poset $P$ and an integer $d\ge 2$ such that its order complex satisfies

$$
|\Delta(P)|\simeq\bigvee_{j=1}^{f(x)}(S^d\vee S^{d+1}).
$$

An empty wedge means a point. The order complex has dimension at most $d+1$. For a language in PSPACE the two possible homotopy types are therefore a point and **exactly one pair of spheres**. The degree $d$ varies with the input.

Consequently, deciding nonzero homology in a specified degree is PSPACE-complete over every fixed field, even for clique complexes of comparability graphs. Over the integers, detecting $p$-torsion for any fixed prime $p$ is PSPACE-complete even on rationally acyclic comparability examples with a uniform positive lower bound on the augmented real combinatorial Laplacians. The latter constructions use a join with a fixed complex.

These are written proofs. [Crichigno and Kohler](https://doi.org/10.1038/s41467-024-54118-z) and [Rudolph](https://doi.org/10.4230/LIPIcs.MFCS.2026.98) established quantum hardness and then PSPACE-completeness for exact clique homology in characteristic zero. [Russold](https://arxiv.org/abs/2612.05892) encoded satisfying assignments in wedges of spheres for finite spaces. The construction below replaces assignments by components of a polynomial-space computation and controls both sphere multiplicities. It also supplies the mod-$2$ hardness input in [Wesołowski's torsion reduction](https://arxiv.org/abs/2609.14110).

## 1. A presentation on Boolean strings

Use $n\ge3$ bits. A pattern fixes some bits and leaves the rest free. A list of instructions partitions the $2^n$ strings by their source patterns. Each instruction either stops, or flips one of the fixed bits, leaving every other bit unchanged. Draw an arrow for the latter operation. Let $c$ count directed cycles, with each cycle counted once.

Take the free abelian group on symbols $e_s$ for the strings $s$. Form a square matrix with one column per source, the column $e_s$ for a stop and $e_s-e_{s'}$ for an arrow from $s$ to $s'$. Its cokernel is free of rank $c$. Indeed, arrows identify generators, and a stop kills the generator of its component. Every weak component has a unique terminal stop or a unique cycle, since following the outgoing instruction gives the same terminal outcome across each edge. The matrix therefore has integral Smith form with $c$ zeros and all other diagonal entries one.

## 2. A small poset realizing this matrix

Put $d=n-1$. Let $B$ be the ordinal sum of $n$ three-element antichains $\{0_i,1_i,*_i\}$. Thus every point in an earlier level is below every point in a later one. Its order complex is the join of the discrete triples. It is homotopy equivalent to a wedge of $2^n$ spheres of dimension $d$, with top homology basis

$$
e_s=\bigotimes_{i=1}^n([s_i]-[*_i]).
$$

Here and below each symbol is in its own level. The wedge assertion follows by successively joining with a discrete set of $a$ points, which gives a wedge of $a-1$ suspensions. The basis follows by tensoring the reduced degree-zero homology groups, with a fixed ordering of the levels.

For each instruction take a subposet $Q$ by restricting each level as follows.

* At a free bit keep the triple.
* At a fixed bit of value $b$ keep $b_i,*_i$, except at the bit being flipped.
* At a flipped bit keep $0_i,1_i$.

Then $\Delta(Q)$ is a wedge up to homotopy of one $d$-sphere per possible source of the instruction. For a stop, its inclusion into $\Delta(B)$ sends the corresponding basis classes to $e_s$. For an arrow, orient the flipped factor by source minus target. Since $[b_i]-[1-b_i]=([b_i]-[*_i])-([1-b_i]-[*_i])$, the images are exactly $e_s-e_{s'}$.

To attach all the cones within an order complex, take disjoint copies of the $Q$'s alongside $B$. Place each point of a copy below precisely those points of $B$ greater than or equal to its image in $B$. Different copies are incomparable. Before adjoining cone points the order complex retracts up to homotopy onto $\Delta(B)$. The map sending each copied point to its image and fixing $B$ is order preserving and pointwise above the identity. The usual prism homotopy between pointwise comparable poset maps fixes $\Delta(B)$. Add one new maximum over each copy, incomparable to $B$ and to every other copy and its maximum. This attaches precisely a cone on each copied $\Delta(Q)$. The resulting poset is $P$. A chain passing from a copy to $B$ can repeat a level at most once, and a chain through a new maximum has at most $n+1$ points. This proves the dimension bound.

Taking cones gives the homotopy cofiber of the indicated attachments. More explicitly, one may retract the base by the preceding homotopy equivalence and compose the attaching maps with that retraction, by homotopy invariance of mapping cones. Replace each domain and the base by their wedges of spheres. The maps can be based at a common point by homotopy, as all these spaces are connected. Collapsing the contractible tree of segments from the basepoint to the cone tips gives the reduced mapping cone of the map between wedges. For $d\ge2$ these maps are classified up to based homotopy by their integral top homology matrices, by Hurewicz on the target applied to each summand. Every unimodular basis change is realized by a homotopy equivalence, using the same classification for the inverse matrix. Smith reduction thus gives the mapping cone of an identity block and a zero block of size $c$. The first is contractible, and the second gives $c$ copies of $S^d\vee S^{d+1}$.

This poset has size linear in $n$ times one plus the number of instructions, even when there are exponentially many strings.

## 3. Exactly one cycle per accepting computation

Choose a polynomial $p$ with $f(x)<2^{p(|x|)}$. Use a read-only string $w$ of that length and a deterministic polynomial-space decider of the predicate $w<f(x)$, reading $w$ as a binary integer. We describe a polynomial-size list of instructions with precisely one cycle for each accepted $w$, and none for any other $w$.

**Clock and reset.** Encode a configuration of the decider with $s$ bits, for polynomial $s$. Add an $(s+1)$-bit counter, and a stop flag. The input $x$ is fixed in the construction. A polynomial-size Boolean circuit gives a transition on this data register $X$ for fixed $w$. When the flag is clear, an accepting configuration resets $X$ to the canonical starting configuration with zero counter and clear flag. A rejecting or malformed configuration, or an expired counter on a nonhalting configuration, sets the stop flag. Otherwise advance the computation once and increment the counter. Stopped data need no successor, so circuit outputs there can be arbitrary. The circuit tests validity and implements the local machine update by scanning the polynomial-length configuration, and can be produced in polynomial time.

From every initial register state, a stop or a reset must occur because the counter increases between such events. From a reset there is enough time for the genuine run, which halts within $2^s$ steps by determinism. Thus any cycle must pass through the canonical start, and there is one precisely on acceptance.

**A sequential circuit.** Write the circuit as a sequence of assignments, each setting one bit to a Boolean function of at most two *other* bits. Use fresh scratch bits in topological order, including separate outputs, and copy all outputs to $X$ only after evaluation. End by setting all scratch bits to zero. A full pass therefore ignores the initial scratch values and leaves them canonical. Prepend a check stage that stops when the flag is set and otherwise does nothing. Add idle stages if needed so the cyclically ordered list has length $h\ge3$.

**Single-bit instructions.** Use $h$ phase bits. Valid patterns are a single one at $j$ (stage $j$), or two ones at consecutive positions $j,j+1$ (a transition to the next stage, with cyclic indices).

* In a single-one stage, first apply the stop test if this is the check stage. In an assignment stage with incorrect target value flip the target bit. It is now correct since the function ignores that bit. Whenever the stage is complete, flip phase bit $j+1$ from zero to one.
* In a consecutive two-one pattern, turn off phase bit $j$ unconditionally.
* Stop on every other phase pattern.

Each case is a disjoint list of source patterns. In a single-one stage use the truth table of the relevant control bits and target, or the flag at the check. Invalid patterns can be partitioned into the all-zero pattern, the exact nonconsecutive pairs, and patterns specifying the first three one positions in increasing ordinary index order, leaving the suffix free. This costs $O(h^3)$ patterns. Each flip acts on a bit fixed by its source pattern.

Any cycle must visit the check stage. Between successive visits it implements precisely one full transition from nonstopped data and clears scratch. Therefore the induced cycles correspond bijectively to the cycles of the clocked computation, even though arbitrary starting strings can occur midway through a stage. The read-only bits never change. Summing over $w$ gives $c=f(x)$ and proves the theorem.

## 4. Consequences for topology and torsion

An order complex is the clique complex of the comparability graph. Taking $f$ to be a decision bit proves hardness of nonvanishing over every field. It also proves hardness of distinguishing a contractible order complex from $S^d\vee S^{d+1}$ up to homotopy. On this promise the distinction is PSPACE-complete by the upper bound below. Since these spaces are $(d-1)$-connected, Hurewicz gives the same hardness for nonzero $\pi_d$. [McCord's weak equivalence](https://doi.org/10.1215/S0012-7094-66-03352-7) transfers the homology and homotopy group assertions to the corresponding finite topological spaces.

For a fixed prime $p$, take a fixed finite simplicial model of the mapping cone of the degree-$p$ map of a circle. For example, triangulate the mapping cylinder of a simplicial $p$-fold cover of a polygon and cone off the domain end. Its sole nonzero reduced integral homology is $\mathbb Z/p$ in degree one. Barycentric subdivision makes it an order complex $Y$. For $p=2$ this is the projective plane construction of Wesołowski. Taking the ordinal sum of posets realizes $\Delta(P)*Y$. By the reduced join formula, its only possible nonzero reduced integral homology groups are

$$
\widetilde H_{d+2}\cong\widetilde H_{d+3}\cong(\mathbb Z/p)^{f(x)}.
$$

In augmented real chains with orthonormal simplex bases, the join differential is the shifted tensor product differential. The two mixed terms cancel in the Laplacian, leaving the sum of the two factor Laplacians acting on the respective factors. The augmented Laplacian of $Y$ is positive definite in every nonzero chain group by rational acyclicity. Its smallest eigenvalue across those groups gives a uniform positive lower bound for the join, independent of $x$. This is a gap for the unweighted augmented combinatorial Laplacian. Thus even in this family, detecting $p$-torsion in degree $d+2$ is PSPACE-hard.

## 5. Space upper bounds

For a graph on $v$ vertices, faces of the clique complex can be enumerated in polynomial space. Pad boundary matrices by zero rows and columns indexed by other subsets so their dimensions are $M=2^v$. Count valid faces separately. Compute ranks over the prime field, which suffices for every field of the same characteristic.

For clarity, here is a polynomial-space rank argument using the weighting idea of [Mulmuley](https://doi.org/10.1007/BF02579205). For a matrix $A$ over a prime field and $D=\operatorname{diag}(t,t^2,\ldots,t^M)$, the degree in $z$ of

$$
\det(I+zDAD A^{\mathsf T})
$$

equals the rank. Indeed, by principal minor expansion and Cauchy–Binet, the coefficient of $z^k$ sums $\det(A_{I,J})^2 t^{\sum I+\sum J}$ over $k$-subsets of rows and columns. For $k$ equal to the rank, any row basis and any column basis intersect in a nonsingular submatrix, as seen from a rank factorization. The maximum-weight row basis and column basis are each unique, by greedy selection in decreasing index order with distinct weights. Thus the leading term of this coefficient survives in all characteristics. Higher coefficients vanish.

Over a fixed prime field of positive characteristic we can compute each coefficient using polynomial space. Write $B=DAD A^{\mathsf T}$ and work modulo $z^{M+1}$ and $t^{2M^2+1}$. The determinant of $I+zB$ is the product of the successive ratios of leading principal determinants, all units at $z=0$. For index $j$, with $U=\{1,\ldots,j-1\}$, the Schur complement gives the ratio

$$
1+zB_{jj}-z^2 B_{jU}\left(\sum_{a=0}^{M}(-zB_{UU})^a\right)B_{Uj}.
$$

Compute individual coefficients of the product and of matrix powers by balanced recursion, summing over intermediate indices and degree splits one term at a time. Indices and degrees take $O(\log M)$ bits, the recursion depth is $O(\log M)$, and the entries of $B$ are accessible by summing over one index. The same algorithm works for primes of $O(\log M)$ bits.

For rational rank take the maximum rank modulo the primes up to $M^4$. A nonzero maximal minor of an integer boundary matrix has absolute value at most $M^{M/2}$ by Hadamard's bound. The product of these primes exceeds this bound for sufficiently large $M$ by the prime number theorem, and bounded small sizes can be handled directly. Test primes sequentially by trial division. This proves the polynomial-space bound for Betti numbers. Finally, if $a_j$ counts cyclic $p$-primary summands in integral homology, the universal coefficient theorem gives

$$
\beta_j(\mathbb F_p)-\beta_j(\mathbb Q)=a_j+a_{j-1}.
$$

Using ordinary homology and $a_{-1}=0$ recovers each $a_j$ in polynomial space, proving the torsion upper bound.

## 6. A consequence for homogeneous prime toric ideals

Apply the graph construction of Section 2 of [Polynomial space in a single toric Betti number](ToricSyzygies.md) to the complement of the comparability graph on $m$ points. Its level triples give incomparable points, so the complement has an edge. The construction gives a binary matrix with distinct columns and an all-ones row, codimension $\lceil\log_2 m\rceil+5$, and a specified degree $b$ with $m+2$ explicit factorizations. For the quotient by the corresponding toric ideal, over every field,

$$
\beta_{m-d-1,b}=\beta_{m-d-2,b}=f(x).
$$

Thus any polynomial-space computation with polynomial-bit nonnegative integer output can be read exactly from one toric Betti number in logarithmic codimension. The upper bound in Section 5 applies to the squarefree divisor complex as well, since testing a face there only requires polynomial space by enumeration of bounded factorizations.
