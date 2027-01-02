# Statistical zero knowledge for span tests and integer path sums

**Theorem.** Given a polynomial list of queries to languages in statistical zero knowledge, one may combine their answers by a polynomial-size span program over an explicit finite field, allowing **both signs** of any answer. The resulting language is in $\mathsf{SZK}$. One can also take any bits of polynomial-size integer weighted path sums, including determinants, and combine the resulting bits by a polynomial-size Boolean formula. Any constant number of these layers is allowed.

Here and below the list, field and combining description must be produced in deterministic polynomial time from the original input without knowing the answers. Take a fixed finite family of source languages or one uniform tagged language. Promise queries must be in their promises. The result concerns deciding a specified Boolean output. It does not reveal an entire answer vector to a verifier.

In particular one may mix graph isomorphism, dense finite-field tensor isomorphism and special-linear tensor isomorphism, test directed reachability using both positive and negative edges, or ask whether an integer determinant formed from the answers is positive. These conclusions need no tensor counting hypotheses.

## 1. Signed span programs

Use the equality $\mathsf{SZK}=\mathsf{NISZK}^{h}$, the completeness of Image Intersection Density and its polarization from [Chailloux, Ciocan, Kerenidis and Vadhan, Theorems 1.2 and 4.3 and Lemma 6.1](https://people.seas.harvard.edu/~salil/research/NIZKhelp-eprint.pdf). We also use closure of SZK under complement, as in [Sahai and Vadhan](https://web.cs.ucla.edu/~sahai/work/web/2003%20Publications/J.ACM2003.pdf). Thus for either literal of a query there are two polynomial-size samplers $D_0,D_1$ satisfying the following conditions for any specified inverse-polynomial $\epsilon>0$.

* For a true literal the laws are at total variation distance at most $\epsilon$.
* For a false literal a draw from either law belongs to the support of the opposite law with probability at most $\epsilon$.

In the second assertion it is important to use mutual disjointness. Large statistical distance by itself would not justify this support test.

Take a target $t$ and columns $a_i$ each labeled by a literal or constant. Accept when $t$ lies in the span of the true columns. If even the full span misses $t$, the answer is constant. Otherwise define a sampler for each bit $b$ by choosing uniformly in the affine space

$$
             \sum_i u_i a_i=bt .
$$

For every bit of every coefficient $u_i$ in fixed-width encodings, use the bit to select one of the two samplers for that literal. Output their ordered independent samples. Let $L$ be the total number of coefficient bits. A particular solution and a kernel basis give the uniform coefficient law. To sample from an arbitrary finite field with a bounded fair tape, cap rejection sampling to make failure at most $\epsilon$. On failure output a special symbol, with a tag disjoint from all valid outputs. The failure probability is the same on both sides and conditioning on success gives exactly the required law.

On acceptance translate the affine space for zero to the one for one by a solution for $t$ supported on true columns. Under this coupling the false columns use identical selectors. At true columns the product laws differ by at most $L\epsilon$ by a hybrid over the bits. This bounds the distance after averaging.

On rejection consider any valid output also attainable from the opposite sampler. Any two coefficient witnesses for it must differ on at least one false column, since their difference represents $t$ up to sign. At some bit of a false column the drawn value therefore belongs to the opposite support. Conditional on the first vector, a union bound over its bits costs at most $L\epsilon$, **regardless of how many alternative vectors there are**. This argument works in either direction. Including failure, the overlap probability on either side is at most $(L+1)\epsilon$. Set $\epsilon=1/(12(L+1))$. This gives an Image Intersection Density instance, proving the claim.

For monotone span tests on the three comparisons one can use the stronger exact laws of [Protocols, §§1–4](Protocols.md) and obtain perfect simulation with the time bounds there. The signed extension here gives statistical simulation. It uses no closure under arbitrary polynomial-time truth tables.

## 2. A modular path sum as a span test

Take a polynomial-size directed acyclic multigraph with a start and a terminal vertex. For each edge specify a polynomial-bit integer weight and a literal deciding whether the edge is enabled. Constants are allowed. The quantity $F$ is the sum over enabled start-to-terminal paths of the products of their weights. Negative weights and empty sums are allowed.

For a prime $p$ and a prescribed residue $a$, the predicate $F=a\bmod p$ is a span test. Over $\mathbb F_p$ take one unknown $v_i$ per vertex for the incoming path sum and one $z_e$ per edge for the path sum contributed by that edge. Use equations

$$
 v_i-\sum_{e\ \mathrm{into}\ i} z_e=[i=\mathrm{start}],
 \qquad v_{\mathrm{terminal}}=a .
$$

For an edge $e$ out of $j$ of weight $w_e$, use two unknowns $h_e,k_e$ and equations

$$
 h_e+k_e=v_j,\qquad z_e=w_e h_e.
$$

Permit the column of $h_e$ only when the edge is enabled and that of $k_e$ only when it is disabled. All other columns are unconditional. Missing variables are zero. The available columns span the right side exactly when this system is consistent. In topological order the contributions are forced, giving the claimed test.

Layered configuration graphs now cover polynomial-time logarithmic-workspace machines with read-only access to the listed answer bits. Unroll the clock and attach a common terminal to accepting halts. A transition reading an answer bit has the corresponding literal on its edge. Duplicate edges retain multiplicities. Thus one can use nondeterministic path counts or signed differences, with the latter obtained by changing the sign on the edges from rejecting halts. The list of accessible queries is fixed even if the indices visited depend on earlier answers.

## 3. Integer recovery and determinant gates

Let $B$ be a polynomial bound with $|F|<2^B$. Such a bound follows by multiplying the path length by an upper bound on the sum of the maximum weight bit length and the bit length of the number of edges, plus a constant. Choose polynomially many distinct polynomial-size primes with product $P>2^{B+1}$, possible by [the prime spacing argument](../IsomorphismAndRestrictedCounts/Targets.md). For each prime and every residue use §2. There are polynomially many tests.

For each prime $p$ and residue $a$, precompute the integer in $[0,P)$ congruent to $a$ modulo $p$ and zero at all other primes. Select it bitwise with the corresponding truth value, using zero when false. Sum the resulting polynomial list. Its value is below $sP$ for $s$ the number of primes since exactly one test per prime holds. To recover the residue modulo $P$, compare against all multiples $jP$ for $0\le j\le s$ in parallel and subtract the appropriate one. Subtract $P$ once more for a residue above $P/2$. This recovers the signed integer, including zero.

Each output bit needs only a polynomial-size Boolean formula on the tests. Indeed compress triples of summands to two by bitwise full adders and a shift of carries. This takes logarithmic depth in total. Carry generation on the last pair uses an OR over possible sources of a carry with an AND of intervening propagation conditions, in bounded fan-in logarithmic depth. Comparisons, subtraction and selection also have such circuits. Unroll the bounded fan-in logarithmic-depth output to a formula. Use the [Boolean formula closure of SZK](https://web.cs.ucla.edu/~sahai/work/web/2003%20Publications/J.ACM2003.pdf), or obtain it from §1 by pushing negations down, representing AND by direct sum of span tests and OR by identifying the two target lines in a direct sum. In the latter construction take nonzero targets, treating constants separately. If neither component can supply a nonzero target multiple, their combined columns cannot supply the identified target. Thus any formula on the recovered bits works. This covers reachability by positivity of an unweighted path count in a time expansion, signed majority, exact equality and arbitrary fixed-modulus tests.

For completeness let $M$ be a square integer matrix of polynomial dimension and bit widths, each entry bit a literal or a constant. A path sum for $\det M$ can be built without dividing integers. For the trailing principal submatrix on $i,\ldots,n$ expand $\det(I-zM_{\ge i})$ over formal power series. Schur complementation at $i$ gives its ratio to the next trailing determinant as

$$
 1-z M_{ii}-z^2 M_{i,>i}(I-zM_{>i})^{-1}M_{>i,i}.
$$

The empty determinant is one. This factor is one minus the generating series of nonempty walks from $i$ back to $i$ with all internal indices larger. Through degree $n$, make a layered path choice for each such walk or the empty choice, inserting a minus sign once for a nonempty choice. Use a single running degree counter capped at $n$ across the $n$ successive factors. A transition weighted by an entry is a sum of parallel edges for the enabled bits times their place values, with a negative sign for a signed high bit. All walks, entries and running lengths have a polynomial-size description as an acyclic graph of states indexed by the current factor, vertex, phase and total length. Keep only total degree $n$ and multiply by $(-1)^n$. The telescoping product gives exactly $\det M$. Compare the path formulation of [Mahajan and Vinay](https://cjtcs.cs.uchicago.edu/articles/1997/5/contents.html).

A constant number of layers follows by applying the theorem to the uniform languages of individual output bits at the preceding layer. Equivalently this covers polynomial-size constant-depth circuits on the answers with unbounded AND and OR and integer determinant gates returning binary bits. The bound on the number of layers keeps the composed reductions polynomial. It does not give general adaptive closure.

## 4. Actual graph map counts as inputs to the same theorem

For graphs one may supply **the actual count and its factorization**, without any counted-path oracle, as bits to any of the combinations above. More precisely, the bit languages of these values belong to SZK. This is an application of the path-sum theorem to polynomial lists of ordinary comparisons.

Number the source vertices. For each $i$ let $K_i$ be the automorphism subgroup fixing all vertices strictly before $i$. For every $j$ let $b_{ij}$ indicate that some element of $K_i$ sends $i$ to $j$. These are a single polynomial list of pinned graph comparisons, obtained by the colors and rigid paths in [Checks, §1](Checks.md). An inconsistent pin gives a constant zero. Let $b$ be the original comparison answer. The number of actual maps is

$$
 b\prod_i\left(\sum_j b_{ij}\right).
$$

Indeed $K_{i+1}$ is the stabilizer of $i$ in $K_i$, and the last pointwise stabilizer is trivial. A path graph with consecutive layers, first an edge enabled by $b$ and then parallel edges enabled by the $b_{ij}$ for each successive $i$, has this path count. Section 3 supplies all bit predicates. The empty graph uses the empty product.

For the factorization each individual sum is in $[1,v]$ for $v$ vertices. Its bits are available by the same theorem. For every prime $p\le v$, the contribution of each possible sum to the $p$-valuation is a fixed table entry selected by equality. Add these contributions by the circuits in §3. To output the $k$th prime present in the count, test nonzero valuations and whether exactly $k-1$ smaller primes have nonzero valuation. Parallel prefix sums of the indicators suffice. Supply the corresponding exponent by the same selection, use canonical padding, and give zero its own symbol selected by $b$. All operations have polynomial-size formulas per output bit. Thus thresholds, order bits and factorization bits can themselves serve as signed literals alongside tensor comparisons in the theorem. The argument uses only $v$ possible images of a vertex. A vector in a tensor space can have exponentially many candidate images, so the same query bound has not been proved here for tensor orders.
