[Proof guide](README.md)

# Canonical sparse tensors under coordinate permutations and scalings

The order of a tensor can be part of the input. Even for a tensor of very high order, a change of signs can be recorded by **two states per nonzero cell**. For rational magnitudes there is a separate issue. A comparison may use a common list of relatively prime bases for two inputs. A canonical image must be obtainable from either input alone. We give a construction recovering a rational image from an intrinsic decomposition of magnitude data. Short integer relations give a sufficient size bound even when no list of relations is supplied.

## Statement

Let $`V`$ be the disjoint union of the index sets of the modes. An explicitly written support $`E`$ consists of distinct tuples, one index from each mode. Identify a tuple with the corresponding subset of $`V`$. Write $`m=|E|`$, $`n=|V|`$ and

```math
 A_{ev}=\mathbf 1_{v\in e}\qquad(e\in E,\ v\in V).
```


A scaling assigns a nonzero scalar $`s_v`$ to each $`v`$, multiplying the entry at $`e`$ by $`\prod_{v\in e}s_v`$. A reindexing permutes the indices within the modes. We allow either of the following settings.

1. The permitted reindexings are a supplied group $`P`$ given by generators. Each composition factor of $`P`$ embeds in $`S_d`$.
2. All reindexings are permitted. In each connected component containing a cell of the incidence graph, color the index vertices by mode and the cells by one further color. From some distinguished cell the whole component is reached by color refinement alternating with splitting classes of size at most $`d`$ into singletons. The starting cell is made a singleton. We describe useful sufficient conditions below.

Take $`d\ge 2`$. Let $`N`$ be the explicit input length including index sets, cells, coefficients and any supplied generators. Write $`Q_d=2^{O(\log^2(d+2))}`$. The following costs depend on the [string canonization theorem](../SharpGraphCanonization/README.md) with its [proof qualifications](../SharpGraphCanonization/Audit.md). The algebraic reductions below are independent of its proof.

**Theorem.** In either setting the following conclusions hold.

- For rational entries with independent nonzero **real** scalings, or with independent nonzero **complex** scalings, compute all compatible reindexings between two tensors in $`Q_d N^{O(1)}`$ deterministic bit operations. This includes a witness for the scalings and a description of all their choices. The answer for reindexings is empty or one coset given by a representative and stabilizer generators.
- In both scaling problems one can also compute a canonical **rational tensor** and all reindexings attaining it in $`Q_d (N+B)^{O(1)}`$ bit operations, if integer vectors of $`\ell_1`$ norm at most $`B`$ span $`\ker_{\mathbb Q} A^\mathsf T`$. The algorithm needs neither these vectors nor $`B`$. More precisely, its cost is polynomial in an intrinsic magnitude height defined below and $`N`$, times $`Q_d`$. No height hypothesis is required if the prime valuations of the input magnitudes are supplied, in which case the cost is $`Q_d N^{O(1)}`$. In particular the latter case covers signed powers of two. The supplied-valuation convention can use a different canonical order.
- For nonzero coefficients and scalings in the same finite abelian group in direct cyclic coordinates, canonical images and all attaining maps cost $`Q_d N^{O(1)}`$ with cyclic orders charged by value. This includes multiplicative coefficients of a finite field supplied in cyclic coordinates with the field size charged by value. The composition parameter $`d`$ does not have to be increased with the cyclic orders.

Zeros remain zeros under scaling. We include the mode sizes and the canonical support in each answer. No condition on the number of modes, density or exclusion of graph minors is imposed in the first setting. With unrestricted reindexing it always applies for $`d`$ at least the largest mode size. These are statements about coordinate changes by monomial matrices. They do not allow arbitrary mixing of basis vectors.

