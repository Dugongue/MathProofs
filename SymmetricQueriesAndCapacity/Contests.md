# Short symmetric certificates for competing matrices and exact tensor catalysts

Lance Fortnow asks in *A Relativized World Where ZPP^NP Is Not Contained in S2P* (December 2026, Open Questions) whether certificates of order $\sqrt M\log M$ suffice for a symmetric protocol on two $M$ by $M$ matrices. We obtain that upper bound with $O(\sqrt M)$ nonadaptive probes. We also give a protocol with just one probe and longer certificates. We then realize the problem by comparing two catalyst prices of rational tensors whose local isomorphism tests always succeed.

We use nonuniform decision trees. Section 6 gives polynomial-size circuits for the verifiers. We do not establish a tight minimum certificate length.

## 1. Bounds

Exactly one of two Boolean matrices $X^0,X^1$ with $N$ rows and $P\ge2$ columns is full, meaning every row contains a one. The other has at least $\delta N$ empty rows, $0<\delta\le1$. A protocol gives a Boolean test $T_{y,z}$ for each pair of $q$-bit strings. When $X^1$ is full some $y$ must force output one against every $z$. When $X^0$ is full some $z$ must force output zero against every $y$. A probe reads one entry of one matrix.

**Theorem 1.** For fixed $\delta>0$ the following resource pairs suffice. All logarithms are to base two.

| Bits per certificate | Worst-case probes | Range |
|---|---|---|
| $O_\delta(\sqrt N\log P)$ | $O_\delta(\sqrt N)$ | All $P$ |
| $O_\delta((N\log P)^{2/3})$ | One | $\log P\le\sqrt N$ |

All probes on each pair of certificates are to a single matrix at predetermined positions. No restriction on the number of ones in a nonempty row is needed.

For $N=P=M$ and $\delta=1/2$ this realizes the certificate scale suggested in the question. The joint cost $\max(q,k)$ for depth $k$ is between $\Omega(\sqrt M)$ and $O(\sqrt M\log M)$ by Fortnow's Theorem A. Indeed if the joint cost were at most $\sqrt M/4$, then $(q+1)k\le M/8$ for large $M$, contradicting his inequality. At depth one his lower bound is $\Omega(\sqrt{M\log M})$. That last bound cannot simply be imported at depth $\sqrt M$.

## 2. Two finite tables

For any positive integer $G$ put $t=\lceil\sqrt G\rceil$, $L=2^{8t}$ and $a=\lceil 16t/\epsilon\rceil$, where $0<\epsilon\le1$. There are two tables with the following properties.

1. To each index $i\in[L]$ assign a list $A_i$ of $a$ members of $[G]$. For every set $S$ of at least $\epsilon G$ members, fewer than $t$ lists miss $S$.
2. Color each cell of an $L$ by $L$ table by 0 or 1. For any at most $t$ columns there is a row entirely colored 1 on them. For any at most $t$ rows there is a column entirely colored 0 on them.

For the first choose all slots independently uniformly. The probability of any failure is at most

$$
 2^G L^t(1-\epsilon)^{at}
 \le 2^{G+8t^2}\exp(-16t^2)<1 .
$$

For the second take independent fair bits. It is enough to consider sets of size exactly $t$, by enlargement. The failure probability is at most

$$
 2L^t(1-2^{-t})^L\le 2^{1+8t^2}\exp(-2^{7t})<1.
$$

The last inequality holds at $t=1$ and the negative exponent grows faster at every subsequent integer. One may fix the first pair of tables passing these finite tests. Each index requires only $8t$ bits.

## 3. Giving the default winner the burden of proof

Use $G=N$, $\epsilon=\delta$. The certificate for side $b$ names an index $i_b$ and supplies a column in its own matrix for each row in $A_{i_b}$. Interpret unused binary codes as the first column. The color of cell $(i_1,i_0)$ gives a default winner $b$. Probe all the supplied entries for that winner. Keep the winner if all probes return one and reverse the winner otherwise.

Suppose side one is full. Fewer than $t$ indices miss the empty rows of side zero. Choose a row of the color table beating those indices and supply true witnesses on this row's list in the full matrix. Whenever side one is the default winner, it passes. Whenever side zero is the default winner, its list meets an empty row and no choice of witnesses can pass. The argument for side zero uses the column property. The certificate length is $8t+a\lceil\log P\rceil$. No information about the opponent's particular supplied columns enters the choice of the forcing certificate.

## 4. One probe by naming a common offset

Split the rows into $G$ groups of length $b=\lceil N/G\rceil$ with $1\le G\le N$, padding by public all-one rows. At least $\delta Gb/2$ positions in the deficient matrix are empty since $Gb\le2N$. Some common offset $h\in[b]$ therefore has empty rows in at least $\delta G/2$ groups.

