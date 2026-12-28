# From composition factors to signs on comparisons

Fix $k=\mathbb F_3$. Consider a based pair of diagrams with named tensor data, including any bilinear, form or flag constraints. Write $X$ for the ordinary comparison set. First test nonemptiness by ordinary TI, using the [typed table construction](../DisconnectedStabilizersAndTensorComparison/matrix.md). Henceforth $X$ is nonempty, a torsor for the source automorphism group $H$. Everything below concerns rational points. On a map between based spaces let its bit be zero for determinant $1$ and one for determinant $-1$.

## 1. A test that can stop early

Adjoin spaces with uniquely forced maps on every genuine comparison and on both self groups. Examples are tensor products by their universal bilinear maps, exterior squares by the quotient bilinear maps, direct sums by the injections and duals by evaluation into the fixed scalar line. Every map is invertible and the constructions commute with composition. A paired filtration means a filtration on each side matched by all comparisons, with specified coordinates on each successive quotient identifying the induced pair of maps with the map on a named space. In particular, the same name on two occurrences means equality of the induced matrices in those coordinates. Section 3 gives an effective way to obtain these data. Arbitrarily guessing filtrations and retaining only the comparisons that happen to respect them would be unsound.

Assign one bit $z_i$ per named pair. Write the equations below over $\mathbb F_2$.

* For a filtered space $W$ write
$$
              z_W=c_W+\sum_i m_i z_i .
$$
Here $m_i$ counts the occurrences of the name $i$. In each original basis put the adapted columns in filtration order, using lifts of the indicated quotient bases. If $P,Q$ are the source and target column matrices, $c_W$ is the bit of $\det Q/\det P$. Changing the lifts does not affect it. The formula follows by triangularity.
* In the standard ordered product and wedge bases use
$$
 z_{i\otimes j}=n_j z_i+n_i z_j,\qquad
 z_{\Lambda^2 i}=(n_i-1)z_i
$$
for $n_i$ the dimension. The second determinant identity follows on diagonal matrices by counting pairs, and on elementary transvections by triangularity in a reordered basis. These matrices generate the general linear group. Zero spaces have bit zero. A fixed unit line has bit zero.
* Any further proved linear sign identities may be included. Keep the bits of all named lines as variables unless specified.

**Proposition 1.** Suppose the desired sum of bits belongs to the linear span of the equation rows together with the coordinate rows of the named lines. Then its attainable values are decidable with at most two further ordinary TI queries. This is a sufficient test with no simplicity hypothesis.

Indeed a row expression gives the desired bit as a known constant plus a sum of line bits. Tensor those lines using a chain of binary products and prescribe the scalar on the final line by matching a source basis vector with the desired signed target vector. All matrices already induced on the lines are scalars in the given bases. The chain has only one extension and the pin imposes exactly the required product. An empty product requires no queries. Use the ordinary encoding again. Thus an affine overestimate of the possible bit vectors suffices, since the actual line values are queried on the original diagrams.

For three measured modes take the seven nonempty products. A nonempty image of $X$ is an affine subspace of $\mathbb F_2^3$ because composition multiplies signs. Each constant product supplies its exact affine equation. Together they define the image by duality, so this recovers even simultaneous constraints. For instance, three individually attainable positive signs need not be jointly attainable. On a self-pair the same procedure tests reversal. With a promise of a fixed sign a single query for that sign suffices after feasibility.

## 2. When the equations are complete

**Theorem 2.** Let $V$ be the measured space of dimension $n\ge1$. On the source side let $\mathcal S$ consist of the simple composition factors of $V^{\otimes j}$ for $0\le j\le2n$, one per isomorphism type over $k$, with weight the least such $j$. Suppose the named pairs include each type with its true $H$-action and paired composition filtrations are available for

1. $V$,
2. $S\otimes T$ for all types with weight sum at most $2n$,
3. $\Lambda^2 S$ for each type of weight at most $n$.

Then Proposition 1 succeeds for $V$. The same assertion applies separately to any list of measured spaces with the appropriate tables. No tensor power of large degree needs to be constructed given the data. No automorphism generators or comparison representatives are used in the test.

**Proof.** Work with differences of solutions of the equations that agree on all line bits. We must show the difference at $V$ is zero, which is the row-span criterion by linear duality. Let $s$ extend these differences on the named simples additively to their integral span in the Grothendieck ring. The unit has difference zero. On the available products and exterior squares we have
$$
 s(xy)=d(x)s(y)+d(y)s(x),\qquad
 s(\lambda^2 x)=(d(x)-1)s(x).
$$
The first formula extends bilinearly whenever the weights of the two supports sum to at most $2n$. Here a support has weight at most $b$ if all its simple types do. The second extends to all virtual inputs of support weight at most $n$, using the first formula and $\lambda^2(x+y)=\lambda^2x+xy+\lambda^2y$. For negation use $\lambda^2(-x)=x^2-\lambda^2 x$. The filtration for $V$ identifies the difference at $V$ with $s([V])$.

Use the $e_i$ and the integral identity preceding (4) of the [exterior-square theorem](algebra.md). The support weight of $e_i$ is at most $i$ because $\Lambda^j V$ is a quotient of $V^{\otimes j}$. A product of types of weights $a,b$ occurs in degrees at most $a+b$ in the sense that each of its factors is a subquotient of $V^{\otimes(a+b)}$. This follows from exactness of tensoring. All terms of the identity therefore lie in the available range. Every $e_i$ of positive index has dimension zero. Applying $s$ kills the product terms and gives
$$
             s(e_j)=s(e_{2j-1})+s(e_{2j})\qquad (1\le j\le n).
