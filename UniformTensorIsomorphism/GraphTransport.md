# Prescribed determinants and exact counts on a recognizable family

Use the [transporter convention and oriented reflections](Reflections.md). The field is $\mathbb Q$ or any fixed finite field. Here is a family in which the global problem contains graph isomorphism even though every proper slice restriction of a given dimension is equivalent by a determinant-one target change.

## Theorem 3

Let $G$ be a simple graph on $m\ge3$ vertices with integer vertex colors $d_i\ge2$. Set $N=\sum_i d_i+|E|$ and use the square diagonal seed

$$
 A_G(x)=\bigoplus_i x_i I_{d_i}\ \oplus\!
 \bigoplus_{\{i,j\}\in E}(x_i+x_j).
$$

Take three oriented reflections and allow arbitrary independent invertible changes in the three modes. The resulting family has the following properties.

* Membership and recovery of the colored graph up to isomorphism are deterministic polynomial-time operations on the tensor alone. The tensors are concise. Every proper restriction has the injectivity and determinant-one matching property of Theorem 1.
* A colored graph isomorphism and generators of the colored graph automorphism group suffice, with polynomial overhead, to compute the **full set of transporter determinants**, decide TI and TI_SL, and return a witness for any feasible prescribed triple. Over a fixed finite field this also gives exact counts with any prescribed triple or without constraints.
* Using the graph theorem of Ye, Chu and Zhang, all these comparison and counting operations take $h^{O(\log h)}(n+2)^{O(1)}$ bit operations whenever neither recovered graph contains a subdivision of $K_h$, $h\ge3$. Here $n$ is the total bit length, including any determinant prescription. No decomposition, ordering of the graph, or value of $h$ is required as input.
* On unrestricted graphs, ordinary graph isomorphism reduces by a single polynomial transformation to each of TI and TI_SL on the family.

The graph running time is a transfer of the cited preprint result. The algebraic reduction, including the determinant calculation, is independent of that bound.

## Uniformity and recognition

The seed column is injective. For a nonzero target vector $v$, choose a nonzero coordinate with diagonal form $\ell$. In the first reflected column, $y\mapsto[y\otimes v]$ projects onto $L^\vee/k\ell$ in that coordinate. Its rank is at least $m-1\ge2$. Thus the first reflected column is injective and contains no nonzero rank-one tensor. The second reflection has every nonzero slice injective, and the third has every proper row restriction injective. Here $L$ denotes the seed label space. The first new target has size $(m-1)N>N$, so the third target exceeds $m-1$ times its source size. Surjectivity of the full row gives concision together with the restriction property.

Undo three reflections on the input using oriented kernels. Check surjectivity, positive dimensions at every step and the square seed format. Each reversal identifies all transporters and pulls the prescription back by the inverse of (1) in Theorem 1. Ordinary scrambling therefore leaves precisely an ordinary change of basis on the recovered seed.

For the recovered seed solve the linear equations for its strict endomorphism algebra

$$
 \mathcal E=\{(P,Q):Q A_i=A_i P\text{ for every slice }i\}.
$$

Compute its center by commuting with a basis. On the displayed seed, an entry between distinct forms must be zero in both matrices, by linear independence of the two forms. Within each repeated block the matrices agree and are arbitrary. Thus the center acts by independent scalars on the blocks, with identical characters on the paired source and target. This calculation persists under scrambling, including changes of labels.

Refine the two spaces by simultaneous eigenspaces of a basis of the center, requiring split diagonalizable actions. Pair the spaces by their eigenvalue tuples. Check that each pair has equal dimensions, all cross blocks vanish, and each diagonal block is one nonzero linear form times a fixed invertible matrix. Require the lines of forms to be distinct. These operations use only linear systems and univariate factorization over the rationals or a fixed field. Over the rationals intersect the original eigenvalue equations for each tuple, keeping only nonzero intersections. There are at most $N$ at any stage. Minor bounds on those original systems give polynomial bit lengths.

Require exactly $m$ lines of multiplicity at least two forming a basis of the label dual. In that basis each remaining line must have support of size two, with at most one per pair. For a line $a f_i+b f_j$ in the chosen representatives, rescale to representatives $r_i f_i$ by requiring $r_j/r_i=b/a$. Propagate from a root in each connected component and verify every edge. This test is necessary and sufficient for simultaneous normalization to sums. The rescaled forms give label coordinates, and block basis changes absorb all residual scalars and invertible matrices. This explicitly constructs a transporter $c_A$ from the recovered seed to the standard one. The multiplicities and incidences give its colored graph. Tree products have polynomial bit length. The checks prove sufficiency by reconstruction and necessity by the center computation.

If $c_A,c_B$ are the standardizing transporters, a determinant prescription $D$ for the recovered pair becomes $(\det c_B) D/(\det c_A)$ on standard seeds, using componentwise arithmetic. Undo the standardizations and then apply the forward reflection rules to any witness, using the original row maps in the quotient identifications.

## The full determinant set

For a colored isomorphism $\sigma:G\to G'$ write $\epsilon=\operatorname{sgn}(\sigma)$ using the two chosen vertex orders. For a component $C$ let $n_C=|C|$ and $M_C=\sum_{i\in C}d_i+|E(C)|$. The determinant triples on the standard seeds contributed by $\sigma$ are exactly