Use the tables for $G$ and $\epsilon=\delta/2$. A certificate gives its index, witnesses for **all** $b$ offsets in every listed group of its own matrix, an offset in the opposite matrix, and a $G$-bit mask of groups claimed empty there at that offset. Choose the default winner as before. The other certificate selects the first listed group of the winner marked in its mask, and its own indicated offset within that group. If none is marked, use the first listed group and first offset. Test just the winner's witness there, reversing on failure. A public padded row needs no probe. Invalid offset codes are read as one.

For the honest forcing certificate use the common offset and its true mask. Pick an index beating all opposing lists missing the mask. When the other side wins by default, the selected position is necessarily empty. When the honest side wins by default every possible challenge is answered correctly. In particular a dishonest mask cannot make a full witness list fail.

The length is at most

$$
 8t+ab\lceil\log P\rceil+\lceil\log b\rceil+G .
$$

Take $G=\lceil(N\log P)^{2/3}\rceil$. The hypothesis ensures $G\le N$. Since $b\le 2N/G$, the claimed bound follows. Both protocols also work on real matrices with low entries in $[0,1/4]$ and high entries in $[3/4,1]$, using coordinate readings with adversarial error strictly below $1/4$ and threshold $1/2$.

## 5. A fixed source and a varying target

We give an arithmetic version of this competition. The construction adapts the Klein-four relations and centroid argument of *Graphs encoded by exact tensor catalysts over the rationals*. Repeated blocks for the same row must reuse the same pair of field labels. In this way the **number of occupied rows**, however many ones each contains, gives exactly the logarithm of the cost.

For a rational algebra $B$, let $M_B$ be its multiplication tensor in $B^*\otimes B^*\otimes B$. A restriction uses three rational linear maps, one per mode. A catalyst is any nonzero three-tensor $C$ returned unchanged, so that the restriction at power $l$ has the form

$$
 M_B^{\otimes l}\otimes C\longrightarrow M_D^{\otimes l}\otimes C ,
$$

grouping corresponding modes. The mode ranks of $C$ are its three flattening ranks.

**Theorem 2.** For fixed $N,P$ there is one source algebra $B$ and a family $D(X)$, all finite étale of dimension $6NP$ over the rationals. Write $r$ for the number of nonempty rows of $X$.

* The multiplication tensors have integral presentations, are isomorphic over the reals and every $p$-adic field, and are isomorphic over every finite commutative ring by compatible base changes.
* For every $l\ge1$ in either direction each mode rank of every catalyst is divisible by $2^r$. A single catalyst of mode ranks $(2^r,2^r,2^r)$ works for every power in both directions. The minimum degree of a number field giving an algebra isomorphism is also $2^r$.
* One coefficient query of the target multiplication tensor can be simulated with at most one bit probe of $X$, and conversely. Thus the symmetric certificate and probe tradeoff for identifying the larger price between two targets, promised one price $2^N$ and the other at most $2^{N-\lceil\delta N\rceil}$, is exactly that of the competing matrices.

The access model reads individual coefficients of the given presentations at power one. Computation between reads is free. Even when the price refers to all powers jointly, no coefficients of expanded powers are supplied.

### Local equivalence

Choose distinct primes $p_i,q_i$, two per row, all $1\bmod8$, with $q_i\equiv1\bmod p_i$. Dirichlet's theorem supplies them successively. Quadratic reciprocity makes each prime in a pair a square modulo the other. Put $K_d=\mathbb Q(\sqrt d)$ and use the two algebras

$$
 B_i=K_{p_i}K_{q_i}\times\mathbb Q\times\mathbb Q,\qquad
 D_i=K_{p_i}\times K_{q_i}\times K_{p_iq_i}.
$$

The source is a direct product with a copy of $B_i$ for each position $(i,j)$. At that position the target uses $D_i$ for a one and $B_i$ for a zero. Use integral bases of maximal orders in each block with fixed known ordering. Products in different blocks vanish. Within each row the two tables are distinct since the algebras have different field factor degrees. Thus one known differing coefficient reads back the bit.

The common splitting field $L$ obtained by adjoining all $2N$ square roots has Galois group $\mathbb F_2^{2N}$ by independence of the prime square classes. On the two coordinates of row $i$ the six embeddings of $B_i$ form the regular four-element set and two fixed points. Those of $D_i$ form the three two-element coset spaces for the three order-two subgroups. Restricted to any proper subgroup the two actions agree up to isomorphism. Indeed for an order-two subgroup each has two fixed points and two free pairs. For the full group the respective fixed counts are two and zero.

