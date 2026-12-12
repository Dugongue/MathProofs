# Finite permutation images with determinant values over growing fields

Fix a constant $r$ of designated determinant coordinates. For three-tensor isomorphism (TI) take $r=3$ and retain the three maps of the same comparison throughout. Work over an explicitly presented finite field $k=\mathbb F_q$ with both characteristic and extension degree allowed to grow. Polynomial time counts the dense input and $\log q$.

**Result.** One can pass from fixed permutation comparisons to unrestricted permutation comparisons by deterministic polynomially many ordinary TI queries, provided the fixed comparisons admit the determinant systems described below. Any finite permutation image is allowed. The proof neither computes representatives in the true matrix group nor needs an ambient group from which to lift a permutation. It uses no factoring of $q-1$, search for primitive roots, discrete logarithms or root extraction.

In particular this gives prescribed-determinant decision for semilinearly matched blocks of logarithmic rank over arbitrary finite extensions, with arbitrary flag lengths and permutations. We also give a version for unordered diagrams of linear maps. These are informal sufficient results for [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/abs/2306.03135).

## 1. What has to be constructed for a fixed matching

Take a comparison of tensors or systems, possibly with auxiliary data. The source self-comparisons form a group $A$. Its action on $m$ indices is a homomorphism $\pi:A\to S_m$. A cross-comparison induces a bijection to the target indices, compatibly with composition. If auxiliary matches are used, require that every genuine comparison has at least one extension. Work with the extended comparisons, so duplicated matches cause no problem. Assume one can pin any partial index correspondence by adding polynomially many spaces and arrows to an ordinary TI query.

For a feasible **full** permutation or bijection require a polynomial-time construction of linear and bilinear diagrams with $r$ distinguished lines, one for each determinant. On those lines the possible multipliers must be exactly the simultaneous determinant tuples of that fixed comparison. Known invertible constants may be included by changing the links to the target lines. A sufficient way to do this is to retain the original comparison and the matching, extend every allowed comparison to the diagram and force its actual determinants on the lines. Section 3 gives an explicit construction. For the general argument we only use equality of the attainable tuple sets.

The utility of such lines is that arbitrary products of polynomially many of their multipliers, with integer exponents of polynomial bit length, can be tested together in one TI query. A nonzero bilinear map between three copies of $k$ forces the product on the output, and an evaluation pairing into a fixed line forces the inverse. Use binary exponentiation with fresh output lines and repeated factors when needed. Mark vectors on final lines to test equality to prescribed constants. Keep each comparison's determinant coordinates together. Separate copies of a comparison may be chosen independently.

