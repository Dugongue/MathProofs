# Exact tensor counts by ordered restrictions of a matrix pencil

An ordinary comparison of three-tensors over $k=\mathbb F_q$ can be written
$$
                P X(s)L^{-1}=Y(Gs)\qquad (s\in S)
$$
for linear pencils $X,Y:S\longrightarrow\operatorname{Hom}(U,V)$ and invertible $G,L,P$. We use the original bases when imposing equations on their determinants. Passing to a dual slot inverts its determinant. All three dimensions are positive, entries are dense and the field has an explicit basis. Write $N$ for the full bit length including any determinant equations and targets, using the same size parameter for both members of a comparison.

[Cheraghchi and Lyu, Sections 3–5](https://hexagonmath.org/pdf/2612.12960v1) use an ordering to compress intermediate sums in counting computation paths. We use the idea of choosing what information to retain after each group of tests. In the present setting every nonempty set of surviving slice maps is a coset. This permits exact compression by generators. The argument below is independent of the quantitative tensor identities and simulation theorems in that preliminary manuscript.

## 1. The width and the result

Use a fixed deterministic polynomial-time rule to recover the following data. The rule may report inapplicability. Its domain and the data specified as intrinsic must be preserved by ordinary comparisons. Section 6 gives a rule using only the unmarked tensor.

* On $S$ recover an intrinsic flag, allowing just $0<S$. On each successive quotient one may recover an unordered direct sum of blocks with colors, each color having constant block dimension within that quotient. One whole block is allowed. Choose adapted bases. In these bases the ambient group $W$ is block upper triangular along the flag, with unrestricted strictly upper blocks. Each diagonal grade allows arbitrary invertible changes within the recovered blocks and arbitrary permutations of blocks of equal color. A comparison must respect the flag, blocks and colors.
* Use a polynomial list of intrinsic tests indexed in corresponding order on comparable inputs. A test has a value $x_i$ on the source and $y_i$ on the target. The values lie in a $W$-set, with equality and the action computable in polynomial time on the images of these two values. For every ordinary comparison its slice map satisfies $Gx_i=y_i$. Unequal discrete formats of these data certify inequivalence.
* Always include the final value $x_*=[X]$ modulo **one common pair** of endpoint maps $P,L$, with $W$ acting by precomposition by the inverse. Thus $Gx_*=y_*$ is necessary and sufficient for a lift. The other tests may use independent endpoint pairs. Examples are restrictions to successive flag spaces and pencils obtained by projecting to intrinsic pairs of endpoint summands. The tests need no canonical representative of a matrix tuple. For fields of size greater than $N^2+4$ use the pencil tests specified in Section 4, or any tests satisfying the single-scaling property there.

In particular, equality of the endpoint classes of two pencils needs only constructive module isomorphism by [Brooksbank and Luks](https://ix.cs.uoregon.edu/~luks/ModIso.pdf). On $U\oplus V$ take the two diagonal projections and one lower off-diagonal arrow for each basis slice. Isomorphism forces the two blocks $L,P$ and exactly the desired equations. Store any translated test value by its original data and a single matrix from $W$.

Order the auxiliary tests, with the full test last. Start with $H_0=W$. At step $i$ define
$$
 H_i=\operatorname{Stab}_{H_{i-1}}(x_i),\qquad
 b_i=[H_{i-1}:H_i].
$$
Let $b(X)$ be the least possible maximum $b_i$ over the orders. The last subgroup is the projection to $S$ of the entire ordinary self-comparison group. The successive indices measure the numbers of different values of **the next test alone**, after all earlier tests have been fixed.

**Theorem.** For any integer $B\ge1$ one can recognize $b(X)\le B$ and, on passing sources, compute the exact number of comparisons to any target satisfying any simultaneous equations on products of signed binary powers of the three determinants, with specified nonzero targets. The deterministic bit cost is polynomial in $N+B$. The field, all dimensions, the number of blocks and the product $\prod_i b_i$ are unrestricted.

In particular for each polynomial cutoff this gives total $\mathsf{FP}$ with a distinct symbol for failed source tests, and ordinary and special-linear decision in $\mathsf P$ with rejection outside the domain. Doubling the cutoff gives cost polynomial in $N+b(X)$ for every source where the rule applies. Taking the trivial flag and no auxiliary tests always gives an applicable rule, with potentially enormous width.

## 2. Ordered orbit calculations

First consider only the source. Try the remaining auxiliary tests in fixed order until one has orbit size at most $B$ under the current subgroup. Compute an orbit by breadth-first traversal, stopping at $B+1$ distinct values. If no test is affordable, fail. When one succeeds, replace the subgroup by its stabilizer at that test and repeat. Finish with the full test.

This finds an affordable order whenever one exists. Moving any affordable test to the front of a feasible continuation only shrinks the groups encountered before its former position, since all these groups are intersections of stabilizers of fixed objects. After its former position they are unchanged. This argument does not assume that endpoint maps witnessing the auxiliary tests agree. Their simultaneous compatibility is enforced by the full test.

Use orbit representatives $r_z$ carrying $x_i$ to $z$, starting with the identity. The elements $r_{gz}^{-1}g r_z$ for generator steps give stabilizer generators by telescoping along a word. The subgroup order is divided by the orbit size. Initially $|W|$ follows from the unrestricted upper entries, the block general linear orders and the color factorials. Sections 3 and 4 justify polynomial storage of generators, including when the field is large.

Once the source passes, compare over the same chain. Identify adapted bases on matching formats. If the current candidate maps form $cH_{i-1}$, look up $c^{-1}y_i$ in the source orbit. Absence gives zero. Otherwise replace $c$ by $c r_{c^{-1}y_i}$ and the group by $H_i$. This is precisely the new coset. The last representative lifts by module isomorphism. Retain the base comparison in the original bases for determinant calculations.

## 3. Fields of size polynomial in the cutoff and input

Write $n=1+\dim S+\dim U+\dim V$ and $D=\max(N^2+4,B(n+1)+2)$. Suppose first $q\le D$. Initial generators use elementary matrices, diagonal scalings and block permutations. The issue is to keep each successive list short without a general matrix group membership algorithm.

Call a diagonal block of dimension $d$ large if $d\ge3$ and $q^{d-1}>B$. Each corresponding embedded $\mathrm{SL}_d(q)$ lies in every subgroup reached by successful steps. Indeed it acts trivially on any set of at most $B$ points. To see this, restrict the complex permutation representation to the additive first-row subgroup of size $q^{d-1}$ above the diagonal. The complementary $\mathrm{SL}_{d-1}(q)$ is transitive on its nontrivial complex characters, by the trace pairing and transitivity on nonzero vectors. If one such character occurred, all would occur, as well as a trivial character from the constant vector. This exceeds the degree bound. Hence the row subgroup acts trivially and its conjugates generate the special linear group. Induct on the steps, applying this to each successful orbit.

Project a current list to the action on diagonal grades, retaining the block permutations, the full matrices on the other blocks and just determinants on the large blocks. This is an explicit permutation action of polynomial degree. Use the disjoint unions of the vector sets of the other blocks, copies of $k^\times$ for the large blocks acted on by the determinants, and the block labels. Indeed $q^d\le qB$ on the other blocks of dimension at least three, and $q^2$ suffices on smaller ones.

Here is a direct way to shorten a list of subgroup generators. Keep the elementary generators of the embedded large special linear groups. Process the list one element at a time.

1. In a fixed ordering of permutation points, cancel the successive images by stored elements fixing the preceding points. If an image has no representative at this stage, store the current residual as its representative and end this insertion. Include identity representatives. This uses at most the square of the permutation degree in stored matrices.
2. After all permutation images cancel, remove the diagonal blocks by the known embedded special linear groups. The residual is upper unitriangular.
3. Treat the strict upper entries in increasing distance from the diagonal, using a fixed order for ties. Within each entry treat its prime-field coordinates in order. On the subgroup with all earlier coordinates zero, the next coordinate is additive by matrix multiplication. At the first nonzero coordinate without a pivot, store the residual and end this insertion. Otherwise cancel by a power of the stored pivot. A fully reduced residual is the identity.

Every stored element belongs to the subgroup and every input element is a product of retained elements and inverses. There is no requirement that this table test membership of arbitrary new elements. The polynomial bound on the size of each replacement list prevents multiplication of list sizes along the chain.

## 4. Fields too large for enumeration

Suppose $q>D$. Let $W^0$ be the subgroup with no block permutations. We first prove
$$
                   b(X)\le B\quad\Longrightarrow\quad
                   W^0\le \operatorname{Stab}_{W}(x_*).
                   \tag{1}
$$
For each individual coordinate consider the group scaling it by $t\in k^\times$ and fixing the others. At step zero it is present. If entirely present before a successful step, its intersection with the next subgroup has index at most $B$. An index bound alone does not force this cyclic group to survive. We therefore first use the following convention on the auxiliary tests for this field range.

**Pencil tests.** Each auxiliary test is the endpoint class of a pencil on a coordinate subspace or subquotient stable under $W$, with the natural induced slice action. One may first project to an intrinsic endpoint pair, so the sum of the endpoint dimensions is at most $n$. The full pencil is included. More generally the required property is that, on any coordinate scaling subgroup, the parameters preserving the test are either the whole subgroup or exactly those for which scaling one slice of some pencil preserves its endpoint class. The sum of the two endpoint dimensions of that pencil must be at most $n$. Only this property is used for $q>D$.

When a single coordinate scaling acts on one slice, let $T\le k^\times$ be the parameters preserving its endpoint class. If $[k^\times:T]\le B$, then $|T|>n$. Take $t\in T$ of order greater than $n$ and an endpoint lift $P,L$. On $U\oplus V$ the operator $A=L\oplus P$ commutes with the unscaled arrows and conjugates the selected arrow to $t$ times itself, replacing $t$ by its inverse if necessary.

Over the algebraic closure arrange the nonzero eigenvalues of $A$ into directed paths $\lambda\to t\lambda$ whenever both occur. No cycle is possible since the order exceeds the dimension. Give successive generalized eigenspaces along each path degrees $0,1,\ldots$. The grading descends to $k$ by Frobenius stability. The unscaled arrows preserve degree and the selected arrow increases it by one, since it maps generalized $\lambda$-vectors to generalized $t\lambda$-vectors or zero. Consequently scaling degree $j$ by $z^j$ gives an endpoint lift for every $z\in k^\times$. This proves $T=k^\times$ and the induction for all coordinate scalings.

For every allowed elementary off-diagonal subgroup $I+aE_{ij}$, its intersection with the next subgroup is normalized by all coordinate scalings. It is therefore trivial or the whole additive group of order $q>B$. The former cannot occur on a successful step if the subgroup was present before. These elementary subgroups and the scalings generate $W^0$, proving (1).

To test (1) directly, choose a single $t$ of order greater than $n$ by testing the first $1+\sum_{j=1}^n j$ nonzero elements if there are this many. If there are fewer, enumerate the field. The bound on roots of $z^j-1$ and cyclicity guarantee success. Test a lift on the full pencil of each scaling by $t$ and each allowed elementary matrix with parameter one. The grading proof and conjugation show these tests suffice. A failure certifies excessive width. If all succeed, $W^0$ fixes the full source class and therefore every auxiliary source value, by their necessity for ordinary comparison. The entire chain now runs on the pure permutations of blocks. Indeed $W^0$ is normal and contained at each stage. The subgroup order carries its full known order as a factor. Generator shortening uses only the permutation part of Section 3.

The grading calculation needs no eigenvalue factorization. For each $0\le j<n$ the sum of spaces having degree at least $j$ is the intersection of the kernels of
$$
                 \chi_A(t^{-i}A)^{n}\qquad (0\le i\le j).
$$
Here $\chi_A$ is the characteristic polynomial. On a generalized eigenspace the factor kills the space precisely when $t^{-i}\lambda$ is an eigenvalue, and otherwise is invertible. Dimensions at consecutive steps, separately on the two endpoints, therefore give the determinant exponents of each scaling lift.

## 5. Counting the fibers

Let $H$ be the final slice subgroup. The kernel of projection to it consists of the units of the endpoint algebra
$$
 R=\{(l,p)\mid pX(s)=X(s)l\text{ for all }s\}.
$$
Compute $J=\operatorname{rad}R$. If
$R/J=\prod_i M_{a_i}(\mathbb F_{q^{f_i}})$, its unit count gives
$$
               |R^\times|=q^{\dim J}\prod_i|\mathrm{GL}_{a_i}(q^{f_i})|.
$$
On the two radical filtrations of $U,V$ let $m_{Ui},m_{Vi}$ be the total simple multiplicities of component $i$. Its determinant contribution in slot order $G,L,P$ runs over
$$
                  (1,z^{m_{Ui}},z^{m_{Vi}})\qquad (z\in k^\times)
$$
by surjectivity of the determinant followed by field norm. The radical units are unipotent.

For background see [Rónyai on finite algebras](https://www.sciencedirect.com/science/article/pii/S074771710880017X). Here is a factorization-free calculation. For $p=\operatorname{char} k$ choose the least positive $b$ with $p^b\ge\dim R$. Modulo the commutator vector space the $p$th-power map is additive by cyclic rotation of words and kills commutators since $(xy)^p$ and $(yx)^p$ are cyclic shifts. Its $b$th iterate is Frobenius semilinear. Then $x\in J$ exactly when every $(xy)^{p^b}$ belongs to the commutator space. One direction is nilpotence. In the other direction a nonzero image of $x$ in some simple matrix factor allows a $y$ with nonzero matrix trace of $xy$ in that factor, by the nondegenerate trace pairing there. Its $p^b$-power trace is still nonzero, impossible for a sum of commutators. These tests are linear after inverse Frobenius and need only basis elements $y$. In the center of $R/J$ solve $z^q=z$, obtaining a split algebra $k^h$ for the $h$ simple factors. A basis separates the coordinates. Put $A=\{z\in Z(R/J):z^q=z\}$.

**Computing multiplicities without splitting fields.** For the $A$-modules $Z(R/J),R/J$ and all the radical grades, compute ranks on the coordinates of $A$, grouping coordinates with identical data. A presentation of any such module is obtained from the surjection from the free $A$-module on a $k$-basis. Compute its kernel over $k$ and use a $k$-basis of the kernel as $A$-generators of relations. Perform matrix elimination over $A$. At a nonzero nonunit pivot $a$ split the current algebra as $aA\oplus\operatorname{ann}(a)$ and continue separately by projection. The two units of these summands are the corresponding projections of the old unit. Every split increases the number of pieces, bounded by $h$. Zero tests, inverses on a piece and annihilators are linear algebra. Use a common refinement for the finitely many presentations. On a resulting piece the ranks of the first two modules are $f_i$ and $a_i^2 f_i$, respectively. A grade rank divided by $a_i f_i$ gives its multiplicity. The number of simple factors with this joint record is the $k$-dimension of the piece. No individual idempotents inside a piece are needed, since identical determinant columns generate the same image.

When a comparison exists the total unrestricted count is $|H|\cdot |R^\times|$. Let $D_X$ be the determinant image of the full source stabilizer. Include the monomial columns from $R^\times$ above. For small fields lift each generator of $H$ by module isomorphism. Their determinant triples together with the kernel columns generate $D_X$, which may be enumerated in the group of size $(q-1)^3$.

For $q>D$ include instead the following contributions.

* For each coordinate scaling include the monomial column from the grading in Section 4, with slice exponent one and endpoint exponents equal to the sums of degrees with multiplicities. Use the lift convention $P X(s)L^{-1}=X(Gs)$.
* No extra columns are needed for elementary additive subgroups. Modulo the kernel determinant image, taking the determinants of any lift defines a homomorphism from $H$. Its target has order prime to the characteristic, so it kills each such subgroup.
* Lift the generators of the final pure block permutation subgroup by module isomorphism and include their determinant triples. Modulo the monomial columns their orders have prime divisors at most $\dim S$, since the permutations act on at most that many blocks.

Let $F$ be the monomial map from triples to the left sides of the requested equations. Divide the target by the image of the base comparison's determinant triple to obtain $y$. If $y\notin F(D_X)$ return zero. Otherwise return
$$
                    \frac{|H|\cdot |R^\times|}{|F(D_X)|}.
$$
This follows from equal sizes of the fibers of a group homomorphism.

For completeness, compute this last membership and size for large $q$ as follows. On the image under $F$ of the monomial columns use [integer Smith form with multipliers](https://doi.org/10.1137/0208040). Apply the output row operations to $y$ and the remaining triples after $F$. The monomial image is now a product of power subgroups with exponents $d_j$, allowing $d_j=0$ for a missing direction. Its order is the product of
$$
                        u_j=(q-1)/\gcd(q-1,d_j).
$$
Power coordinate $j$ by $u_j$ to represent the quotient faithfully in a product of field multiplicative groups. The remaining generators there have orders supported on primes at most $\dim S$. Check that the transformed target also has this property by raising it to the largest divisor of $q-1$ supported on those primes, computed by trial division. Project to each small prime power separately by Chinese remainder powering. For each prime, among all coordinates of the target and generators select one of largest order. It generates a cyclic group containing every coordinate at this prime. Read exponents one digit at a time by powering to order at most the prime after removing previously determined digits, testing all possible digits. Linear congruences now give membership and subgroup size by Smith form. Multiply the quotient size by $\prod_j u_j$. This uses no primitive element of the entire field multiplicative group.

## 6. An unmarked family with exponentially many values of the full test

Here is a rule for $q\le N^2+4$. Form the endpoint algebra $R$ and split its primitive central idempotents. In a commutative finite algebra the elements fixed by $q$-powering form a product of copies of $k$, one per local factor. Indeed each residue field has just $k$ fixed, the radical contains no nonzero fixed elements, and scalar multiples of the factor idempotents lift these values. Split by the values of a basis, using all $q$ elements. Require the resulting pairs to have positive endpoint dimensions and to be distinguishable by their dimensions and order them by these dimensions. Every pencil arrow respects this decomposition by the intertwiner equations.

Let $E_i\subset S^*$ be the span of the coefficient functionals of the pencil on the $i$th endpoint pair. Use the nonzero intersections $E_i\cap E_j$ for distinct pairs, identifying repeats. Require that these subspaces sum directly to $S^*$ and that each $E_i$ be a sum of them. Name each subspace by the first pair giving it. This gives an intrinsic decomposition with distinct colors, dualized on $S$. Use each endpoint pair's pencil as a test, retaining the whole slice domain. If $J_i$ lists the recovered summands occurring in $E_i$, the orbit at this test is at most
$$
                       \prod_{j\in J_i}|\mathrm{GL}_{d_j}(q)|,
$$
where $d_j$ is the summand dimension. Once all tests pass for a given slice map, their endpoint lifts assemble by direct sum. Hence the last index is one. In particular the bound $\max_i\sum_{j\in J_i}d_j^2\log_2 q=O(\log N)$ suffices, with unbounded total dimension and unrestricted local endpoint sizes. The adaptive theorem also applies when this simple bound fails.

To exhibit the gap between successive and total orbit sizes, fix $q=2$, $d\ge3$, and an even cycle of length $r\ge4$. Put $S=\bigoplus_j S_j$ with $S_j=k^d$. For each edge $e=\{j,j+1\}$ identify $S_j\oplus S_{j+1}$ in cyclic order with $K=\mathbb F_{q^{2d}}$ by the first and last $d$ members of a power basis. Use as the edge pencil multiplication by this projected field element on $K^{m_e}$, with pairwise distinct multiplicities $1,\ldots,r$. Take the direct sum of these maps with common domain $S$.

Between different edge pencils an intertwiner is zero. A slice zero at one edge and invertible at the other kills one of its endpoint blocks, and exchanging the roles kills the other. Within one edge the slice giving the identity equates the endpoint maps and commuting with all multiplications makes them $K$-linear. Thus $R=\prod_e M_{m_e}(K)$, and the rule recovers the edge pencils and the vertex spaces. It uses no supplied cycle. Each test costs at most $q^{2d^2}$ in orbit size.

The tensor is concise because the edge projections jointly separate $S$ and each edge has an invertible slice. Its centroid is scalar. Indeed centroid endpoint maps commute with all endpoint intertwiners by conciseness, or directly by applying both to every slice. Hence they act by field scalars at each edge. The induced map on the two vertex coordinates of an edge is multiplication by that scalar, and preserves the two vertex summands since the adjacent edge projections are compatible. In detail the dual map preserves each $E_i$ and therefore their pairwise intersections. A multiplier preserving the span of $1,\xi,\ldots,\xi^{d-1}$ in the power basis of $K$ belongs to $k$. Its product with $1$ has degree below $d$, and multiplying by $\xi^{d-1}$ rules out positive degree without any reduction modulo the degree-$2d$ polynomial. Overlaps force all edge scalars equal. The centroid equations commute with extension of scalars, so the tensor is absolutely indecomposable.

Finally an invertible slice change on one edge which lifts on its endpoint pair normalizes the field multiplications up to a nonzero field scalar. Evaluating the equation at $1$ and dividing by the corresponding multiplication gives conjugation on the field algebra, hence a field automorphism fixing $k$. Thus there are at most $2d(q^{2d}-1)$ such edge changes. On a matching of $r/2$ disjoint edges the ambient changes are independent, giving
$$
 [W:H]\ \ge\
 \left(\frac{|\mathrm{GL}_d(q)|^2}{2d(q^{2d}-1)}\right)^{r/2}.
$$
The base exceeds one, for example by $|\mathrm{GL}_d(2)|\ge2^{d(d-1)}$ for $d\ge3$. This proves an exponential separation in the number of recovered summands. The count algorithm needs only the successive orbit bounds. There is no claim that every tensor admits a polynomial-width rule.
