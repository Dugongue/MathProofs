# Exponential-height tests for marginal quantum functionals

Let $O$ be any integral domain of characteristic zero, with fraction field $K$ and any ring seminorm $h$ satisfying $h(1)\le1$. The seminorm controls how much it costs to test an equation. For detecting whether the equation vanishes, use the trivial absolute value. This includes integral tensors with ordinary absolute height. All spaces are finite-dimensional and all logarithms are natural.

At a fixed finite set of at least two sites, partition the sites into $d\ge2$ nonempty groups. Take weights $\theta_i\ge0$ on the groups with $\sum_i\theta_i=1$. Write $F(T)$ for the singleton marginal quantum functional on the resulting $d$-tensor. Over $\mathbb C$ this is the exponential of the supremum over local invertible images of the weighted mean of the one-group marginal entropies of the normalized state. We give an equivalent algebraic definition in Section 1 valid over $K$. Set $F(0)=0$.

An experiment asks a local question at each site, optionally after merging some sites. A response selects a subset of the local alphabet depending only on the local question. For each joint question the reading is the sum of entries of the table in the corresponding box. In particular the **coordinate experiment** lists all tuples of local letters with no merges, asking each site for its coordinate. Using singleton responses recovers the tensor. Other response functions on the same question list give local zero-one linear maps of any competing resource. Grouping into the chosen $d$ groups preserves this description.

**Separation theorem.** Fix a nonzero tensor $T$ and a finite list of competing tensors $\mathcal B$, all over $O$. For every $\delta>0$ there is a constant $C$ such that the following holds for all sufficiently large $k$. Let $S=T^{\boxtimes k}$ be the coordinate experiment answer, with products grouped sitewise. Take any finite list of competing answers $R_j$ to these questions, each from a product $W_j$ of $k$ members of $\mathcal B$. If
$$
 \sum_j F(W_j)\le e^{-\delta k}F(T)^k ,
$$
then there is a test vector $\phi$ over $O$ such that
$$
 \sum_x h(\phi_x)\le e^{Ck},\qquad
 \phi\cdot S\ne0,\qquad
 \phi\cdot R_j=0\quad\text{for every }j.
$$

There is no separate cardinality bound on the list. The height exponent can depend on the gap, the fixed tensors, the partition, the weights and the seminorm. The low-height test is obtained after projecting onto many copies of a **fixed** balanced tensor and descending the resulting coefficients.

## 1. Balanced pieces and a polynomial loss

We first give the algebraic facts needed for the proof. Work over $\overline K$ and use the chosen groups as the separate tensor factors. Call a nonzero tensor in dimensions $a_1,\ldots,a_d$ balanced if a finite group acts linearly and irreducibly on each of these spaces and fixes the tensor under its simultaneous action. The trivial group and dimension one are allowed. Set
$$
 w(a)=\prod_i a_i^{\theta_i}.
$$
For nonzero $T$ define $F(T)$ as the supremum of $w(a)^{1/m}$ over all balanced linear images of $T^{\boxtimes m}$, $m\ge1$. Images use one linear map at each of the $d$ factors. Such images have full individual supports by irreducibility, so this is finite. A nonzero scalar image gives $F(T)\ge1$.

Products of balanced tensors are balanced using the product group. The external tensor products of irreducibles are irreducible by complete reducibility and the scalar commutant criterion. Here complete reducibility follows by averaging projections, and the commutant under independent actions is the tensor product of the respective commutants, by expanding endomorphisms in a basis on one factor at a time.

A balanced tensor in spaces $V_i$ cannot lie in
$$
 \sum_i V_1\otimes\cdots\otimes U_i\otimes\cdots\otimes V_d
 \qquad\text{if}\qquad
 \sum_i\frac{\dim U_i}{a_i}<1. \tag{1}
$$
Indeed for any proposed inclusion embed the finitely generated field of all its data into $\mathbb C$. Irreducibility persists since the commutant dimension is given by matrix rank. Average inner products to make the actions unitary. Each reduced density matrix of the normalized tensor commutes with the corresponding group action and hence is $I/a_i$. The commuting orthogonal projections onto $U_i$ on the respective legs thus have expectations $\dim U_i/a_i$. If the inclusion held, their sum would have expectation at least one, by their joint eigenspace decomposition. This proves (1).

For a tensor $Q$, decompose each leg of $Q^{\boxtimes b}$ into irreducibles for the symmetric group permuting the $b$ copies. The simultaneous action fixes the whole tensor. Consequently each nonzero component in the tensor product decomposition is balanced, and the product of its leg dimensions weighted by $\theta$ is at most $F(Q)^b$. There are only polynomially many components for fixed $Q$. In fact on a leg of original dimension $l$ the commutant has dimension at most $(b+1)^{l^2}$, since a commuting matrix is constant on simultaneous permutation orbits of pairs of basis words, indexed by counts of pairs of letters. The projections onto the irreducible summands are independent members of this commutant. Multiplying the estimates over the legs gives a polynomial bound $P_Q(b)$.

