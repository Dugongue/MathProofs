# Recovering an optimum as a translation

The unique maximum assumption $M$ is as in [Bias](Bias.md). More generally let a polynomial-time predicate have polynomially many ordered score rows with an always unique highest valid word. Attach a polynomial-time output bit to each word. For a decision presentation in $M$ insert a bottom sentinel with output zero and give every original word output one.

## Scope of the model

Allowing an arbitrary output bit of this always existing winner gives exactly deterministic polynomial time with one parallel batch of $M$ queries. For the forward direction give each word score twice its old score plus its bit and ask for existence above each threshold, including equality. Each yes query still contains the unique winner. Read the largest successful threshold. Conversely, put a zero-score sentinel on each query, shift genuine scores above zero and maximize their sum over the product of query records. The sum has polynomial range, maximization forces the unique tuple of winners, and its bits permit the deterministic combiner. A logarithmic number of adaptive binary queries can be expanded into polynomially many parallel queries.

GI has the required presentation. A certificate consists of a subgroup of the source automorphism group in canonical permutation-group encoding and a canonical representative of a coset of that subgroup consisting of isomorphisms. Check the generators and representative directly and require re-encoding to agree. For clarity, fix the base order of all points. A canonical encoding lists at each successive point stabilizer the lexicographically least element sending the next point to each point of its orbit. These elements generate by successive stabilizer factorization. Least elements of permutation cosets are found greedily, fixing successive images by orbit and stabilizer calculations. These standard polynomial-time operations are used also in [Arvind and Kurur](https://doi.org/10.1016/j.ic.2006.02.002). Rank certificates by the bit length of the subgroup order. Every proper subgroup has at most half the full order, and the full isomorphism coset is unique. All records have polynomial length with fixed padding. For the tensor problems we assume $M$ separately.

## A matching of all but at most one kernel

**Theorem 1.** For each requested output bit $d$ construct two groups as in [Kernels](Kernels.md) with kernel sets encoded by binary words $P_d,N_d$. Let $b\ge 4$ be an arbitrary polynomially bounded precision and $K=2^b$. The groups have positive counts. If $e$ is the winning output, then

$$
 |P_d|-|N_d|=[e=d].
$$

There is a single nonzero translation $t$ on the word coordinates sending $N_d$ into $P_d$, covering everything except the winner alone when $e=d$. Every other translation matches at most $4/K$ of either set. The primary part of $t$ explicitly encodes the full winning word and row. The construction does not use the winner.

**Proof.** In each row allow a blank, a native token for every valid word of that exact score, and $K$ tagged copies of every strictly higher valid word. Include the original row number in the label. Add a further dummy row below all of these, with a blank and $K$ active tokens, accepted for either requested bit. Encode a token of binary label $w$ by

$$
       (1,w,(w_iw_j)_{i<j}),
$$

and the blank by zero. The label includes a type tag and the copy bits, forced to zero when unused. Such a row has at most two ordered pairs giving any fixed nonzero difference. If the flag changes, one endpoint is the blank. Otherwise let the label difference be $a\ne0$, choose $i$ with $a_i=1$ and prescribe $w_i$. The pair-product differences $a_i w_j+a_j w_i+a_i a_j$ force every $w_j$ for $j\ne i$. Changing $w_i$ simply exchanges the endpoints.

Form the product $S$ of the rows. Above the winner every row has one point. The winning row has exactly two points. Below it every row has at least $K+1$ points. Toggling the winning row gives a nonzero period $t$ of $S$. Any other nonzero shift has intersection with $S$ of size at most $2|S|/(K+1)$ by the row bound and the product rule.

Remove the all-blank tuple. Require the lowest active row to be the dummy or to carry bit $d$, using the copied word's bit on synthetic tokens. Let $P_d$ have odd and $N_d$ even active count. Every retained tuple with a lower active row keeps the lowest active row when toggled. A tuple with no lower active row can only be the winner alone, and it is retained precisely if $e=d$. This proves the formula. Taking the dummy active gives each set at least $K|S|/(2(K+1))$ members by the free toggle. Thus an incorrect nonzero shift matches at most $4/K$ of either family, and zero matches none.

Use circuits with the row coordinates as inputs, forcing all products and validity checks. They have one wire assignment per valid tuple. To see the translation on full wire coordinates as well, evaluate rows independently and check validity by a conjunction of row validity outputs. Track whether any row was seen and which row is first, starting from the bottom. Use the direct gates

$$
 \mathrm{first}_i=\mathrm{flag}_i(1+\mathrm{seen}_{i-1}),\qquad
 \mathrm{seen}_i=\mathrm{seen}_{i-1}+\mathrm{first}_i .
$$

Multiply the local bit test by the first indicator and sum, treating the dummy test as one. Compute parity by linear gates and impose its required value by a final linear condition, using the same list of internal coordinates for both systems. On matched tuples, some row below the winner is active. Thus all first, seen and selected bit wires stay fixed. Local differences in the winning row are constant since the two row inputs are fixed, and parity differences are constant. This realizes one translation of all evaluation vectors. Any other shift with the same primary part matches no pair by uniqueness of the forced wires. These linear and quadratic equations can be imposed directly on the matrices in [Kernels](Kernels.md) by homogenizing with coordinate zero. On the original normalized rank-one forms the translation is a congruence by the binary linear map $(c,x)\mapsto(c,x+ct)$, using the extended shift. This is an assertion about kernel encodings, with no asserted isomorphism of the two source groups. $\square$

## One linear consequence suffices

Use $b$ mask bits in every nondummy row for the copy label. The projection of a losing row below the winner onto these bits is the entire cube. The winning row forces zero. Write $D$ for a fixed degree bound, at least two. In the Boolean polynomial ring use the local validity equations and their monomial multiples within degree $D$, reducing squares. One can further close the span under multiplying any element of current degree below $D$ by a variable. This takes polynomial time by linear algebra on the bounded-degree monomials, since only dimension increases matter. Every member vanishes on the valid row, blank included.

**Theorem 2.** If the winning row yields even one nonzero homogeneous linear consequence involving only mask bits in this space, its full word can be recovered in total unambiguous polynomial time. The same holds if a polynomial list of uniformly supplied local encodings with these properties covers the winners, with a common polynomial time bound.

Compute whether the intersection with the mask linear space is nonzero by elimination, with no guessing of proofs. Guess an index and a valid native word, requiring the intersection test on that row. A lower row fails because all masks occur. A higher row has no native word. At the winner the native word is unique. For several tests take their deterministic OR on the row, with a common native encoding and fixed row ordering. There is exactly one accepting path under the stated coverage hypothesis. Splitting by its output gives both UP and coUP.

The use of native words may be improved for uniformity. For any row passing the consequence test, **all strictly higher rows are empty**, independently of whether the tested row has a native word. One may use the lowest such row as an inclusive upper bound on the winning score, then search the remaining rows by [linear restriction](Restriction.md) where applicable. No bounded-degree guarantee is assumed for general circuits.

**Exact promise scope.** On the full promised score model, total unambiguous recovery of the hidden period is equivalent to promise-UP equalling promise-coUP. If the classes agree, inspect the native rows downwards. All queried rows have zero or one word, and both answers have unique proofs. Stop at the first word. One accepting computation recovers it and hence the translation. Conversely put a promised zero-or-one witness predicate above a guaranteed sentinel. Reading whether the period toggles the sentinel decides emptiness with a unique proof. This gives the equality by taking complements. The argument uses the labelled construction. It makes no claim about recovering row labels from abstract group presentations.

