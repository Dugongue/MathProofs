# Graph isomorphism from modular difference spaces

## Theorem

Fix a positive integer $k$. From each graph on $n$ vertices take a polynomial-time, canonically indexed list of tuples of vertex matrices. Each tuple uses a prime field of characteristic at most $n^{O(1)}$. Different tuples may use different primes. Isomorphisms must conjugate corresponding matrices by their vertex permutations. Adjacency, intrinsic color projections and named directed relations are examples.

The following deterministic polynomial-time test returns all isomorphisms as a coset, certifies that none exist, or reports that its splitting criterion was inconclusive. It always decides the problem if **on one input**, for some tuple, every matrix size in the semisimple quotient of its simultaneous centralizer is at most $k$. Field extension degrees, radical lengths and the number of factors are unrestricted. The more general splitting criterion can change tuples at each node.

An exact nonempty coset gives a witness, generators for the source automorphism group and the exact number of witnesses by permutation group order. The result concerns finite graphs with explicit adjacency data, including directed or colored graphs.

## One algebra for both inputs

Compare sizes, index lists, fields and tuple lengths, rejecting mismatches. Handle empty graphs directly. For each tuple over $F=\mathbb F_p$, form the direct sum $V=F^{V(G)}\oplus F^{V(H)}$ and compute

$$
 E=\{X\in\operatorname{End}_F(V): X(A_i\oplus B_i)=(A_i\oplus B_i)X\ \text{for all }i\}.
$$

Here $A_i,B_i$ are corresponding matrices. Every graph isomorphism extends to a unit of $E$ by swapping summands using the isomorphism and its inverse. Every automorphism of either input extends by the identity on the other. These facts let us make arbitrary shared algebraic choices even when neither graph has a canonical basis for the modules below.

Compute $J=\operatorname{rad}E$ and explicit matrix factors

$$
 E/J\simeq\prod_j M_{t_j}(K_j).
$$

The algebra basis, multiplication table and module actions use linear algebra. [Rónyai, Theorems 2.7, 3.1 and 5.2](https://www.sciencedirect.com/science/article/pii/S074771710880017X) supplies the algebra algorithms with finite-field factoring. Deterministic Berlekamp factoring takes polynomial time in the characteristic, extension degree and polynomial degree, as discussed there before Corollary 4.7. All these parameters are polynomially bounded. No enumeration of extension fields is required.

## A split that can be repeated inside a fiber

Begin with one root per graph holding all its vertices. For each nonsingleton node $B$, try the tuples in their common order. Form

$$
 W_B=E\operatorname{span}_F\{e_u-e_v:u,v\in B\}\subseteq V .
$$

If a unit $g$ maps these sites to the sites of $B'$, then $W_{B'}=W_B$ as actual subspaces, since $Eg=E$. For each distinct space use one shared list of simple quotient maps

$$
 q: W_B\longrightarrow W_B/JW_B\longrightarrow K_j^{t_j}
$$

whose kernels intersect in $JW_B$. Indeed, on the part belonging to a matrix factor take a $K_j$-basis of the image of its first diagonal matrix unit. Applying the matrix units $e_{i1}$ to each basis vector gives one copy of the natural module. The matrix unit identities give their direct sum and hence the projections. Use a fixed order and common choices for identical spaces.

Choose any $b\in B$. For each map inspect the occupied set

$$
 C_B=\{q(e_u-e_b):u\in B\}.
$$

Use the first tuple and map giving affine dimension between $1$ and $2k$ over $K_j$. Split $B$ into the fibers of these points. Label the node by the chosen tuple, space and map. If no choice works, report inconclusive unless the one-input guarantee below applies. Singletons are leaves.

Changing $b$ translates the set. For a unit as above and target origin $b'$, the corresponding point is

$$
 q(e_{g u}-e_{b'})=\bar g_j q(e_u-e_b)+q(e_{g b}-e_{b'}),
$$

where $\bar g_j$ is the invertible matrix of the unit on factor $j$. Thus all genuine isomorphisms preserve the tests in order and induce affine bijections of the occupied sets at matched nodes.