All diagrams here compile over $k$. Represent the space and map-occurrence indices by a colored directed graph with fixed edge types recording their ordered incidences. Use $k^I$ on the graph indices with coordinatewise multiplication, adjacency maps and the pullback of functions on the pinned color set. Its algebra automorphisms permute the primitive coordinate idempotents. Incidences encode any movable families such as an operator and its parent block. Give separately prescribed matches separate colors. Take a direct sum of spaces with the action by idempotent projections. For each input and output position of each arity use a sum of occurrence copies, now projected according to the occurrence index. The linear map adding the copies into the underlying spaces forces the corresponding space actions on the copies. Bundle arrows of each arity on these sums with all mixed bilinear terms zero. A fixed vector and a basis shift pin any constant space pointwise. This uses a bounded number of tensors of order at most three. The compiler of [Chen et al., Theorem 4.1](https://arxiv.org/abs/2306.03135) gives one polynomial-size ordinary TI comparison over $k$. Combine diagrams before compiling, so the compiler is applied only once in each query.

## 2. Eliminating the permutation image

First test ordinary feasibility. Then pin the images of the indices successively to obtain one feasible cross bijection. For source self-comparisons fix earlier indices pointwise, try every image of the next index and complete each feasible choice to one full permutation. These permutations $s_j$ generate $\pi(A)$ by the successive orbit and stabilizer decompositions. This takes polynomially many queries. Keep the source identity permutation as an additional task.

Write $\delta$ for the determinant homomorphism, $B=\delta(\ker\pi)$ and $D=\delta(A)$. In the next argument use additive notation in
$$
 V=(k^\times)^r/B.
$$
Every feasible fixed matching contributes just one element of $V$, although many determinant tuples may occur in that matching. Indeed two such comparisons differ by a member of $\ker\pi$. Write $v_j$ for the classes of the source tasks and $v_0$ for the chosen cross task. Let $w$ be the class of the prescribed tuple minus $v_0$. The desired answer is
$$
                    w\in S=\langle v_j\rangle=D/B .
$$
None of $B$, these classes or their representatives needs to be computed. For any proposed relation
$$
                    a w=\sum_j b_j v_j
$$
take the product of the corresponding lines of Section 1 with the indicated exponents. Allow one additional source identity-permutation task to supply a free correction from $B$ on the entire tuple. This tests the equality in $V$ exactly. The correction can absorb all changes of representatives. Conversely a successful query witnesses the proposed relation.

Put $M=\operatorname{lcm}(1,\ldots,m)$ with the empty value one. Since $S$ is an image of $\pi(A)$, it is annihilated by $M$. Test $Mw=0$ and reject if it fails. For each prime $\ell\le m$ let $d$ be its largest power at most $m$ and $a=M/d$. Test whether
$$
            a w\in\langle a v_j:j\rangle.
$$
This last subgroup is an abelian $\ell$-group of exponent at most $d$, and it has a generating sublist of at most $r$ entries. Indeed $V$ is a quotient of a product of $r$ cyclic groups. Every subgroup of such a quotient has at most $r$ generators by the elementary divisor theorem. For the $\ell$-group choose a basis among the listed images modulo $\ell$ times the subgroup. Those elements generate since the remaining quotient equals its own multiple by $\ell$, hence is zero by iteration. Try all such sublists of lengths at most $r$ and coefficients $0,\ldots,d-1$, using the relation queries. This is polynomial for fixed $r$ since $d\le m$. In particular the cost has no factor polynomial in the cardinality of $k$.

If $w\in S$ all tests pass. Conversely in $V/S$ the class of $w$ is killed by $M$ and by every $M/d$. These integers together have gcd one. This also handles $M=1$. Thus $w\in S$. The bit length of $M$ is $O(m\log(m+2))$ and only primes at most $m$ enter the computation.

The same proof over any field works if every $\ell$-primary part of $D/B$ has a fixed bound on its number of generators. No rank bound on the ambient multiplicative group itself is then needed. This argument differs from constructing small-index systems for the preimages of cyclic subgroups. Here only already fixed matchings are used in the determinant systems.

## 3. A uniform application to semilinear blocks

Assume each designated space has a flag with each successive quotient written as a direct sum of explicit blocks $E^t$, $E/k$ a finite extension, and $t\le C\log_2(N+2)$ for a fixed $C$ and input length $N$. Allow all genuine comparisons to permute blocks within each quotient and act semilinearly on matched blocks. The flags and these structures may be part of the input or computed covariantly. There is no bound on $[E:k]$ beyond its explicit size. Unconstrained upper triangular entries between levels are permitted.

Expose the flags by inclusions and projections, the blocks by inclusions, and the field of each block by its multiplication, base field structure and module action. To distinguish field maps attach to each field an index for each conjugate of a common primitive element of its extension over $k$. By primitive here we mean a field generator. For a common model in degree $d$ one can choose such a generator deterministically. For every maximal prime power $\ell^a\Vert d$ find an element of $\mathbb F_{q^{\ell^a}}$ outside $\mathbb F_{q^{\ell^{a-1}}}$ by solving Frobenius fixed-space equations. The sum of these elements generates the field. Indeed the Frobenius power with exponent $d/\ell$ fixes all summands but the $\ell$-summand, so the sum belongs to no maximal proper subfield. Degree one uses the element one. Listing all $q$-power conjugates now takes $d$ iterations. If different field models are supplied, [Lenstra's finite-field isomorphism algorithm](https://pub.math.leidenuniv.nl/~lenstrahw/PUBLICATIONS/1991b/art.pdf) identifies fields of equal size in deterministic polynomial time. Adjust the image on $k$ by a prime-power Frobenius, found by trying the at most $[k: \mathbb F_p]$ possibilities, to make the identification $k$-linear.

A full permutation specifies both block matches and field maps. In adapted coordinates remove the known block permutation and the corresponding field isomorphisms, acting on entries. Include the determinant of this explicit base-field map in the final value. The remaining action in each block is $E$-linear. Use successive exterior multiplication over $E$ from the first exterior power up to the last. These are $k$-bilinear maps forcing the induced actions because their values span. The total dimension is at most $[E:k]2^t$. On the last $E$-line the action is multiplication by $\lambda=\det_E u$ for the actual block matrix $u$. Applying field multiplication maps to moving copies of $E$ forces multiplication by $\lambda^{(q^d-1)/(q-1)}$ on the final copy. In this formula $d=[E:k]$. The exponent has polynomial bit length. The inclusion of $k$ then gives a line with the norm multiplier, which is $\det_k u$ by restriction of scalars. Multiply the lines for all blocks and layers to give the specified determinant on the full space by the block triangular formula.

These constructions extend every allowed comparison and force the right multipliers. Section 2 proves uniform deterministic polynomial-time reduction for prescribed simultaneous determinants. No determinant enumeration is required.

## 4. Unordered linear diagrams

Here is another application which permits dependent and intersecting subspaces. Consider polynomially many vector spaces with linear arrows. Allow graph permutations of the space and arrow indices preserving specified colors and incidences, with the designated spaces fixed. Suppose genuine tensor comparisons extend to this diagram. On the source take the algebra $R$ of endomorphisms of the entire ordered linear diagram, so the endomorphism at each vertex commutes across every arrow. This algebra can be computed by linear equations. Suppose a decomposition
$$
 R/J\simeq\prod_i\operatorname{Mat}_{t_i}(E_i),\qquad J=\operatorname{rad}R
$$
with explicit quotient maps is supplied or computed, with $t_i\le C\log_2(N+2)$. There is no restriction on the vertex dimensions, field degrees, radical dimension or the composition factors of the permutation image. For uniformity we count the decomposition as given data when a fast decomposition algorithm is unavailable. One can check multiplicativity, surjectivity and nilpotence of the kernel by linear algebra. Since the quotient is semisimple these tests identify the radical exactly.

On a feasible full permutation relabel the target vertices and arrows. All linear-diagram intertwiners form a vector space $M=uR$ for an invertible diagram map $u$, existing by feasibility. Obtain a generator $P$ without knowing $u$. The module $M/MJ$ is regular over $R/J$. On factor $i$ choose an $E_i$-basis $w_1,\dots,w_{t_i}$ of $(M/MJ)e_{11}^{(i)}$. Then $\sum_j w_j e_{1j}^{(i)}$ generates the corresponding component by the matrix unit identities. Sum over factors and lift. The resulting $P$ generates $M$ since the quotient by $PR$ equals its own product with the nilpotent ideal $J$. Hence $P=u b$ with $bR=R$, so $b$ and $P$ are invertible.

Every remaining genuine map on the diagram has form $P x$ for a unit $x\in R$. Force left multiplication by $x$ on an auxiliary copy of $R$ by using the source maps $y\mapsto yv$ and target maps $y\mapsto Pyv$ for all basis vectors $v$ of the direct sum of vertex spaces. The direct sum action is linked to all vertex actions by inclusions. Projection onto the first column of each factor then forces the corresponding $E_i$-linear matrix $x_i$ on $E_i^{t_i}$. Apply the exterior and norm construction of Section 3.

If $W$ is a designated vertex, its determinant is
$$
 \det_k(P_W)\prod_i N_{E_i/k}(\det_{E_i} x_i)^{m_{Wi}}.
$$
Indeed the action on $J^aW/J^{a+1}W$ is a module over the displayed semisimple quotient, and $m_{Wi}$ is the sum over layers of the $E_i$-dimensions of the images of the corresponding first diagonal matrix unit. All multiplicities are computed directly. The above operation gives the required lines simultaneously. Keep the original tensor comparison to exclude spurious linear-diagram maps. Section 2 now applies.

For example take one vertex for each subspace in an unordered spanning family and arrows into the ambient mode. Dependencies need not be removed or matched in advance. If every space of the family has dimension at most $b$, every $t_i$ is at most $b$ on this diagram. Indeed the external sum of the listed spaces is faithful for $R$, by spanning. The regular module embeds by columns into copies of that sum, so every simple module occurs as a constituent there, hence on a summand of dimension at most $b$. The stated decomposition requirement still applies. This example illustrates why one can test a genuinely large mode through small actions on a diagram even when the smaller spaces have large intersections.