$$
 \left(\epsilon\prod_C c_C^{-n_C},\quad y,\quad
 y\prod_C c_C^{-M_C}\right),\qquad c_C,y\in k^\times .
 \tag{2}
$$

Indeed a transporter conjugates the strict endomorphism algebras and hence transports their paired central blocks. The repeated lines force the vertex permutation. The edge lines then force adjacency and a common scalar in $g^{-\mathsf T}f_i=c_C f'_{\sigma i}$ on each component, including an independent scalar on every isolated vertex. Conversely such a label map works. On each block the source map is arbitrary invertible and the target map is that same matrix multiplied by $c_C^{-1}$. Both use the same block permutation, so the permutation determinants cancel in their ratio. One source block determinant can set $y$ arbitrarily. This proves (2), gives the witnesses and proves uniqueness of these parameters when the individual block maps are retained.

One graph isomorphism gives one sign. Both signs occur precisely when some automorphism generator is odd. In characteristic two the resulting field signs agree. For a prescribed $(x,y,z)$ and an available sign, it remains to solve

$$
 \prod_C c_C^{n_C}=\epsilon/x,\qquad
 \prod_C c_C^{M_C}=y/z.
$$

Over a fixed finite field, accumulate the two products by dynamic programming on $(k^\times)^2$, storing counts and predecessors. Over $\mathbb Q$ use the integer lattice generated by $(n_C,M_C)$. A lattice basis with integral lifts to the columns gives exactly the same product image, since each list of exponent vectors is an integral combination of the other. A solution for the basis lifts to the original variables by the same exponents.

Here the lifting exponents can even be bounded in **value** by a polynomial in the matrix dimensions. In rank two take any two independent columns with absolute determinant $\Delta$. The adjugate gives lifts of $\Delta$ times both coordinate vectors. Breadth-first search modulo $\Delta$ with the signed columns gives short lifts of every reachable residue. Take the least positive attainable first coordinate $u\le\Delta$, reducing the second coordinate $v$ modulo $\Delta$, and the least positive vertical step $w\le\Delta$. These tests use the residues, and adjusting by the two known lifts gives the exact vectors $(u,v),(0,w)$. They form a basis by subtraction in the first and then the second coordinate. Since $\Delta\le 2mN$, all lengths and adjustments are polynomial. Solve $s^u=\epsilon/x$ and $s^v t^w=y/z$ by enumerating the at most two rational roots at each step using exact integer roots of numerators and denominators. In rank one write each column as a positive multiple of one primitive vector. Use their gcd times that vector and lift the gcd by the same residue search modulo the first multiple. Solve for the first coordinate and check the second. This proves the bit and witness bounds without integer factorization.

## Counts and graph complexity

Over $\mathbb F_q$ let $b_j$ range over **all** block sizes, including the edge blocks of size one. For each permutation sign multiply the number of colored isomorphisms of that sign by the number of component assignments counted for that sign, and by

$$
 \frac{\prod_j |\mathrm{GL}_{b_j}(\mathbb F_q)|}{q-1}.
$$

Sum the two contributions, counting each permutation once even in characteristic two. The denominator imposes the single prescribed source determinant by surjectivity of the product determinant. Without constraints the count is the number of colored isomorphisms times $(q-1)^{\#\text{components}}\prod_j|\mathrm{GL}_{b_j}(\mathbb F_q)|$. The order of the automorphism group is computable from generators by the standard permutation group stabilizer chain algorithm. If odd automorphisms occur, the two sign classes have equal size. All counts have polynomial bit length. Reflection and standardization are bijections on witnesses.

Apply the [main theorem and color extension of Ye, Chu and Zhang](https://github.com/xuda-ye-math/Graph-Isomorphism-Exclude/blob/658f655bf50b59c0182c1b73d475dd431c2e0389/Paper/sections/01-introduction.tex) to the recovered graphs, renaming multiplicities by common integer names. This proves the asserted transfer. For maximum degree $d$ one can take $h=\max(3,d+2)$, or use the [bounded-degree theorem of Ye, Chu and Lin](https://github.com/xuda-ye-math/Graph-Isomorphism/blob/29e29d675f7b545c8bfe30723417e73c52a8c200/Paper/chapters/01-introduction.tex).

Finally give every original vertex multiplicity two and add three isolated vertices of multiplicity three. Every isomorphism extends with even sign by permuting the new vertices. Taking $c_C=y=1$ in (2) gives a special-linear transporter. Conversely even ordinary isomorphism recovers the original graph by the colors. Unequal vertex or edge counts may be sent to a fixed no pair, for instance the padded four-vertex path and star. This proves the two reductions.

As a small distinction between the actions, take a single edge and an isolated vertex with three distinct multiplicities $2,3,4$, in that order. Compare with the same seed after an odd vertex relabeling. Over $\mathbb Q$ the component equations for TI_SL require $c_1^2 c_2=-1$ and $c_1^6 c_2^4=1$. These allow $c_1=1,c_2=-1$. Changing the isolated multiplicity to five gives $c_1^6 c_2^5=1$, impossible by sign. Thus ordinary equivalence can split into different special-linear classes even after all three reflections.