At each place the local action on each row has order at most two. At infinity and at 2 the labels are squares. At either label prime the other is a square by lifting. At all other odd primes there are only two unit square classes. The finite étale correspondence now gives local algebra isomorphisms. They carry integral closures to integral closures, hence identify the completed maximal orders at each prime. Fix these isomorphisms, reduce modulo prime powers, and combine by the Chinese remainder theorem. This gives compatible reductions at all moduli and by base change over finite rings.

### Global price

Let $\Omega,\Psi$ be the embedding sets of the source and target. For any subgroup $H$ of the splitting group,

$$
 |\Omega^H|-|\Psi^H|=2P_H,
$$

where $P_H$ counts **one entries** in rows on which the projection of $H$ is full. Thus equality of fixed counts means exactly that the projection is proper on every occupied row. The $r$ occupied pairs are disjoint, so this forces codimension at least $r$. Conversely adjoining $\sqrt{p_i}$ for the occupied rows gives degree $2^r$ and makes the algebras isomorphic by the action calculation. Any isomorphism over a number field $E$ implies equality of fixed counts for the image $H$ of its absolute Galois group. Then $L^H=L\cap E$, so $2^r$ divides the degree of $E$. The same argument applies to powers by taking the $l$th powers of the two fixed counts. Multiplication in the extension of degree $2^r$ supplies the announced catalyst by tensoring the algebras with that extension.

To see why no arbitrary catalyst beats this price, trim it to its three mode supports, the images obtained by contraction against the other two duals. Each algebra tensor has full support by the unit, and flattening ranks multiply. The restrictions must be isomorphisms on the equal supports because each mode map must be surjective.

Over an algebraic closure take the centroid of a full-support tensor $T$, consisting of triples of endomorphisms acting identically on the tensor in their respective modes. This is a commutative algebra. For two triples $A,B$ and three distinct modes $i,j,k$ one has

$$
 A_i B_i T=A_i B_j T=B_j A_i T=B_j A_k T
 =A_k B_j T=A_k B_i T=B_i A_k T=B_i A_i T .
$$

Here operators on distinct modes commute. Faithfulness on each support proves commutativity there, and the same calculation gives $A_i B_i T=B_j A_j T=A_j B_j T$, proving closure. Its primitive idempotents form a nonempty finite set $Z(T)$ by decomposition of finite commutative algebras into local factors. They split each support, and each nonzero idempotent acts nontrivially in every mode. The centroid of a direct sum on separate supports is the product of the centroids, since every member commutes with the summand projectors. These descriptions are preserved by tensor isomorphisms.

After splitting, the algebra tensor is diagonal on its embeddings. Consequently the rational isomorphism with catalyst gives an equivariant bijection

$$
 \Omega^l\times Z(C)\simeq\Psi^l\times Z(C).
$$

For the stabilizer of any element of $Z(C)$ in the absolute Galois group, count fixed points and cancel the positive number of fixed idempotents. The stabilizer's image $H$ on $L$ satisfies the projection condition above. Its fixed field in the algebraic closure is a number field containing $L^H$, so the orbit size is divisible by $2^r$. Within each orbit the idempotent images have equal dimension in each mode by conjugacy. Summing over the orbits proves all three divisibilities.

Finally the coefficient simulations transfer each individual tree without changing its depth or certificates. In particular Theorem 1 applies to this comparison even though all local prices over the completions are one. This is a query statement for the specified family, with no claim about the bit complexity of general tensor conversion.
## 6. Polynomial-size verifiers

Although the two tables have exponentially many addresses, the verifiers in Theorem 1 can be chosen to have polynomial-size Boolean circuits for fixed $\delta$. Here is a nonuniform construction needing only elementary independence estimates.

Over a binary field of size $2^d$ with $d$ at least the address length, evaluate a random polynomial of degree below $h$ at distinct field elements representing the addresses. Its entries on any at most $h$ addresses are independent uniform field elements by interpolation. Fixing the coefficients and a multiplication table on a vector-space basis then gives a circuit of size polynomial in $h,d$ for each lookup.

For the lists take $h=at$ and use one address per slot, enlarging $d$ to have $2^d\ge2G$. Read each field value in binary and reduce modulo $G$. Each group has probability at least $1/(2G)$, so the failure bound is now at most $2^{G+8t^2}\exp(-8t^2)<1$. Independence across the slots of any $t$ lists suffices.