$$
By descending induction $s(e_j)=0$ for $j\ge2$. Thus
$$
 s([V])=s(e_1)=s(E(1)-1)=s([\det V])=0
$$
because the last type is a line. It need never be identified as the determinant line. This proves the theorem. $\square$

## 3. Constructing certified paired filtrations

Here is one deterministic implementation. It allows failure on inputs without the promised structure. Impose a polynomial size budget. Always retain the original diagrams. Across the source and target form a block sum of all corresponding slots, with projections $p,q$ to source and target. In each of the four corners take any efficiently constructed linear space containing the tuples of genuine maps in that direction. For example, use truncated polynomial calculus at fixed degree at least three. Use variables for all forward and inverse entries, equations for inverses, all arrows and tensors (in bilinear form), and $u^3-u=0$ for every entry. Close the degree-bounded linear span of equations under variable multiplication when the degree permits, including after degree drops. Take linear functionals annihilating the resulting subspace and project to their values on the forward entries. Evaluation proves containment. The number of monomials and all dimensions are polynomial for fixed degree.

Generate the unital associative algebra $A$ of blocks from the four spaces and $p,q$. Every source–target slot pair is an $A$-module. No block besides the genuine maps needs to solve the original equations. Compute $J=\operatorname{rad}(A)$ and the matrix algebra presentation of $A/J$ over finite extensions by [Rónyai's algorithm as given by Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18). Its deterministic cost is polynomial at fixed characteristic. Refine the radical filtration on each slot pair into simple quotients. On each radical layer use the central components, choose an extension-field basis on the image of a first diagonal matrix unit per component, and transport that basis by the matrix units to split the layer into copies of the corresponding column module. Use consistent coordinates for this module throughout.

Indeed a genuine map $g$ in $qAp$ with inverse $h$ in $pAq$ satisfies $hg=p$ and $gh=q$. On each simple column module $S$ the two spaces $pS,qS$ therefore have the same dimension. Every filtration term is stable under these blocks. Applying $p,q$ gives paired filtrations, and in every copy of $S$ the matrix between sections is the same map $pS\to qS$. Expand to $k$-bases, keeping all basis corrections. Realize the filtrations by inclusion arrows and quotient projections with their specified coordinate identifications. All actual comparisons and self maps extend uniquely by construction. This argument works with any such enclosing algebra, even one with extra blocks.

Start with $V$ and the unit. Process simple sections in order of first appearance by tensor degree. To advance to degree $j+1$ decompose $S\otimes V$ for names of weight $j$, identifying repeated types in the joint algebra. Use each representative once, including its given coordinates. Process degrees through $2n$, then the products and exterior squares required in Theorem 2. When a new slot is added, the entire joint algebra may be formed anew. If an old representative splits further or old types merge, one can stop the catalogue construction and use just the equations already certified. At any stage try the row-span test. Stop with no conclusion on failure or budget overflow unless this test succeeds.

For example, a sufficient guarantee is that the sum of the dimensions of the true types through degree $2n$ is polynomial in the input length and at every required stage the joint algebra equals the span of the genuine blocks. In fact one only needs the correct simple filtrations and type identifications at these stages. To check sufficiency under the stronger guarantee, fix a genuine comparison for the proof alone. It identifies the span algebra with two-by-two matrices over the image of $kH$ on the source sum. Its simple types and multiplicities give exactly the source information. Thus previous types stay simple and distinct. Exactness of tensoring shows by induction that the procedure finds every required type. Reusing one vertex per type and naming each product just once keeps the number of slots polynomial. A filtration uses at most the dimension many nonzero quotients, and each product dimension is the product of two stored dimensions. The inclusions and quotient maps can be stored directly without recursively expanding their earlier definitions. All bounds are polynomial in the input and the stated sum of dimensions. The budget may be chosen from any specified polynomial bound on that sum.

This guarantee is a sufficient hypothesis, not a test of equality with the true span. The successful row-span test itself needs no such equality. A previous [full-order procedure](../DisconnectedStabilizersAndTensorComparison/counting.md) concerns the stronger access model where a complete order certificate is available. No such certificate is assumed here.

## 4. Two size checks

The early stopping rule can succeed without decomposing a large residual module. For instance let $V$ be a based space of even dimension $n\ge4$ with a specified isomorphism
$$
             \Lambda^2 V\simeq L\oplus U\oplus U
$$
in the diagram, where $L$ is a line and the two copies of $U$ must have the same action. Take $n\equiv2\bmod4$ so that the dimensions allow this. The determinant bit of $V$ equals the bit of $L$ up to the basis correction, regardless of how difficult comparison on $U$ may be. More generally any filtration of $\Lambda^2 V$ with only line names of odd multiplicity works in even dimension. In odd dimension this same argument can be applied to $V\oplus\mathbf 1$ if its exterior square has the required paired filtration.

Conversely even the number of coordinates in one genuine simple factor can be exponential. For $H=\mathrm{GL}_n(k)$ with its natural module $V$, $\Lambda^r V$ is simple. The diagonal sign subgroup has pairwise distinct weight characters on the standard wedge basis. Its order is invertible in $k$, so every invariant subspace is a sum of these weight lines, and permutation matrices act transitively on them. Take $r=\lfloor n/2\rfloor$. This type occurs in the required range and has dimension at least $2^n/(n+1)$. Reversal on a free vertex is immediate. The example obstructs only the full catalogue guarantee.

There is a separate obstruction to deriving a polynomial algorithm from catalogue size alone. If $H$ acts trivially, the true catalogue has only the trivial module. In a feasible pair the correct paired line identifications in this case can already encode the unknown comparison itself. The ability to construct suitable paired data is a substantive part of the hypothesis. Neither logarithmically many abstract iterations of $D$ nor small multiplicity tables by themselves supply that ability.
