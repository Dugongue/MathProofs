# Modular counting for tensor isomorphism with the finite field in the input

**Theorem.** Fix only the integer modulus $m\ge2$ and an upper bound on tensor order. Allow the finite field $k=\mathbb F_q$ itself to be input in the standard polynomial representation, with characteristic written in binary. Ordinary and special-linear tensor isomorphism admit polynomial witness predicates of count one modulo $m$ on positive instances and zero modulo $m$ on negative instances. The same holds for named systems of tensors and mixed primal and dual spaces with any polynomial list of prescribed products of integer powers of determinants. In particular both problems are in $\oplus\mathrm P$.

The field presentation consists of a prime and a monic irreducible polynomial over that prime field. Invalid strings may be rejected by [deterministic primality testing](https://annals.math.princeton.edu/2004/160-2/p12) and the field polynomial test below. Each dimension is charged in the input size, as for explicitly based diagrams. The construction works with unbounded characteristic and unbounded field degree. The unambiguous preliminary choices used below are part of the witness. No deterministic construction of a quadratic nonresidue for large primes is assumed.

## Why the local test suffices

Write $G$ for the product of the vertex general linear groups and $X$ for all admissible comparisons of two given objects. When nonempty, $X=gH$ for the source stabilizer $H$ satisfying the homogeneous determinant conditions. For a fixed prime $\ell$ take a Sylow $\ell$-subgroup $P$ of $G$. Count pairs of cosets $aP,bP$ passing the test
$$
X\cap bPa^{-1}\ne\varnothing .
$$
Each pair counts once. Fixing $A=aP$, the number of successful targets on a positive instance is
$$
[H:S_A],\qquad S_A=H\cap aPa^{-1}.
$$
Put $r=v_\ell(|H|)$. All points with $|S_A|<\ell^r$ belong to $H$-orbits of size divisible by $\ell$, and each contributes zero modulo $\ell$. The number of remaining points is therefore $[G:P]$ modulo $\ell$. At each such point the contribution is $|H|/\ell^r$. Hence the pair count satisfies
$$
N\equiv [G:P]\frac{|H|}{\ell^r}\not\equiv0\pmod\ell
$$
on a positive instance, and is zero on a negative one. This is the coset identity from *Tensor comparison with determinant constraints is in every fixed modular counting class*. We supply the uniform details needed when enumerating the vectors even in a two-dimensional block may be exponential.

For $\ell^c$ exactly dividing $m$, raise this count to a constant power divisible by $\varphi(\ell^c)$ and at least $c$ by using independent witnesses. The result is zero or one modulo $\ell^c$ as required. Combine the different prime powers by using disjoint tags with constant multiplicities congruent to the Chinese remainder idempotents. Every binary encoding uses a fixed length with out-of-range strings and noncanonical padding rejected.

## The defining prime

When $\ell$ is the characteristic, take the product of the upper unitriangular groups. Indeed
$$
|\mathrm{GL}_n(q)|=q^{\binom n2}\prod_{i=1}^n(q^i-1).
$$
Right multiplication by this subgroup adds earlier columns to later ones. Reduce each column modulo the earlier span by making it zero on the first independent set of rows of the earlier column matrix, using the fixed row order. This gives exactly one invertible representative of each coset.

Pull the data back by $a,b$. Determinants are constant on the test coset. The group acts by unitriangular matrices on the polynomial-dimensional table space. Give earlier primal basis positions higher levels, reverse on duals, and add levels on tensor products. Each group element differs from identity by a map increasing levels. Maintain the coset $u_0K$ of solutions through the previous levels. On $K$ the next level of $u x'-x'$ is additive, by expanding $(uv-1)x'=u(v-1)x'+(u-1)x'$. Require this level to equal that of $u_0^{-1}y'-x'$ for the pulled-back pair $x',y'$. Impose one prime-field component at a time.

Start with elementary shears in order of increasing distance from the diagonal, using a prime-field basis of $k$ at each position. Their ordered products with exponents zero through $\ell-1$ are unique by the first differing coordinate and fill the group by order. To impose an additive coordinate, check consistency if all current generators have zero image. Otherwise choose the last generator with nonzero image to attain the desired value by one power. Correct the earlier generators by right multiplication by powers of that generator to have zero image, and delete it. Leading positions on the list are unchanged, so the remaining ordered products fill the kernel by order. This proves the polynomial bound also for large field degree.

## Cross characteristic and unique auxiliary choices

Suppose $\ell$ differs from the characteristic. The witness first gives a short auxiliary field $L/k$ and some roots of unity by a rule having **exactly one** valid transcript. Fix an order on polynomial-basis codes in every field.

* For odd $\ell$ put $d=\operatorname{ord}_\ell(q)$. All irreducible factors of $1+X+\cdots+X^{\ell-1}$ have degree $d$ by the Frobenius orbit of a primitive root. Require the full sorted list of monic irreducible factors, checked by multiplication and irreducibility. Use the first factor to present $L$ of degree $d$, taking $L=k$ when $d=1$.
* For $\ell=2$ and $q\equiv1\pmod4$ take $d=1$ and $L=k$.
* For $\ell=2$ and $q\equiv3\pmod4$ put $d=2$. Obtain a generator of the two-part of $k^\times$ as described next. It is a nonsquare since the multiplicative group is cyclic. Use its square root to define $L$ by a monic quadratic.

In any required field $F$ with $a=v_\ell(|F|-1)>0$, choose the least nonidentity $\ell$th root of unity by requiring all $\ell$ roots in sorted order. Starting with this root, for each $1\le j<a$ choose the least of all $\ell$ roots of $X^\ell=\zeta_j$, where $\zeta_j$ has order $\ell^j$. Require the full sorted list of distinct roots at each step. These roots exist and all have order $\ell^{j+1}$. The last choice is a generator of the full $\ell$-part. There are at most $\log_2|F|$ steps. The irreducibility test for degree $e$ over size $Q$ checks divisibility into $X^{Q^e}-X$ and coprimality with $X^{Q^{e/r}}-X$ for every prime $r\mid e$. This follows by factoring the field polynomial into the irreducibles of degrees dividing $e$. Repeated powering modulo the input polynomial suffices. Factoring the small degree $e$ by trial division is polynomial in its unary size.

The only matter for counting is uniqueness and polynomial verification. These preliminary choices contribute multiplicity one to each pair witness. All remaining steps are deterministic given those choices.

## An explicit Sylow subgroup and one code per coset

Write $n=dt+s$ with $0\le s<d$. On each full $d$-block identify the space with $L$ over $k$. Let $C$ be the $\ell$-part of $L^\times$ acting by multiplication. For odd $\ell$ or $d=1$ take $C$ as local group. For $\ell=2$ and $d=2$ also include $z\mapsto z^q$, which normalizes $C$ and is not multiplication. Permute the $t$ blocks by a Sylow $\ell$-subgroup of the symmetric group. Act trivially on the remainder for odd $\ell$, and on a residual line for $\ell=2$ take the two-part of $k^\times$. Take products across vertices.

For odd $\ell$, only multiples of $d$ contribute to the valuation of the general linear order, with
$$
v_\ell(q^{dj}-1)=v_\ell(q^d-1)+v_\ell(j).
$$
For $\ell=2$ and $q\equiv1\pmod4$ the same formula holds for $d=1$ on all exponents. For $\ell=2$ and $q\equiv3\pmod4$ it holds on even exponents with $d=2$ since $q^2\equiv1\bmod8$, and each odd exponent contributes $v_2(q-1)=1$. This follows by the binomial theorem on successive $\ell$th powers and factoring powers of exponent prime to $\ell$. The extra involution in each nonsplit two-dimensional block supplies the extra factor two required by the preceding odd exponent. Thus the construction gives a Sylow subgroup $P$. On $\ell^i$ letters the permutation factor uses iterated wreath products with cyclic groups of order $\ell$ rotating the $\ell$ equal children. Disjoint copies according to the base-$\ell$ digits of $t$ give order of valuation $\sum_{j\ge1}\lfloor t/\ell^j\rfloor$.

An invertible matrix $a$ restricted to a source block is a tuple of functionals on $L$, written uniquely as $\operatorname{Tr}_{L/k}(c_i z)$ by nondegeneracy of the field trace. Precomposing by multiplication in $C$ multiplies all $c_i$ by the same scalar. Take the first nonzero $c_i$ and divide the tuple by its $\ell$-part. Obtain this part by powering with exponent one modulo $|C|$ and zero modulo $(|L|-1)/|C|$. This gives a unique representative for local multiplications. When the involution is present take the lesser of the normalized tuple and its coordinatewise $q$th power. The residual line has just the multiplication step.

Within each vertex these full block codes are distinct since equality would give the same image subspace for two blocks of an invertible matrix. Minimize their sequence under the permutation factor. At each position move the least remaining code attainable there into that position, then pass to its point stabilizer. The choices leave one sequence by induction. Point orbits need only the block set. The group list operations are given below. Decode the normalized tuples by linear algebra and keep the residual block in place. This gives one canonical matrix in each $aP$ and hence a polynomial-time unique code test.

## Group operations with large cyclic factors

There is an explicit descending subgroup chain for $P$ with successive quotients of order $\ell$. Read a single rotation at a time in each permutation tree, parents before children, with earlier rotations fixed. Once the blocks are fixed read the individual involution bits. Finally read the cyclic components in low digits first. In a cyclic group of order $\ell^a$ with the first $i$ digits zero, raise to $\ell^{a-i-1}$ and compare with the $\ell$ powers of the known element of order $\ell$. This reads the next digit as a homomorphism. All block data can be read from matrix images of the field basis. The chain length is polynomial and only normality in the immediately preceding subgroup is needed.

Given generators of a subgroup, keep one representative with leading digit one per occupied level. Sift an element by removing powers of those representatives on the left. At the first missing nonzero digit insert the remaining element normalized by an exponent inverse modulo $\ell$. It still generates the same cyclic subgroup. Sift input generators, then $\ell$th powers and pairwise commutators of representatives until no insertion occurs. There are at most the chain length many insertions.

Ordered products with exponents zero through $\ell-1$ are distinct by their first difference. They fill the subgroup by induction from the end. For each representative $v$ its $\ell$th power and commutators with later ones sift through later levels since the leading digit vanishes. Thus $v$ normalizes the later subgroup, using finiteness for equality, and adjoining it gives index $\ell$. This proves the claim and computes the order.

For an action with a polynomial-size orbit choose a representative $t$ at each orbit point. Then $\overline{st}^{-1}st$ for generators $s$ and inverses generate the stabilizer by telescoping a word, where the bar denotes the chosen representative at the new image. Compress the resulting lists after each operation.

A prescribed value of a multiplicative character $\theta$ on the current subgroup can be imposed efficiently even if its image is exponentially large. The image is a cyclic $\ell$-group in $L^\times$, of order the maximum order $\ell^b$ of the generator images. Check that the requested value is nonzero and has order dividing $\ell^b$. If $b>0$ impose the equation after raising both sides to $\ell^{b-1}$, using the group action by multiplication on at most $\ell$ values. Correct the coset representative and pass to the kernel of this small image. Continue on the corrected equation with successively smaller exponents down to one. Trivial images are checked directly. The number of steps is at most $\log_2|L|$.

## Solving the local comparison without listing the alphabet

Over $L$ every full block is monomial. Indeed the coordinates of $z$ under all embeddings $z\mapsto z^{q^i}$, extended $L$-linearly after scalar extension, give an isomorphism to $L^d$ by separability. Multiplication acts diagonally, and the extra involution when present interchanges coordinates. The dual actions are also monomial. So all tables have a common polynomial-size set of coefficient positions on which $P$ acts by permutation with nonzero multipliers. The group elements are always the original $k$-linear maps. The extension is used to express the tests.

Pull the tables back by $a,b$ and first impose the determinant conditions using the character procedure. At a recursive step retain a coset $zK\subseteq P$ and a $K$-stable set of positions on the input side. The test asks for agreement of the moved input and target on the images of those positions. Equivalently pull the target back by $z$ and compare on the stable set. A nonempty solution is a coset, since the data on this stable coordinate subspace have a stabilizer in $K$.

Use the orbit and block recursion of [Luks](https://ix.cs.uoregon.edu/~luks/iso.pdf) on the **positions** alone.

* On a singleton the multiplier is a character of $K$. Check the zero pattern and, for nonzero values, prescribe the required ratio by the preceding procedure.
* On an intransitive set process the orbits in succession, retaining the current coset. Subgroups still preserve each remaining orbit setwise.
* On a transitive nonsingleton set take a maximal proper invariant equivalence under coarsening. Start with singletons and try merging pairs of classes, closing under the generators and taking equivalence closure until stable. Retain any coarsening that leaves at least two classes, until no further merge works. The induced permutation group on the classes is primitive and an $\ell$-group. A central subgroup of order $\ell$ in the induced group must be transitive, since its orbits form an invariant equivalence and its action is nontrivial. Its centralizer on these $\ell$ classes is cyclic of order $\ell$. Hence the kernel of the class action has index $\ell$. Split the coset into the $\ell$ kernel cosets, in each processing the classes separately. Combine successful cosets by taking one representative, all their subgroup generators and the differences from this representative to the others. This generates exactly the whole successful coset since the latter is known to be a coset.

For size $n>1$ the transitive step gives at most $\ell^2$ subcalls of size $n/\ell$, and intransitive subcalls have sizes summing to $n$. The sum of cubes of child sizes is strictly less than $n^3$ in either case. With the compressed subgroup lists this proves polynomial time, including in $\log q$. No field alphabet is enumerated.

## Consequences and scope

For a fixed prime $\ell$ a modular counting oracle recovers the residue of any witness count by tests with added constants. On a nonzero residue, successive restrictions of the witness bits give an actual successful coset pair and all preliminary choices by retaining a nonzero branch. This finds an actual comparison. To get a Sylow subgroup of $H$, count instead single cosets with $|S_A|=\ell^j$, using the homogeneous local test with $a=b$. The residue is zero for $j\ne r$ by orbit sizes and is $[G:P]$ modulo $\ell$ for $j=r$. The subgroup lists above compute $|S_A|$. The same witness search at $r$ supplies the required generators after conjugation. This also yields the valuation and leading digit of every positive comparison count.

The upper bound applies to adaptive polynomial-time decision reductions as well. For each prime guess the transcript of oracle answers, force unused bits zero, and require the simulated run to accept. Multiply the normalized witness counts for answers guessed yes and the complementary counts for answers guessed no. The complement of $b$ is realized modulo $\ell$ by one unconditional path and $\ell-1$ tagged copies of the predicate for $b$. Only the true transcript contributes. The product uses concatenated witnesses of polynomial total length. Use the prime-power normalization above for any fixed composite modulus.

Thus one uniform machine per fixed modulus covers finite fields of all sizes in the stated representation. The modulus is external to the instance. The theorem concerns finite fields and gives no conclusion for infinite base fields. It neither computes the global parity in deterministic polynomial time nor gives a reduction from special-linear to ordinary tensor isomorphism.