For completeness define $u(Q)$ by taking the infimum over all decompositions into nonzero tensors supported on product subspaces, charging each piece $w(c)$ for its subspace dimensions $c$ and adding the charges. It is monotone under local linear maps, subadditive for sums and direct sums, and submultiplicative. A balanced tensor of dimensions $a$ costs exactly $w(a)$. Indeed assign each piece to a leg where $c_i/a_i$ is smallest, hence at most $w(c)/w(a)$. Summing the assigned subspaces on each leg would contradict (1) if total cost were smaller.

The irreducible decomposition above and the lower bound from balanced images give
$$
 F(Q)=\lim_{b\to\infty}u(Q^{\boxtimes b})^{1/b},\qquad
 u(Q^{\boxtimes b})\le P_Q(b)F(Q)^b .
$$
For the lower direction take any balanced image at exponent $m$ and repeat it at multiples of $m$. The limit exists by submultiplicativity, so it dominates the corresponding $m$th root. It follows that $F$ is monotone and submultiplicative. Supermultiplicativity follows by taking balanced images of the two factors at a common multiple of their exponents and multiplying them.

The diagonal tensor $\Delta_l$ of size $l$ has $F$-value $l$. It is balanced using simultaneous permutations and independent diagonal signs whose product across legs is one at each label. Each leg sees the full signed permutation group and its coordinate representation is irreducible. The upper bound is immediate from dimension. For direct sums expand $(Q\oplus R)^{\boxtimes b}$ by word type. The preceding polynomial bounds on $u$ and the binomial theorem give $F(Q\oplus R)\le F(Q)+F(R)$ on taking roots. For the reverse inequality, retaining the words with $j$ copies of $Q$ gives the product of the two powers and $\Delta_{\binom bj}$, whose $F$-value is the corresponding binomial term. The largest term is at least the sum divided by $b+1$. Thus $F$ is a tensor spectral point. Grouping original sites preserves all these properties, since grouping a direct sum adds only unused coordinates.