For the color table take $d=16t$ and keep one bit per value. Use $h=2rt$ with $r=8t$. Fix $t$ columns. The indicators for rows all one there are $2r$-wise independent Bernoulli variables of mean $2^{-t}$. Let their sum be $Z$ and $\mu=2^{7t}$ its expectation. In the expansion of the centered moment of order $2r$, a row occurring just once makes its term zero. For each of $j\le r$ distinct rows the absolute centered moment of multiplicity at least two is at most $2^{-t}$ by the variance bound. Choosing row indices and placing them among the factors gives

$$
 \mathbb E(Z-\mu)^{2r}
 \le\sum_{j=1}^r L^j j^{2r} 2^{-tj}
 \le r^{2r+1}\mu^r.
$$

Thus the probability that any of the required common rows or columns is missing is at most $2L^t r^{2r+1}/\mu^r$, which goes to zero because its base-two logarithm is $8t^2-56t^2+O(t\log t)$. Enlarge shorter lists of columns or rows as before. For bounded $t$ use fixed finite tables. Evaluating the lists, testing the mask and selecting witnesses now use only polynomially many gates in $N$ and $\lceil\log P\rceil$, apart from the stated input probes. This argument establishes existence of short advice. It does not require an efficient deterministic search for good coefficients.

## 7. Recovering set systems from shared prices

The construction also gives an inverse result for the field observation problem of *A fixed integer tensor can realize every decreasing information profile*. Use a finite indexed family of targets with the same source and label fields. Write $R_j$ for the set of occupied rows of target $j$. If coefficients from the field generated by $\sqrt{p_i}$ for $i\in S$ have already been purchased, let

$$
 u=\left|\left(\bigcup_{j\in J}R_j\right)\setminus S\right|.
$$

**Theorem 3.** For a nonempty subfamily $J$, one catalyst required to work separately for all its members, in all powers and both directions, has simultaneous minimum mode ranks $2^u$. Exactly $3^u$ isomorphism classes on concise supports attain that triple. The same conclusions hold for a single grouped product of their sources versus their targets, with arbitrary positive multiplicities. Over the original rational field the table of these shared minima determines every row membership pattern with multiplicity, up to permuting rows.

**Proof.** Over the purchased field the Galois group on $L$ is still the product of the full pairs outside $S$ and the one-dimensional subgroups fixing the purchased roots inside $S$. Apply the stabilizer argument separately to each target. In the grouped case fixed counts multiply. Every source fixed count is positive because every block has rational factors, and each target count is at most the corresponding source count. Hence equality of products is equivalent to equality for every target. We obtain precisely the $u$ remaining projection conditions. This gives divisibility by $2^u$ and the same field construction attains it.

At the minimum there can be only one orbit of primitive idempotents. Its size is $2^u$ and each image in each mode has dimension one. The stabilizer field is exactly $L^H$ by equality of degrees. The subgroup $H$ must be the product of one line on each constrained pair and the full available group on every other pair. Indeed the product of its projections contains it and already has index at least $2^u$. Each constrained pair has three choices of line.

For clarity, the tensor itself is determined up to isomorphism by this field. Over the closure the idempotents split the tensor into nonzero terms on the matching lines, since applying different projectors in different modes gives zero by moving them into one mode. To choose a basis vector on a given line over its stabilizer field, apply the projector to a ground-field basis vector with nonzero image. Do this on the first two modes and absorb the scalar in the third line so that the product is precisely that term. These choices are fixed by the stabilizer, so transport them to the whole orbit. They identify the tensor equivariantly with the diagonal expression for multiplication in $L^H$, using the evaluation bases and primitive output idempotents. The resulting linear isomorphisms are Galois invariant and therefore defined over the purchased field. Different subgroups give inequivalent orbits because the group is abelian. All choices work by the projection criterion. This proves the count.

For the inverse statement set $S=\varnothing$. Let $f(J)$ be the logarithm of the simultaneous minimum, with $f(\varnothing)=0$. If $I$ is the entire target index set, the rows whose membership pattern is contained in $D\subseteq I$ number exactly $N-f(I\setminus D)$. Subtracting counts of proper subsets in increasing order of size recovers every exact multiplicity.

For example, even if one knows every proper subfamily price and every corresponding count of minimizers, the final price can differ by an arbitrarily large factor. On $h\ge2$ targets take as row patterns all even subsets of $[h]$ in one instance and all odd subsets in another, each repeated $s$ times. Both have $N=s2^{h-1}$ rows. For any proper $J$ the restricted patterns are uniform, by toggling a bit outside $J$. For the full set the first family has $s$ empty patterns and the second has none. The joint prices therefore differ by a factor $2^s$, and the counts by $3^s$. These examples require only a single column of data per target, with an optional second zero column. The local isomorphisms of Section 5 hold throughout.
