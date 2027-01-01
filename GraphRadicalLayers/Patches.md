# Testing normal $p$-subgroups on parts of prime-power size

Let $\Omega$ consist of $m\le n$ current parts. Generators of $J$ are given, where $J\le L\le\operatorname{Sym}(\Omega)$ and both groups have transitive solvable radical. The ambient group $L$ is unknown. We may use any fixed ordered-pair colors on $\Omega$ invariant under $L$, including the constant coloring. Write $m_p=p^{v_p(m)}$.

**Patch lemma.** Fix an integer $c\ge1$. For each prime $p\mid m$ construct the maximal systems of Section 1. On each such system require one of the direct tests of Section 2 or the normalizer test of Sections 3–4. When these requirements pass, a deterministic polynomial-time procedure lists groups $M\le\operatorname{Sym}(\Omega)$ with the following property, simultaneously for every $p$-subgroup $A\le L$ normalized by $J$.
$$
             A\not\le J\quad\Longrightarrow\quad
             (A\setminus J)\cap M\ne\varnothing
             \quad\text{for some listed }M.
$$
Each $M$ is a direct product on the cells of one system. Each local group comes with a solvable subgroup of index at most $n^c$. The index bound is local and need not hold for the product. In particular, testing $L\cap M\le J$ for the listed groups forces $O_p(L)\le J$. No generators of $L$ enter the construction and the groups $M$ need not lie in $L$.