Over $\mathbb C$ the identification with the marginal quantum functional follows immediately from its known spectral properties, [Christandl, Vrana and Zuiddam, Corollary 3.31](https://arxiv.org/pdf/1709.07851#page=27). That functional takes value $w(a)$ on balanced tensors by the uniform marginals above. It therefore dominates the balanced-image supremum. Conversely it is at most $w(c)$ on each piece of dimensions $c$ and is subadditive for sums by folding direct sums. Applying this to powers proves the reverse inequality. For two groups this just gives matrix rank.

## 2. A fixed-size tensor block

Choose a balanced image $V$ of $T^{\boxtimes m}$ such that
$$
 \frac1m\log w(\dim V)>\log F(T)-\delta/8,
$$
where $\dim V$ denotes its tuple of leg dimensions. Use the same local maps on $\lfloor k/m\rfloor$ groups of $m$ copies and contract each remaining copy to a fixed nonzero coordinate. The new target $S'$ is balanced in dimensions $a_i$, with
$$
 w(a)\ge e^{-\delta k/4}F(T)^k
$$
for large $k$. Apply exactly these maps to all competing answers. We can discard any zero product.

For each nonzero $Q\in\mathcal B$ fix the decomposition of $Q^{\boxtimes b}$ from Section 1 at a common block length $b$ so large that $P_Q(b)\le e^{\delta b/8}$ for every $Q$. In a product $W_j$, permute copies to group equal factors, then split each group into blocks of length $b$ and a remainder of fewer than $b$ copies. Expand using the fixed decompositions, retaining full spaces for the remainders. The sum of weighted dimension products of the resulting pieces is at most
$$
 C_0 e^{\delta k/8} F(W_j)
$$
for a fixed $C_0$, because the total number of leftover copies is bounded and $F$ is multiplicative. A basis of the product subspace of each piece can be chosen from tensor products of the fixed bases, with permutations of coordinates.

Assign each such piece with dimension tuple $c$ to one leg minimizing $c_i/a_i$. In that leg transport its basis vectors through the zero-one answer map and then through the local maps used on the target. This yields a list of $l_i$ vectors for each leg of $S'$. By the hypothesis and the weighted geometric mean inequality,
$$
 \sum_i l_i/a_i
 \ \le\ C_0 e^{\delta k/8}\sum_j F(W_j)/w(a)
 \ \le\ e^{-\delta k/2}
 \tag{2}
$$
for large $k$. A product of covectors annihilating the respective lists kills every transformed competing answer.

## 3. Short covectors

All entries in the transported lists are sums of at most $\exp(O(k))$ products, each involving $O(k)$ elements of a **fixed finite** subset of $\overline K$. Indeed the input bases and output maps are tensor powers of finitely many fixed choices with permutations and bounded remainders. The intermediate zero-one matrices can be arbitrary but all dimensions are at most exponential in $k$. Pairing a binary covector with one transported vector preserves this description.

There are only polynomially many formal commutative monomials of degree $O(k)$ in a fixed finite alphabet. Each integer multiplicity has size at most $\exp(O(k))$. Thus each pairing has at most $\exp(\operatorname{poly}(k))$ possible values, uniformly in the chosen lists. On leg $i$ the $2^{a_i}$ binary covectors fall into at most
$$
 \exp(l_i\operatorname{poly}(k))=\exp(o(a_i))
$$
classes by their joint pairings. Inside a largest class subtract one fixed member from all others. This gives covectors with entries in $\{0,1,-1\}$ annihilating the list, spanning a space of dimension at least $a_i-o(a_i)$. Indeed a coordinate projection to as many coordinates as the affine dimension can be chosen injective on the class, so its size is at most two to that dimension. This argument also applies to bounded $a_i$, when eventually $l_i=0$.

If all products of these short covectors killed $S'$, then $S'$ would belong to the sum of the spaces supported at a single leg on the annihilator of the corresponding span. This follows by taking the quotient maps by those annihilators and using the kernel of their tensor product. The sum of relative dimensions of the annihilators tends to zero, contradicting (1). We therefore have a product of short covectors which separates $S'$ from all its competitors.

## 4. Descending the test

Pull this test back through the fixed target maps to the original output list. Each entry is again a sum of exponentially many signed products of linearly many fixed scalars. All these scalars lie in a fixed finite extension of $K$. Choose a $K$-basis of that extension and represent each scalar by its multiplication matrix. Use one common nonzero denominator $d_0\in O$ for these finitely many matrices, the identity and the coordinate vector of one. Pad all products by ones to the same length $O(k)$.

Computing coordinates of each expression by these matrix products and multiplying by one common power $d_0^{O(k)}$ gives vectors over $O$. Every resulting coordinate has height at most $\exp(O(k))$, by the triangle inequality, the fixed matrix size and submultiplicativity. There are only exponentially many entries. As $S$ and all $R_j$ are over $O$, the coordinate tests all vanish on every $R_j$ and at least one is nonzero on $S$. Taking that coordinate proves the separation theorem. $\square$

## 5. Consequence for weighted box functionals

We give the precise application to the anonymous project *gln*, using [images](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/AsymptoticSpectrum/Tensor/Image.lean), [the hull condition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Hull.lean), [asymptotic restriction](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/AsymptoticRestriction.lean) and [functionals](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Functional.lean). Replace finite weighted samples by their arrays of aggregate weights on tuples of local partition labels. A box is an intersection of inverse images of local subsets, so readings agree, also after merging sites.

Attach real charges to the tensors. In the specialization to the trivial absolute value, $(T,x)$ is approximated by a charged collection if some fixed finite subcollection has the following property. For every $\varepsilon>0$, all large $N$, every $k\le N$, and every experiment answer $S$ of $T^{\boxtimes k}$, there are at most $e^{\varepsilon N}$ competing answers $R_j$ in the same experiment. Each comes from a product $W_j$ of $k$ members of the subcollection, with total charge $y_j$. Every $O$-test of total height at most $e^N$ that is nonzero on $S$ must be nonzero on some $R_j$ with $y_j\le kx+\varepsilon N$. This follows from the strict threshold test by taking threshold parameter $-kx-\varepsilon N$, the largest parameter for which a nonzero pairing on the left could violate the conclusion.

**Corollary.** For each $r>0$, the function $F^r$ obeys all these comparisons. In other words, if $F(Q)^r\le e^y$ on the charged collection and $(T,x)$ is approximated by it, then $F(T)^r\le e^x$.

Otherwise choose $\delta>0$ with $x/r+2\delta<\log F(T)$. Choose a positive integer $C$ at least the height exponent in the theorem for that $\delta$ and the fixed finite subcollection. Set $N=Ck$ and take $\varepsilon$ with $\varepsilon C(1+1/r)<\delta$. At the coordinate experiment the answers meeting the charge threshold satisfy
$$
 \sum_{j : \,y_j\le kx+\varepsilon N} F(W_j)
 \le e^{\varepsilon N+(kx+\varepsilon N)/r}
 <e^{-\delta k} F(T)^k.
$$
The separation theorem contradicts the comparison.

Exact simulation persists under adjoining another tensor by adding its labels to the local questions, simulating the slices simultaneously and summing against its entries. Hence the corollary implies monotonicity under inclusion of attainable readings, by using a singleton collection at equal charge, with arbitrary negative charges if the simulating value is zero. Thus $F^r$ descends to mutual simulation classes. Its nonnegativity, multiplicativity and normalization follow from Section 1.

The proof extends the short-annihilator argument for matrix-space slopes to the full family of singleton marginal weights on any fixed grouping of the sites. The conclusion concerns the trivial absolute value, with unrestricted ring seminorms for height. It does not classify every spectral point or address arbitrary overlapping cuts. This is an informal proof.
