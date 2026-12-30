# Central factors and consistency on overlaps

Use the [diagram](README.md). Fix a central series $K=G_0>\cdots>G_t=1$ with prime-order factors $G_j/G_{j+1}\cong\mathbb F_{q_j}$ central in $K/G_{j+1}$. Existence follows by nilpotence. To obtain one, work down the lower central series and refine each abelian section by adding generators and their powers in reverse inclusion order. A section generator's relative order can be found by permutation group membership and order calculations. Its prime divisors are at most the degree. Splitting a cyclic extension into prime steps preserves centrality. The series length is at most $\log_2 |K|$.

Write $G_j^U$ for the projected action on a union of orbits $U$. Call $U$ active at $j$ if $G_j^U/G_{j+1}^U$ is nontrivial. Then it is naturally the same prime factor by projection. Activity passes to supersets, and restrictions between active sets identify these quotients. The empty set is inactive.

Use one complex per step. Its vertices are active bags. Edges join bags with active intersection, and triangles correspond to active triple intersection. Define $h_j$ to be the dimension over $\mathbb F_{q_j}$ of antisymmetric edge labels satisfying $z_{ST}+z_{TR}=z_{SR}$ on triangles modulo differences $u_S-u_T$. These are ordinary first cohomology dimensions given by polynomial-size linear systems. Set

$$
D=\prod_j q_j^{h_j}.
$$

## Counting classes

For a diagram map put $\delta_{ST}=f_S^{-1}f_T$ on each overlap, with values in $K^{S\cap T}$. On triple intersections they satisfy $\delta_{ST}\delta_{TR}=\delta_{SR}$ after restriction. Changing the local choices by right multiplication by $a_S\in K^S$ changes the labels to $a_S^{-1}\delta_{ST}a_T$, using the restrictions throughout. Call two labelings equivalent under these changes.

There are at most $D$ equivalence classes. At level $j$ use overlap labels modulo $G_j^{S\cap T}$ and vertex changes modulo $G_j^S$. Level zero has one class. For each class with lifts to the next level fix one lift. Any other lift of the class can be adjusted to agree modulo $G_j$ with that reference, since each vertex change lifts independently. Their differences at the next level are central and give an additive cocycle on exactly the active edges. On inactive triples the factor vanishes, so no additional constraint is needed for the bound. Differences by a coboundary are realized by lifting changes from $G_j^S/G_{j+1}^S$ at the active vertices. Thus each class splits into at most $q_j^{h_j}$ classes. Multiplication proves the bound.

A diagram isomorphism lifts to a graph isomorphism exactly when its class is trivial. After changes making all labels identity, the local maps agree and glue. Every pair lies in a bag and the result induces the original diagram map. A global lift conversely gives agreeing choices.

For any two maps between the same diagrams, equal classes imply that their chosen labels can be made identical. Then the local maps $f'_S f_S^{-1}$ glue on the target to a graph automorphism, since the same source ratios cancel. This fixes all target tuple labels and hence the entire diagram. The two maps coincide. In particular the diagram automorphism group has order at most $D$.
### Consequences

When $D=1$ every comparison lifts and each diagram is rigid. When $D$ is bounded by a fixed constant on both sides, use rigid GI as follows. Test rigidity of an arbitrary intermediate graph by the two-pin procedure. Descend through earlier-point stabilizers starting with all points pinned. Until a nonidentity is found, the current stabilizer is trivial. To test if unpinning $i$ permits $i\mapsto y\ne i$, also try every possible preimage $z$ of $i$ and compare the two copies with earlier pins and ordered pins $(i,z)$ versus $(y,i)$. Both graphs are rigid because they still pin $i$. Stop at the first success. This is a smart use of the rigid oracle.

A group of order at most $D$ has a base of length at most $\lfloor\log_2 D\rfloor$ by repeated strict stabilizer decreases. Find such a source base by enumerating tuples and testing rigidity after pinning. Try every target image tuple, first testing rigidity, then comparing rigid pairs. Find each unique map by further pins. This enumerates all diagram maps in polynomial time for constant $D$.

Test an individual lift by giving each bag a private copy and using the product coset of the $f_S K^S$. Require copies of the same point to go to copies of the same point by transporting the binary equivalence relation of equality of underlying points. This is polynomial by [Luks color transport](https://ix.cs.uoregon.edu/~luks/iso.pdf) since the product is nilpotent. A successful map glues, and every lift is represented. No successive choice of arbitrary cohomology corrections is assumed to succeed.

For phases modulo a prime $p$, use the exact group fixing every phase as $K$, with phase colors among the vertex labels. Consider diagram maps allowed to shift these labels uniformly. If a diagram shift by one exists, take its first $p$ powers including the identity. If $D<p$, two powers have equivalent overlap labels. The same cancellation argument gives a global graph map between the two differently shifted targets, inducing their nonzero phase difference. A power therefore shifts by one. The reverse implication is immediate. This last argument proves existence of a real shift without asserting that the particular chosen diagram shift lifts.