For the stated one-input guarantee, test the single-input centralizers first. If an isomorphism exists, the paired centralizer for the qualifying tuple is a two-by-two matrix algebra over that single centralizer, by identifying summands. Its radical consists of matrices over the original radical, since this ideal is nilpotent with semisimple quotient. Thus every $t_j\le 2k$. At every nonsingleton $W_B\ne0$, hence $JW_B\ne W_B$ by nilpotence. Some projection detects a generating difference and gives a split. Consequently under this guarantee a failed split proves nonisomorphism.

## Local actions and exact recovery

Between equally labeled nodes allow all affine bijections of the occupied affine spans carrying one child set onto the other. These maps compose and invert. Enumerate images of an affine basis of occupied points, testing independence and equality of the transported sets. For any invariant subset of $s\ge1$ children under any subgroup, an affine basis of that subset determines the restriction, giving at most $s^{2k+1}$ induced permutations.

Bottom up, discard local bijections matching incompatible child subtrees. Lift each surviving bijection using one stored isomorphism per child pair. For automorphisms, these lifts and the independent child automorphism groups generate the full allowed tree group, since the kernel fixes all children. For two trees one lift suffices as coset representative. Each split is proper, so there are fewer than $2n$ nodes per tree. The [tree theorem](Trees.md) now filters this coset by the original ordered-pair colors, including vertex colors on the diagonal. All graph isomorphisms survived, and the final test enforces every edge and color. The independent local choices need never lift to a common linear map.

## Dense graphs with one large primary head

Let $A$ be the adjacency of the disjoint union of paths of orders $2^i-1$ for $2\le i\le m$. Over $\mathbb F_2$ the path characteristic polynomials satisfy $D_{2r+1}=xD_r^2$ by the tridiagonal determinant recurrence. Each path is cyclic from an endpoint by successive distances. Hence $A$ has a single eigenvalue with $m-1$ nilpotent blocks of distinct lengths.

Its centralizer has semisimple quotient $\mathbb F_2^{m-1}$. Indeed, view the blocks as $\mathbb F_2[x]/(x^a)$. Taking diagonal constant terms is surjective and multiplicative because a map to a longer block gains at least the length difference in powers of $x$. In a product from the kernel, every step except a strict length decrease gains at least one power. Sufficiently long products vanish, proving the assertion.

On each path truncate the repeated pattern $1100$ to its length, obtaining a combined vector $v$ of even weight with $Av=\mathbf1$ modulo two. The orthogonal matrix $I+vv^\top$ conjugates $A$ to the adjacency obtained by toggling the cut of $v$. For large $m$ the graph is connected, since each vertex misses at most two opposite-side neighbors. Degrees and complementary degrees are $n/2+O(m)$. The modular criterion holds with $k=1$.

Over the reals the toggled matrix equals $DAD+C$, with $D_{uu}=(-1)^{v_u}$ and $C$ the rank-two complete cut matrix. Each of $0,\pm\sqrt2$ occurs on every original path by the path sine eigenvectors, so each retains multiplicity at least $m-3$ by intersection with $\ker C$.

For earlier spectral and complex Jordan multiplicity algorithms see [Mount](https://docs.lib.purdue.edu/dissertations/AAI8324035/) and [Evdokimov–Ponomarenko](https://theory.cs.uni-bonn.de/ftp/reports/cs-reports/1995/85136-CS.pdf). The example distinguishes the indicated adjacency criteria. The splitting theorem gives a sufficient condition for polynomial time and leaves unrestricted graph isomorphism open.

## A family with large complex representation multiplicities

For a colored example, take the direct product $P$ of $r$ copies of the dihedral group of order eight. Color each ordered pair $(x,y)$ by $x^{-1}y$. The relation matrices are the right translations. Their simultaneous centralizer in characteristic two is the left regular algebra $\mathbb F_2[P]$, since a commuting linear map is determined by its value at the identity and every value is possible.

Its augmentation ideal is nilpotent. Induct on group order, factoring by a central involution $z$ in a nontrivial two-group. The kernel on group algebras is the ideal generated by $1+z$ and has square zero. A power of the augmentation ideal lies in this kernel by induction. The quotient by augmentation is $\mathbb F_2$, so the modular criterion holds with $k=1$. In contrast the complex regular representation contains the exterior tensor product of the $r$ irreducible plane representations with multiplicity equal to its dimension $2^r$, by the regular character formula. These examples distinguish multiplicity conditions on the same relation matrices. Their isomorphism tests are also easy directly from the colors.