The use of integer relations to describe a fixed complex torus orbit is classical. For the algorithmic orbit problem and invariant Laurent monomials see [Bürgisser, Doğan, Makam, Walter and Wigderson](https://arxiv.org/abs/2102.07727). Here the support may move, the signs or phases must be chosen simultaneously, and the desired output in the rational case is an actual array of small rational numbers. For integer matrix operations we use the polynomial bit bounds with transformation matrices of [Kannan and Bachem](https://doi.org/10.1137/0208040).

## Putting the support in common coordinates

For a supplied group, canonize the family $`E`$ of subsets of $`V`$ using the [subset theorem](../FixedParameterCanonization/Subsets.md#thm-subset). Keep its transporter and the stabilizer $`H`$ of the canonical support. This includes permutations acting trivially on the cells. Apply one attaining label to the coefficients. All choices of the initial label give points in one $`H`$-orbit. Use a fixed ordering of the canonical support, and choose all group data from the actual groups in these coordinates, independently of the witnesses. For example, take the least transversals of a point stabilizer chain in a fixed domain order, minimizing successive point images by orbit tests.

For the second setting first treat a connected component with a distinguished starting cell. Use [the closure numbering lemma](../FixedParameterCanonization/Graphs.md#lem-core-refine), then impose the actual colors, distinguished cell and adjacency by string canonization on vertices and ordered pairs. The resulting group of the rooted support has all composition factors embeddable in $`S_d`$. Indeed we have imposed the structure inside the numbering group supplied by that lemma. Subgroups and images preserve this condition. To see subgroup closure, take a simple section of $`S_d`$ and a smallest subgroup surjecting onto it. The stabilizer of a moved point is proper and has index at most $`d`$. Its image is proper by minimality, so the coset action of the simple section on that image's cosets is faithful and has degree at most $`d`$. Intersecting a composition series with any subgroup and refining it gives the claim.

One can take the least successful threshold for the component, testing thresholds and starting cells by ordinary refinement. Retain **all** successful roots at that threshold. For each root apply the coefficient algorithm below under the rooted support group, placing the distinguished cell first in the target cell order. Minimize the resulting arrays with their support, marking the chosen cell in the comparison and removing the mark on output. Any labeling taking the input to the winning unmarked array sends some root to its designated cell. That root has the same closure property and the same rooted output by covariance. Thus all such labels are recovered by combining the tying cosets. For pair comparison one may instead fix a successful source root and try all matching target roots. Use fixed mode-wise index slots in each component, ordered by their assigned numbers. The ordering of cell slots can be recovered from their incident indices, since the cells are distinct. In particular the distinguished cell in a winning array is specified by its tuple.

Distinct components have disjoint scaling variables. Sort the chosen component arrays in a fixed order and concatenate their index sets within each mode. Include all interchanges between equal components using their numberings. For pair comparison match equal classes using the pair algorithm, and include these same interchanges. Isolated indices in each mode have arbitrary permutations and arbitrary scales. These rules include the empty support. The component argument avoids requiring a bound on composition factors of the permutations of many repeated components.

### A test using overlaps alone

Join two cells $`e,f`$ in the same component when a nonempty set of their common indices is contained in at most $`d`$ cells of the component. One need only test $`e\cap f`$ itself. If this auxiliary graph is connected then any starting cell works. Once a cell is a singleton, its neighbors are separated by their modes, so each becomes a singleton. The cells containing a specified set of these neighbors are now a union of classes. If there are at most $`d`$ of them they all split. Induction along the auxiliary graph proves the claim. In particular a bound on occurrences of each index suffices regardless of tensor order.

For a less sparse example take the triples

```math
 (i,j,i+j),\qquad (i,j,i+j+1),\qquad i,j\in\mathbb Z/a\mathbb Z,\quad a\ge 3 .
```


Each pair of indices in different modes has two completions. By switching the last coordinate and then the first or the second one, we can increment either $`i`$ or $`j`$ in the first family. This gives connectivity with $`d=2`$. Every index occurs $`2a`$ times. The incidence graph contains a subdivision of $`K_{a,a}`$, taking the first two modes and one cell per pair. Hence it contains subdivisions of cliques of unbounded size by routing each pair of chosen vertices of the first part through a different vertex of the second part.

## Magnitudes and signs

Assume the support has now been aligned. Let $`D`$ be the orthogonal projection in $`\mathbb Q^E`$ onto $`\ker A^\mathsf T`$, computed by ordinary rational elimination. For example with $`C`$ a maximal independent set of columns of $`A`$,

```math
 D=I-C(C^\mathsf T C)^{-1}C^\mathsf T.
```


Use $`D=I`$ when there are no columns in $`C`$. The subspace and projection commute with the induced action of $`H`$ on cells. The logarithms of two positive arrays differ by real coordinate scalings exactly when their difference lies in $`\operatorname{im}_{\mathbb R} A`$. For a rational magnitude array $`x`$ write $`z_\pi=(\operatorname{ord}_\pi x_e)_{e\in E}`$ for each prime $`\pi`$. Thus for two arrays the magnitude condition in aligned coordinates is equality of

```math
                    (D z_\pi)_\pi .
```


Indeed the entries of $`D`$ are rational, and a rational linear combination of logarithms of distinct primes vanishes only when every coefficient vanishes, by clearing denominators and unique factorization. The same argument works for any common list of pairwise relatively prime integers greater than one.

For pair comparison obtain such a list simultaneously for both inputs by greatest common divisors of their positive numerators and denominators. Whenever two current factors have common divisor $`g>1`$, their greatest common divisor, replace the two by $`g`$ and their respective quotients by $`g`$, omitting ones. Record the replacements of factors in the original entries. The product of the current list decreases by a factor at least two each time. The number of steps and the bit sizes are polynomial in the total starting lengths. Now the projected exponent arrays for these bases are ordinary strings of rational labels on $`E`$. The common list is held fixed during the pair comparison. Equality of canonical strings gives the entire coset of aligning permutations by composing the two transporters. Explicitly, if $`a,b`$ take the first and second magnitude descriptions to the common canonical description with stabilizer $`J_*`$, apply $`ab^{-1}`$ to the first array and compare the signs under $`bJ_*b^{-1}`$ in the second array’s coordinates. Compose the retained labels with $`ab^{-1}`$ on the left. The single-input construction below supplies a replacement for this joint list when a canonical array is required.

Represent the signs by a vector in $`\mathbb F_2^E`$. For real scalings the allowed differences of sign vectors form

```math
             T_{\mathbb R}=A\mathbb F_2^V .
```


For complex scalings on rational arrays put

```math
 L=\{b\in\mathbb Z^E:A^\mathsf T b=0\},\qquad
 T_{\mathbb C}=\{w\in\mathbb F_2^E:b^\mathsf T w=0\bmod 2\ \text{for all } b\in L\}.
```


To prove the second formula, phase changes are the image of $`A`$ on copies of $`\mathbb R/\mathbb Z`$, and the required phase difference is $`w/2`$. Write $`U A V_0`$ in Smith form with $`U,V_0`$ unimodular and positive diagonal entries $`s_1,\ldots,s_r`$. Multiplication by each $`s_i`$ on $`\mathbb R/\mathbb Z`$ is surjective. Hence only the last $`m-r`$ entries of $`U w/2`$ must vanish modulo one. The corresponding rows of $`U`$ are an integral basis of $`L`$. This proves the formula and constructs phases by dividing the first $`r`$ transformed coordinates by $`s_i`$ and applying $`V_0`$. Using the full integral kernel here matters even if only the signs are requested. For instance on the four triples $`000,011,101,110`$ the four incidence rows are independent over $`\mathbb Q`$ and sum to zero modulo two. A single sign can be reversed over $`\mathbb C`$, whereas real scalings preserve the product of the signs.

Either space $`T`$ is invariant under the current support group $`J\le H`$. Act on $`E\times\mathbb F_2`$ by the induced permutations of cells and by the translations $`(e,b)\mapsto(e,b+w_e)`$ for basis vectors $`w`$ of $`T`$. Include $`V`$ as an additional domain carrying the original permutation action and fixed by the translations. A sign vector is encoded by its graph in the first domain. The resulting group has elementary abelian kernel over $`J`$, hence still has the required composition factors. The string theorem chooses the sign vector and gives its whole transporter, or compares two such vectors. Project onto $`J`$ to obtain precisely the reindexings admitting signs or phases. No lift of a translation needs to be fixed in advance.

For a given returned reindexing, divide the target magnitudes by the reindexed source magnitudes. On a common list of relatively prime bases $`b`$ let the exponent differences be $`u_b`$. Solve $`A t_b=u_b`$ over $`\mathbb Q`$ and use positive scales $`\prod_b b^{(t_b)_v}`$. The rest of the magnitude freedom consists of exponentials of arbitrary vectors in $`\ker_{\mathbb R}A`$. For real signs solve the binary system with matrix $`A`$. For complex phases use the Smith equations above, adding multiples of $`1/s_i`$ in each nonzero diagonal coordinate and arbitrary phases in the free coordinates. These descriptions cover all scalings because taking absolute values and phases separates the equations. A witness is given by rational exponents and rational angles in turns. No numerical evaluation of logarithms or expansion of radicals is necessary.

## A single-input construction of a rational array

The following argument gives intrinsic bases for the magnitude data. Let $`K`$ be a matrix with rows an integral basis of $`L`$. It can be obtained from Smith form. For each prime $`\pi`$ put $`u_\pi=Kz_\pi`$ and discard the zero vectors. Write

```math
 g_\pi=\gcd_i |(u_\pi)_i|,\qquad a_\pi=u_\pi/g_\pi .
```


Keep the signs of these primitive vectors. Choose any integral $`y_\pi`$ with $`K y_\pi=a_\pi`$. Such a lift exists since $`K`$ is a block of rows of a unimodular matrix, up to an integral change of basis. Put $`v_\pi=D y_\pi`$. Equivalently $`v_\pi=D z_\pi/g_\pi`$. The integer $`g_\pi`$ is the positive generator of the ideal of all pairings $`b^\mathsf T z_\pi`$ for $`b\in L`$, hence independent of the integral basis. Since $`\ker_{\mathbb Q}K=\ker_{\mathbb Q}D`$, the vector $`v_\pi`$ is independent of the lift.

Group together equal vectors $`v_\pi`$ and record

```math
             \left(c_v,v\right),\qquad
             c_v=\prod_{\pi:\,v_\pi=v}\pi^{g_\pi}.
```


These integers are pairwise relatively prime and greater than one. Sort by $`c_v`$. The integers stay fixed under reindexing and the vectors permute on cells. Real or complex magnitude equivalence preserves the list because it preserves all projected prime vectors. Conversely the list determines those vectors by unique factorization. It therefore suffices to canonize the string on cells with ordered labels $`(v_e)_{c_v}`$ under $`H`$, then canonize the sign string in the residual group. In particular there is no permutation of the bases to guess.

### Recovering the list without a prime decomposition

Define an intrinsic size for the magnitude data by

```math
                     H_x=\sum_{\pi:\,u_\pi\ne0}g_\pi\log_2\pi .
```


Refine the numerators and denominators of the **original entries** to relatively prime bases $`q`$ and write $`z_q`$ for the exponent vector of such a base. Compute $`u_q=Kz_q`$ and discard zero vectors. For a prime $`\pi`$ dividing $`q`$ put $`\nu_\pi=\operatorname{ord}_\pi q`$. Then $`z_\pi=\nu_\pi z_q`$ because the other bases are relatively prime to $`q`$. Consequently

```math
 u_\pi=\nu_\pi u_q,\qquad
 g_\pi=\nu_\pi g_q,\qquad
 v_\pi=D z_q/g_q,\qquad
 g_q=\gcd_i |(u_q)_i|.
```


Thus $`q^{g_q}`$ is exactly this base's contribution to the integer attached to the vector $`D z_q/g_q`$. Multiply contributions for equal vectors. Prime divisors were used only in the proof. The sum of the logarithms of all these positive integer contributions is exactly $`H_x`$. It follows that forming the ordered list is polynomial in $`N+H_x`$, without any auxiliary relations or any bound supplied to the algorithm.

Suppose that integer relations of norm at most $`B`$ span the rational kernel. Choose an independent sublist $`b_1,\ldots,b_s`$ spanning it, solely for the estimate. For each prime with $`u_\pi\ne0`$ some $`b_j^\mathsf T z_\pi`$ is nonzero, and every such pairing is divisible by $`g_\pi`$. Hence

```math
\begin{aligned}
 H_x
 &\le \sum_{j,\pi}|b_j^\mathsf T z_\pi|\log_2\pi\\
 &\le \sum_{j,e}|(b_j)_e|
     \log_2\bigl(\operatorname{num}(x_e)\operatorname{den}(x_e)\bigr)
 \le m B N .
\end{aligned}
```


This estimate only uses **existence** of short spanning relations. Their number, computation and covariance have no role in the algorithm. For disconnected supports the kernel splits as a direct sum. Projection of a spanning set to any component still spans its kernel and cannot increase the norm. When using separate component calculations take the sum of their individual heights as the height parameter. The global gcd of a vector may be strictly smaller than the gcd on one component.

### A small integral lift

Given a chosen projected vector $`v`$ after the permutations, recover an integral lift in the canonical cell order. Solve $`K y=K v`$ over the integers using a fixed Smith transformation. Existence follows from the preceding construction and equivariance. Write $`y-v=C t`$ with $`C`$ the independent columns chosen in a fixed order on the canonical support. Put

```math
                   y^*=y-C\lfloor t\rfloor .
```


Then $`y^*`$ is integral, $`D y^*=v`$ and $`\|y^*\|_\infty\le\|v\|_2+n`$ since $`C`$ has entries zero or one. By orthogonal projection, $`\|v_\pi\|_2\le\|z_\pi\|_2`$ and this is bounded by the input bit length. Use the rational magnitudes

```math
                       \widehat x_e=\prod_v c_v^{y^*_{v,e}}
```


and the chosen signs. Their projected prime data are exactly the selected data, so the result belongs to the orbit. Both the integral lift and the subsequent rounding are taken from the chosen vector and the fixed support alone. The output has polynomial bit length in $`N+H_x`$, hence in $`N+B`$ under the short-relation hypothesis. Ordinary elimination and polynomial-bit Smith computations suffice, and the reindexings attaining the descriptions are exactly those admitting scalings to the resulting tensor.

For the supplied-valuation convention simply use each nonzero $`D z_\pi`$ in increasing order of $`\pi`$, carrying the prime names and omitting zeros. Lift the selected vectors by the same rounding rule and use the primes themselves as bases. This avoids forming any large grouped integer. The input includes the ordinary rational entries, so their original bit lengths bound the norms used above. The output bit length is now polynomial in $`N`$.

### Supports admitting short relations

If $`A`$ is totally unimodular one can take $`B\le m`$. Choose independent rows and express each other row in that basis using a nonsingular minor. The coefficients are zero or signed ones by Cramer's rule. More generally the same construction, clearing the pivot determinant, costs $`B\le m\Delta`$ when every square minor has magnitude at most $`\Delta`$.

There is a bound directly in terms of mode sizes. Suppose there are at least two modes and write $`b=\sum_{j\ge 3} (n_j-1)`$ after designating two modes as the first pair. View the cells as edges of a bipartite multigraph on the first two index sets. Relations for these two modes have a basis of alternating signed vectors on fundamental cycles of a spanning forest, including cycles of length two for parallel edges. Indeed subtracting suitable multiples clears every nonforest edge, and a relation supported on a forest vanishes by deleting leaves. Each cycle has norm at most $`m`$. For every other mode omit one coordinate equation, since the total sum already vanishes. The remaining at most $`b`$ constraints on the cycle coefficients have entries of magnitude at most $`m`$. A rank $`r\le b`$ system has a rational nullspace basis of integral vectors supported on at most $`r+1`$ coordinates, with entries of magnitude at most $`r!m^r`$, by clearing a pivot minor. Returning to cells gives

```math
                      B\le (r+1)!\,m^{r+1}
```


for nonempty support. This proves the $`Q_d N^{O(1)}`$ bound for each fixed $`b`$ without any supplied arithmetic data, in particular for matrices of arbitrary support. For arbitrary order another sufficient condition is that the rational kernel be spanned by balanced differences of two pairs of cells. One can list all such differences by testing the row sums $`A_e+A_f=A_g+A_h`$ and verify spanning by rank. This condition holds on a full Cartesian product. Fix a base cell and modulo the differences move each nonbase index separately into a copy of the base cell. Every cell vector then lies in the span of the base vector and the vectors for cells changed in one index. Their incidence rows are independent by looking at each nonbase index in turn and finally at the base cell. This proves spanning with $`B\le 4`$ and no dependence of the polynomial exponent on the tensor order.

## Finite abelian coefficient groups

Use additive notation and split the cyclic coefficient factors into prime powers by the Chinese remainder theorem. Trial division is polynomial in the charged orders. Process these coordinates successively, moving the remaining coordinates by the chosen reindexing and retaining the full residual reindexing group $`J`$. This works because scalar variables in different primary coordinates are independent. At one step write the coefficient group as $`R=\mathbb Z/\ell^a\mathbb Z`$.

If $`\ell`$ divides $`|J|`$, then $`\ell\le d`$ since the order of $`J`$ is the product of its composition factor orders. Use $`E\times R`$ and encode the entries by the graph of the coefficient function. Include $`V`$ as before. Adjoin to the reindexing group the action of $`R^V`$ by translation by $`A s`$ in the cell fibers. The elementary translations for the individual indices generate this action. The kernel over $`J`$ is an abelian $`\ell`$-group, so the string theorem still applies at $`d`$. Projecting the answer gives all reindexings that attain the chosen coefficient vector up to a scaling.

Suppose instead that $`\ell`$ does not divide $`|J|`$. In this case adjoining the translations could increase the composition parameter. Take the quotient

```math
                 M=R^E/A R^V
```


with its induced $`J`$-action. Canonize a class successively modulo $`\ell^i M`$, for $`i=0,\ldots,a`$. After choosing a class modulo $`\ell^i M`$, its possible lifts modulo $`\ell^{i+1} M`$ constitute an affine space over the prime-field vector space $`\ell^i M/\ell^{i+1}M`$. The residual subgroup acts affinely on that fiber. A fixed origin exists, since the average of the orbit with multiplicities of any point is defined over $`\mathbb F_\ell`$ and invariant. Find one by solving the generator fixed-point equations. Now use the [nonmodular vector theorem](../FixedParameterCanonization/Subsets.md#thm-nonmodular) with the string bound at $`d`$. The hypothesis on the characteristic persists for all residual subgroups. All coordinates and lifts can be computed by Smith form of $`A`$ modulo $`\ell^a`$. In these coordinates $`M`$ is a direct sum of cyclic groups of orders dividing $`\ell^a`$. Taking successive powers of $`\ell`$ gives the indicated vector spaces, and applying each generator to an origin and to its basis translates gives the affine maps.

At the end choose a fixed representative in $`R^E`$ of the canonical quotient class using the same Smith coordinates. Every label attaining the class admits a scaling to this representative. For either prime case and any attaining reindexing, solve $`A s`$ equal to the required coefficient difference by Smith form. A particular solution and the kernel describe all choices. Combining primary coordinates gives the full answer. If generators of the finite monomial stabilizer are desired, take one scaling lift for each reindexing stabilizer generator and include the pure scaling kernel. These generate the stabilizer by projection.

There are polynomially many stages and each group or vector space used in a call has a polynomial-size presentation in the original data. Successive calls retain the subgroup on the original indices. Their costs therefore add. In the finite case the only additional prime-field charges are bounded by the explicitly charged cyclic orders. In the rational case the sign action uses $`2m+n`$ points, and the other data consist of rational labels and integer matrix operations of the sizes proved above. This establishes the stated bounds.