All bounds below are tested, with failure of a particular alternative on overflow. Use [Furst, Hopcroft and Luks](https://hdl.handle.net/1813/6282) for permutation groups by generators, and [Kantor and Luks, P13, P14 and P16](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf) for Sylow subgroups, their normalizers in the stated normal-subgroup setting, centers and radicals.

## 1. A short list of maximal systems

Order $J$-invariant partitions by refinement. Retain the maximal ones with common cell size a power of $p$, allowing the one-cell partition. There are at most $m/m_p$.

Indeed take a Sylow $p$-subgroup $P$ of $J$. For each $P$-orbit $O$ of size $m_p$ form the equivalence
$$
 x\equiv_O y\quad\Longleftrightarrow\quad
 x,y\text{ belong to exactly the same }J\text{-translates of }O .
$$
Compute it by testing whether the $J$-orbit of $(x,y)$ contains a pair with just one entry in $O$. The common class size divides $|O|$ since $O$ is a union of classes.

Given any invariant partition of width a power of $p$, choose $x$ in a cell $B$. Extend a Sylow $p$-subgroup of $J_x$ to one of $J_B$ and then to a Sylow $P'$ of $J$. Taking $p$-parts of the indices shows that $|P'x|=m_p$ and $P'_B x=B$. Thus $P'x$ is a union of cells. Conjugate $P'$ to $P$ inside $J$. The resulting orbit $O$ and all its $J$-translates are unions of cells, so the given partition refines $\equiv_O$. Taking the distinct maximal results proves the claim. Using just an arbitrary orbit of size $m_p$ would not justify this argument.

The orbits of $A$ are a $J$-invariant partition of prime-power width, so some retained system $\Delta$ is fixed cell by cell by $A$. Fix such a system for the proof. The verifier runs its tests on every retained system. It can ignore a system of singleton cells.

## 2. Three direct tests

Use a representative cell $B$ of $\Delta$, with the restricted pair table. Put $T=(\operatorname{Rad}J)_B^B$, a transitive solvable group. Transitivity follows since a radical element carrying one point of $B$ to another preserves $B$. The group $U=A^B$ preserves the table and is normalized by $T$. We give three ways of covering $U$ by a polynomial list of groups on $B$.

For **each** listed group use one copy on each cell, transported by fixed elements of $J$ from $B$, and take their independent product. If the group on $B$ covers $U$, this one product covers all of $A$ by normalization. Thus no independent choices of models across cells are needed.

The following tests also apply to a smaller local domain $Y$ in Section 3. There $T$ again denotes the given transitive solvable group, $U$ a $p$-group normalized by $T$, both preserving the local table. Write $b=|Y|$, taking $Y=B$ in the direct tests. For the first two tests one can take points in input order. A sufficient condition independent of labeling is that the bound hold for every order. All colors after individualization are compared using common names. For instance retain the old color of each point and the multiset of triples consisting of another point's color and the two directed pair colors to that point. Start with diagonal colors and distinct marks for the pins, and refine to stability.

**The $p$-part test.** For a base consisting of all points in order, let $b_i$ be the size of the color class of point $i$ after pinning the earlier points. Require
$$
                 \sum_i\lfloor\log_p b_i\rfloor=v_p(|T|).
$$
Every orbit in the corresponding stabilizer chain of the full table group has size at most $b_i$ at step $i$. Thus its order has $p$-part at most the tested power of $p$. Since $UT$ is a subgroup and $[UT:T]$ is a power of $p$, necessarily $U\le T$. Use $T$ alone.

**Search modulo $T$.** For a partial image list of a source prefix, refine with that prefix and the proposed target prefix pinned in corresponding order. Discard mismatches in color counts or in the pinned subtable. For the next point branch on one representative in each orbit of the pointwise stabilizer in $T$ of the target prefix on unused target points of the required color. Require that the product of the positive branching numbers along each path, including failed paths, be at most $n^c$. Check this before making the children. At most $n^c$ nodes occur at each depth, by starting with mass one and dividing equally at each branch.

Test the full table at leaves. The valid leaves meet every left $T$-orbit on the table automorphisms, since after fixing the prefix one may still postcompose by the indicated stabilizer. Thus these leaves together with $T$ generate the full table group and prove its index over $T$ at most $n^c$. Use this group with solvable subgroup $T$.

**Solvable overgroups.** Require at most $n^c$ chains of $T$-invariant partitions with both endpoints. On each such chain, for the steps of width $p^d$ whose local $T$-action is imprimitive, require
$$
                         \prod_{\text{such steps}}p^{d^2}\le n^c.
$$
All widths are powers of $p$ here. Local action means the setwise stabilizer of a parent on its children. Use the solvable tree groups in [Combined, Section 1](../GraphRadicalActions/Combined.md) and [Envelopes, Corollaries 3 and 4](../GraphLocalActions/Envelopes.md), before any graph intersection. Indeed $UT$ is solvable. On a maximal $UT$-chain its local actions are primitive solvable. This chain is among the tested ones. At each depth the cited lists cover the primitive solvable overgroup of the representative local $T$-action, with cost polynomial in $p^d$ for a primitive $T$-action and $p^{O(d^2)}$ otherwise. Transport by $T$ across that depth. Some simultaneous choice covers $UT$. Each resulting tree group is solvable by successive extensions. Enumerate invariant partitions by adjoining pairs and closing under $T$ and equivalence, then chains by inclusion. Each partial chain extends to an endpoint chain, so the cap permits polynomial-time rejection. For an absolute constant $u$ bounding the exponents in the local lists, their combined number over all chains is at most $n^c b^u n^{cu}$.

## 3. One normalizer for the entire system

Here is an alternative which can handle unbounded local chain counts. Let $C$ be the kernel of $J$ on $\Delta$, take a Sylow $p$-subgroup $S$ of $C$, and set $N=N_J(S)$. Call the $C$-orbits subcells. Their common size divides $|B|$ and hence is a power of $p$. Each is an $S$-orbit since the image of a Sylow subgroup of a transitive group of $p$-power degree is transitive in that action. Indeed extend a Sylow subgroup of a point stabilizer and use conjugacy. Also $J=CN$ by the Frattini argument, since the Sylow subgroups of $C$ are $C$-conjugate. Thus $N$ and $J$ induce the same group on subcells, and $N$ is transitive on points.

Suppose $A\not\le J$. The product $AS$ is a $p$-group. Its proper subgroup $S$ has a strictly larger normalizer there, by counting fixed cosets in the action of $S$ on $AS/S$. Removing the $S$-factor gives an element of
$$
                        D=N_A(S)
$$
outside $S$. Every member of $D\cap J$ lies in $C$ since $A$ fixes the cells of $\Delta$, and belongs to $S$ by Sylow maximality in $C$. Thus $D\not\le J$. Crucially this is one subgroup $D$ on all points. It is normalized by $N$ and it permutes the subcells inside each $B$.

When $C$ is transitive on each $B$ there is no upper test. Otherwise on the subcells in a representative $B$ use the table of histograms of the original ordered-pair colors between subcells, also on the diagonal. Use the induced action of $(\operatorname{Rad}J)_B$ as $T$. The image of $D$ here is normalized by $T$ because $N_B$ induces the same action as $J_B$ on these subcells. Require one of the tests of Section 2 on this smaller domain. Use the resulting groups on the subcells, transporting a single choice across the cells of $\Delta$ by $N$. One such choice covers the subcell action of $D$ throughout.

It remains to permit the required maps within and between subcells. For each $B$ put
$$
       M_B=\{g\in N_B:gE=E\text{ for each subcell }E\subseteq B\}.
$$
In the next section use this **same** group on every subcell in $B$. When there is only one subcell it is simply $N_B$.

## 4. Centers and linear flags inside a subcell

For a subcell $E$, begin with the transitive $p$-group $S^E$. At each stage with current faithful action $P_0$ on more than one point take
$$
                 Z=\{z\in Z(P_0):z^p=1\}
$$
and pass to the induced action on its orbits. This nontrivial elementary abelian group acts freely since a central element fixing one point fixes all points. Thus its orbits have size $|Z|$ and its action there is regular. The successive orbit partitions give a tree with product of widths $|E|$. All conjugators of subcell actions transport the construction, including every member of $N$ or $D$ taking one subcell to another. The group $M_B$ acts linearly by conjugation on each $Z$. The spaces are explicit since $|Z|\le |E|$.

**A test with no dimension or flag-count cap.** Take the trivial filtration $0<Z$, or refine it by the following invariant colors. For an element $z$ use the multiset, over current points $x$, of pair-color histograms between the sets represented by $x$ and $zx$ in $E$. Take successive spans of the color classes in a fixed order of the color values, retaining strict increases. These filtrations are carried to their counterparts by color-preserving conjugators. Require each successive quotient to have a unique composition series as an $M_B$-module. This includes a simple quotient of any dimension. Refine each quotient by this series. One can check uniqueness recursively by listing the distinct minimal nonzero submodules, requiring one, and factoring it out. They are among the spans of the $M_B$-orbits of nonzero vectors, computed by linear closure with generators. There are at most $|Z|$ vectors at each step. Use the same filtration rule throughout a level and test it on all relevant subcells.

The stabilizer $D_E$ acts trivially on every simple factor of this refined flag. Indeed it is a $p$-group normalized by $M_B$ and respects the starting filtration. Its fixed space on any nonzero successive quotient of that filtration is nonzero by orbit counting and is $M_B$-invariant. This space contains the unique minimal submodule. Pass to the quotient by that submodule and repeat.

For $d\in D$ sending $E$ to $F$ and $g\in M_B$, one has $d^{-1}g d g^{-1}\in D_E$. Thus the transported refined flag is $M_B$-invariant. It refines the designated filtration on $F$ and so agrees with its unique refinement. On corresponding simple factors the map induced by $d$ intertwines the two actions of every $g\in M_B$, by the same commutator identity.

Accordingly allow linear maps preserving the flags and intertwining the graded actions of $M_B$. Between two spaces these maps form a coset or are empty. On each pair of simple factors solve the intertwining equations on generators by linear algebra. Every nonzero solution is invertible by simplicity. All solutions are determined by the image of a single nonzero vector, so there are at most $|Z|$ of them. On a self-comparison the invertible solutions form the multiplicative group of a finite field by Schur's lemma and the finite division ring theorem. The full linear group allowed by this rule is solvable, because its kernel on the factors is block unitriangular, a $p$-group. Lift independent diagonal maps using bases adapted to the flags and include elementary shears generating that kernel.

**A second option when $C$ is transitive on each cell.** Here $E=B$ and $D$ fixes $E$. Allow arbitrary $M_B$-composition series refining the chosen invariant filtration, provided the product of the numbers of such series over the center levels in one representative cell is at most $n^c$. List them by the same minimal-submodule recursion, stopping on overflow. Every partial series extends. On each nonzero remaining quotient, the fixed space of $D$ contains some simple $M_B$-submodule. Thus one choice makes $D$ trivial on every factor. Copy a single choice to all other cells by $N$-transports. Normalization of $D$ by $N$ gives the same conclusion there. For each choice allow all linear maps acting trivially on the factors, a unitriangular group in adapted coordinates. This option includes the case of at most a fixed number $k$ of simple factors per level, since then there are at most $\prod_Z |Z|^k=|B|^k$ choices.

**Putting the groups together.** On the children of each node allow the affine maps with the specified linear part in the regular $Z$-coordinates, including all translations. Choices at different nodes may be independent. These maps are composable, and maps back to the same node form a solvable group. In the first test the common group $M_B$ ensures composition also across different subcells. One can use the allowed subcell maps without comparing internal trees of the original graph. Indeed $S\le M_B$ is transitive on each subcell, so all nodes at the same level within it have the indicated width. Between two subcells, test matching width sequences, filtration data and existence of the indicated graded isomorphisms. If these hold, a tree bijection is obtained by arbitrary allowed child maps recursively. The groups of self-maps are generated by local maps in fixed coordinates and are solvable by the tree construction.

Color the subcells by these tree comparison types. Restrict the upper group from Section 3 to preserve the types. If it has a solvable subgroup of index at most $n^c$, enumerate its cosets and impose the types in each by [solvable-group string comparison](https://ix.cs.uoregon.edu/~luks/iso.pdf). The restricted solvable subgroup still has index at most $n^c$ in the restricted group, by injection of cosets. Lift generators of the restricted upper group by the tree comparisons and adjoin the independent tree self-groups. The preimage of the restricted solvable subgroup is solvable, of the same index as upstairs. Take the product over $B$. One of the constructed groups contains all of $D$, which supplies the required element outside $J$.

There are at most $\log_2 m$ primes and at most $m/m_p$ maximal systems per prime. For each, the direct or projected lists have size at most $1+n^c n^u n^{cu}$, with at most a further factor $n^c$ for the second flag option. All other steps have polynomial cost per trial, including generator reduction. No list choice adds a witness. The patch tests are separate inclusion tests, so their numbers at different stages are added when the lemma is applied along a sequence. $\square$
