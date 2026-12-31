# Short advice from the sequence of binary stabilizer tests

Write $\log=\log_2$. Advice consists of one bit string per input length. A bound on ambiguity counts complete accepting paths after fixing that string. The same string works for both answers. We make no guarantee on other advice strings. All lists and graphs are explicit, with fixed polynomial size bounds in the number of vertices.

## Results

Let $n$ be the number of vertices, and set
$$
S=n\log^2(n+2)+\sum_i a_i^2 .
$$
Here $a_i$ are the sizes of the vertex color classes, including any invariant refinement computable in deterministic polynomial time. A comparison uses common color names, and unequal class sizes settle it directly. Use an upper bound on $S$ for the indicated input family at this length.

**Theorem 1.** Graph isomorphism and its complement have polynomial-time verifiers with $O(S\log(n+2))$ advice bits and $O(S)$ accepting paths on the correct side, none on the other. In fact a single verifier returns the full automorphism group in canonical generator-table form and a transporter on positive comparisons. The result holds for any polynomial-size ordered list of binary relations on the same vertices, under one common permutation. There is no factor for the length of the list.

For uncolored GI one can take the stable vertex classes of ordinary color refinement. In particular, in dense adjacency encoding of length $N=\Theta(n^2)$, **both** the advice and the ambiguity are $o(N)$ if
$$
\sum_i a_i^2=o(n^2/\log n).
$$
Maximum class size $o(n/\log n)$ suffices. Even a class of size $o(n/\sqrt{\log n})$ is allowed if the other classes contribute little enough. The ambiguity alone is sublinear whenever the maximum class size is $o(n)$.

**Theorem 2.** Suppose the binary relations specifying the action have at most $r$ entries per row, or at most $r$ per column, with the choice allowed to vary by relation. Complementing individual relations is allowed. More generally one may impose this condition on the restriction of each test to its active ordered-pair orbit. Put
$$
W=\left\lceil r\log(e n/r)\right\rceil,\qquad 1\le r\le n .
$$
Then the bounds of Theorem 1 also hold with
$$
S'=n\log^2(n+2)+nW\frac{\log(n+2)}{\log(W+2)}
$$
in place of $S$. In particular both resources are sublinear in the dense input length for graphs admitting an invariant partition of the edges into polynomially many ordered relations of maximum row size $o(n/(\log n\log\log n))$. This allows a single vertex color. The partition must be polynomial-time computable, with corresponding labels on isomorphic pairs. One may also use a list of sparse relations determining the same isomorphisms without partitioning the edges.

The main point is that the verifier needs to work simultaneously on the much smaller set of **actual sequences of stabilizer questions**. It need not hash the full input. For example, arbitrarily many dense couplings between vertex classes can remain in the input. Section 5 gives a graph family with $2^{\Theta(n^2)}$ distinct isomorphism classes where the savings apply.

## 1. Counting partitions from the index

Let a finite group $G$ act on a set $D$ of size $d$. For $H\le G$ write $\Pi(H)$ for its orbit partition on $D$. If $T\ge1$, then
$$
\#\{\Pi(H)\mid [G:H]\le T\}\le 2T^L,
\qquad L=\lceil\log(2d+2)\rceil . \tag{1}
$$
This counts partitions even when many groups have the same partition.

To prove (1), choose $L$ independent uniform elements of $H$. With probability at least $1/2$ they generate a subgroup with exactly the $H$-orbits. Indeed work in the real permutation representation on $D$. Write $V$ for the common fixed space so far, $V_*$ for the $H$-fixed space, and $U=V\cap V_*^\perp$. For a unit vector $u\in U$ the expectation of $hu$ over the next sample is zero by orthogonal projection. Thus $\mathbb E\|(h-I)u\|^2=2$. Summing over an orthonormal basis of $U$ and using $\|h-I\|_{\rm op}\le2$ gives
$$
\mathbb E\,\operatorname{rank}((h-I)|_U)\ge \dim U/2.
$$
The new excess dimension is the nullity of this restriction. It therefore has expectation at most half its old value, conditionally on the past. After $L$ steps its expectation is at most $d2^{-L}<1/2$. Equality of fixed spaces is equality of orbit partitions since fixed vectors are exactly the functions constant on orbits.

Sample instead from $G$. The probability of getting the partition of any given $H$ is at least $[G:H]^{-L}/2$, by conditioning on every sample belonging to $H$. Different partitions are disjoint outcomes. This proves (1). In particular on $n$ vertices only $2^{O(n\log^2(n+2))}$ different ordered-pair orbit partitions of permutation groups are possible. The index-sensitive version is important when there are many successive requests.

## 2. Asking only about changing relations

Start with a permutation group $G_0$ on $n$ vertices preserving each of the given vertex classes. The usual starting group for automorphisms is the product of the symmetric groups on the classes. For now assume $G_0$ fixed. The algorithm maintains a group $G\le G_0$. Scan the list of relations and the $G$-orbits on ordered pairs for the first nonconstant restriction. If none exists, return $G$. Otherwise choose such an orbit $D$ and its nonconstant binary pattern $F\subset D$. Ask just for
$$
H=G_F,
$$
the setwise stabilizer of $F$ in $G$, and replace $G$ by $H$. Restart the scan.

Every desired automorphism in $G$ preserves $D$ and its indicated pattern, so the algorithm loses none. Each step has index $t=[G:H]\ge2$ and therefore there are at most $\log(n!)$ steps. The orbit computations, scans and group operations have polynomial cost with generators. Use fixed deterministic orderings throughout. We use the standard polynomial-time permutation group algorithms of [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0) for orders, membership and stabilizer chains. Section 4 explains how the extra requests for whole set stabilizers are verified.

A request includes only $G,D,F$. Its list position and the outcomes of scans of other entries need no certificates. Once $D,F$ are fixed the true successor group and its canonical table are determined. Thus we can count sequences of true requests without encoding the full list.

Let $A,B$ be the projections of $D$ onto the two vertex positions, both transitive $G$-sets. They may be equal. Orient the description to have $a=|A|\ge b=|B|$, taking the transpose if necessary. Write $p$ for the number of $H$-orbits on $A$. Conditional on $G,D$ and $j=\lceil\log t\rceil$, we first specify the $H$-orbit partition on **all** ordered pairs. By (1) this costs $O(1+j\log(n+2))$ bits. No enumeration algorithm for such partitions is needed. An index in the finite family suffices to prove a cardinality bound, using at most $\lceil 1+jL\rceil$ bits with $L$ from (1). This partition also determines the vertex orbits of $H$ via the diagonal.

The pattern $F$ is constant on the $H$-orbits of $D$, of which there are at most $t$ by transitivity of $G$ on $D$. Also, the rows of $F$ on one representative of each $H$-orbit in $A$ determine $F$. Indeed every pair in $D$ can be moved to one of those rows by an element of $H$, and the partition records precisely the equalities needed. Hence one can specify the pattern given the partition with at most
$$
\min(2^j,pb)\ \le\ b(p-1)+\min(2^j,b) \tag{2}
$$
bits. For example use the shorter of the actual number of orbit bits and the representative-row length. The decoder knows these lengths. This is valid for directed relations as well.

For Theorem 2 instead orient the relation to make its rows sparse or co-sparse, without the condition $a\ge b$. The sparse positions can be specified among at most $\sum_{i=0}^r\binom ni\le(en/r)^r$ possibilities per row, by bounding the binomial generating function at $r/n$. Use a bit for the complement choice and one for orientation. Thus one can replace $b$ in (2) by $W$. For a complement within an orbit, the unspecified positions outside $D$ are ignored.

## 3. Summing the descriptions

At each step the orbit $D$ can be identified by one ordered pair. Include the integer $j$, optional orientation bits and a continuation bit. These costs and (1) together sum to
$$
O(n\log^2(n+2)),
$$
since $\sum j\le 2\sum\log t\le 2\log(n!)$. Variable starting color assignments cost $O(n\log(n+2))$ after normalizing the names. These descriptions can be parsed using the preceding requests and their true answers, with unrestricted decoding time for the counting argument.

For Theorem 1 charge the first term of (2) to the decrease in the sum of squares of vertex orbit sizes. If $A$ splits into $p$ parts of sizes $u_i>0$, then
$$
a^2-\sum_i u_i^2=\sum_i u_i(a-u_i)\ge a(p-1)\ge b(p-1).
$$
The total charge is at most $\sum_i a_i^2$ since initial orbits refine the given classes.

For the second term set $f(b)=b/\log(b+1)$ for $b\ge1$ and $f(0)=0$. This function is increasing, and
$$
\min(2^j,b)\le 2 j f(b).
$$
Indeed if $b\le2^j$ use $\log(b+1)\le2j$, and otherwise use monotonicity. For a threshold $h$ let $V_h$ be the union of initial color classes of size at least $h$. When $b\ge h$, **both** projections of $D$ belong to $V_h$. The kernel of the current action on $V_h$ then lies in $H$. Consequently the order of the projected group on $V_h$ falls by exactly $t$ in that step, and never increases in other steps. Thus
$$
\sum_{\text{steps with }b\ge h} j
\ \le\ 2 \sum_{i:a_i\ge h}\log(a_i!).
$$
Multiply by $f(h)-f(h-1)$ and sum over $h$. This gives
$$
\sum_{\text{steps}} j f(b)
\le 2\sum_i f(a_i)\log(a_i!)
\le 2\sum_i a_i^2 .
$$
The total description length is $O(S)$.

For Theorem 2 the sum of $p-1$ is at most $n$ by the increase in the number of vertex orbits. The other term is bounded by $2f(W)\sum j$, proving the bound $O(S')$. To check the sublinear conclusion, for $r\le\sqrt n$ one already has $W=O(\sqrt n\log n)$. For larger $r$, $\log(W+2)=\Theta(\log n)$. The increasing function $r\log(e n/r)$ is $o(n/\log n)$ at $r=o(n/(\log n\log\log n))$, for example by substituting $r=n/(u\log n\log\log n)$ with $u\to\infty$.

**Comparisons.** Use two disjoint copies of the vertex set, with initial group preserving the common vertex colors and preserving the two sides as an unordered partition. Take the union of the corresponding relations, each supported on pairs in a common side. The resulting stabilizer contains a side interchange precisely on isomorphic inputs. Its generators then include an interchange, which supplies a transporter. Its subgroup fixing one side setwise restricts to the full automorphism groups on the two sides. The counts just proved apply with $2n$ vertices and color sizes $2a_i$, since this initial group still preserves the common colors. The row bound is unchanged for sparse relations. One can complement on each side before taking the union. The initial two-sided structure is fixed by the format. For an invariant preprocessing, isomorphic inputs must receive corresponding data, and preserving the augmented data must imply the original isomorphism condition.

We have proved that the number of true question sequences is at most $2^{O(S)}$ or $2^{O(S')}$, even when many inputs give each sequence. We next verify that only these sequences need to be counted in the advice argument.


## 4. Advice for a small set of true question sequences

Here is a self-contained version of the needed estimate. The probabilistic ingredients are gradual increases in independence, as in [Celis, Reingold, Segev and Wieder](https://doi.org/10.1137/120871626), and small-bias constructions, as in [Alon, Goldreich, Håstad and Peralta](https://doi.org/10.1002/rsa.3240030308).

**Lemma.** Suppose the number of distinct true sequences of stabilizer requests is at most $2^s$, each request concerning an efficiently computable action of a permutation group $G$ with $\log|G|\le s$. Sizes, time bounds and number of requests are polynomial in $s$, which is itself polynomial in input size. A deterministic computation outside the requests may also use the original input. Then $O(s\log(s+2))$ bits of advice suffice for a verifier with between one and $O(s)$ accepting words on each input. Each accepting word gives the true sequence, including the canonical tables, and the correct final output. For this statement all witness sets and tests for one request must be determined by that request, as they are below.

### A filter

On polynomial-length keys one can generate $r$ bits per key whose joint distribution on any $k$ distinct keys is within total variation $2^{-H}$ of independent uniform bits, using $O(\log(s+2)+kr+H)$ seed bits for polynomial parameters. To see this, pad keys injectively. Regard their bits as polynomial coefficients over a binary field and evaluate at one shared uniform element. A field of bit dimension $m=O(H+\log(s+2))$ makes the collision probability on the $k$ specified keys at most $2^{-H-1}$ by the root bound. Index each bit of each fingerprint by a distinct address $0\le i<r2^m$, using the fingerprint as an integer.

In a second binary field of dimension $w$ take two fresh independent uniform elements $u,v$ and use the binary inner product of $v$ with the coordinate word of $u^i$ at address $i$. Every nonempty parity of distinct addressed bits has bias at most $r2^m/2^w$, since the sum of the corresponding monomials is a nonzero polynomial, and unless it vanishes the parity is uniform over $v$. Choosing $w\ge m+\lceil\log(r+1)\rceil+kr+H+2$ suffices. Indeed expanding the indicator of any specified assignment of at most $kr$ bits into parities bounds its probability error by the bias. Summing over assignments and including collisions gives the required variation bound. The dimensions may be rounded up to powers of two. Starting with $c=1$ in $\mathbb F_2$, if $c$ has absolute trace one adjoin a root $z$ of $z^2+z=c$, which has no root in the old field by trace. The new element $cz$ has absolute trace one by relative trace. This gives a polynomial-time tower by recursive quadratic arithmetic. Exponentiation uses binary powering.

Fix $\delta=s^{-A}$ for a sufficiently large constant integer $A$. Use a common power of two $P$ in $[s^C,2s^C]$ with $C$ large compared to $A$. At nominal size $D\ge P$ with $\log D=O(s\log(s+2))$, there is a polynomial-time test of individual keys with the following guarantees.

* Each fixed key passes with probability at most $2P/D$.
* For any fixed set of size $F$ with $D/2\le F\le 2D$, its surviving count is within relative error $\delta$ of $FP/D$ except with probability at most $2^{-10s}$.
* Seed cost is $O(s\log(s+2))$, or $O(s)$ when $D$ is polynomial in $s$. One string may serve all nominal sizes in a given range, with the guarantees for each fixed set and size.

For a proof let $D_0=D$ and $h_i=\lceil\log(D_i/P)\rceil$. When $h_i\ge2$ test that $\lfloor h_i/2\rfloor$ fresh bits vanish and divide $D_i$ by the corresponding power of two to get $D_{i+1}$. At $h_i\le1$ use a final dyadic probability rounded down from $P/D_i$ with relative error at most $\rho=s^{-A-3}$ and set $D_{i+1}=P$. Use fresh independent seeds at successive stages. Each test uses $r=O(a)$ bits per key where $a=\log P+h_{i+1}$.

Conditional on the earlier stages assume the current size $F_i$ is between $D_i/4$ and $4D_i$. Then $\log F_i\le2a+3$ and the independent-model mean $\mu$ after the next test is at least $2^{a-4}$. Use even $k=2\lceil 60s/a\rceil$ and $H=\lceil1000(s+a)\rceil$. Under independence the $k$-th centered moment divided by $(\rho\mu)^k$ is at most
$$
2\left(\frac{2ek}{\rho^2\mu}\right)^{k/2}.
$$
Indeed for a Bernoulli sum of mean $\mu$, the two exponential moments of the centered sum at $\pm t$ are at most $\exp(\mu t^2)$ for $0\le t\le1$, by the product formula and $e^{\pm t}-1\mp t\le t^2$. Use $|x|^k\le k!t^{-k}(e^{tx}+e^{-tx})$ and $t=\sqrt{k/(2\mu)}$. For our parameters the ratio in parentheses is at most $2^{-a/2}$ by choosing $C$ large. Under almost independence, expansion into ordered products of centered indicators changes the normalized moment by at most
$$
2 F_i^k 2^{-H}/(\rho\mu)^k\le 2^{-20s},
$$
since each product depends on at most $k$ keys. Thus Markov's inequality gives failure below $2^{-14s}$ at one step for sufficiently large $s$.

There are $O(\log(s+2))$ steps. The relative errors and rounding loss together are at most $\delta$ on success, justifying the conditional bounds by induction. Each fixed key passes at each step with probability at most the dyadic probability plus $2^{-H}$. These additive errors increase the product by a factor below two, since each dyadic probability is at least $2^{-a-2}$ and the stages are independent. This gives both probability assertions. Each seed costs $O(s+a)$ bits. Since $h_{i+1}=\lceil h_i/2\rceil$ before the last step, the costs sum to $O(s\log(s+2))$, even when reserving a common upper bound at each stage for all $D$ in range. For polynomial $D$, use a single dyadic test rounded down from $P/D$. Its $r=O(\log s)$ bits, $a=\log P$, and $H$ a sufficiently large constant times $s$ give the same proof, using $\log F=O(\log s)$. This costs $O(s)$.

### Certifying the correct subgroup

For a request $(G,z)$, write $h=|G_z|$ and $K=|G|/h$. Guess a canonical table for a subgroup $H\le G_z$. For a fixed vertex ordering, such a table lists at each point the lexicographically first transporter to each possible image under the subgroup fixing earlier points. The entries generate by successively matching point images. One checks the table by generating its subgroup, verifying membership and stabilization, and reconstructing the table. A coset minimum is found by greedily minimizing successive images and restricting the remaining choices to a coset of the corresponding point stabilizer. These are polynomial-time operations by the permutation group algorithms above.

For a guessed table put $K'=|G|/|H|$. The full group table is unique with $K'=K$. Every other valid table has $K'\ge2K$. Round $K'$ upward to $Q\in[K',(1+\delta)K']$ using $O_A(\log s)$ significant bits. There are polynomially many possible $Q$ because the logarithm of $K'$ is at most $s$.

Apply the filter at nominal size $PQ$ to the distinct indexed images in $[P]\times Gz$. Call the surviving set $U_Q$. At the correct proposal, except with probability $2^{-10s}$,
$$
|U_Q|=P(1\pm 2\delta).
$$
For a proper proposal the actual set has size at most $PQ/2$. Enlarge it to that size for the analysis with disjoint dummy keys, using that $P$ is even. Thus $|U_Q|\le 0.6P$ with the same failure bound. The verifier never accepts dummy keys.

With an independent seed apply the filter at size $P^m$ to $U_Q^m$ for $m=64s$ with $s$ integral. At the true proposal the size before this test is $P^m(1\pm O(s\delta))$, so we obtain $P(1\pm O(s\delta))$ survivors with high probability. At every other rounded proposal, conditional on first-stage success, the expected number of surviving tuples is at most $2P(0.6)^m$ by the marginal bound. Markov's inequality and a union bound over the polynomially many rounded proposals show that, except with probability at most $2^{-5s}$ per request, no proper proposal has a surviving tuple.

Only the indexed images, and never the guessed tables, enter these filters. After guessing a tuple, verify each image by a group element carrying $z$ to that image and required to be least in the coset $gH$. At the true table there is exactly one such certificate. Wrong tables have already been excluded at the level of images. Thus on success the count is a count of complete accepting words, using unique padding and encodings.

### Combining all requests

Use one common pair of seeds for every request. There are at most $2^s\operatorname{poly}(s)$ genuine requests over all the true sequences. Except with probability $o(1)$ all have the preceding guarantees. Any computation with a wrong guessed answer must have a first such answer. At that point the request is genuine and the answer is excluded. We need no union bound over continuations on false replies.

Pad the successful witness sets along each genuine sequence to a binary tree with a common polynomial power-of-two number $l$ of leaves by adding copies of $[P]$. At each internal node filter the ordered pairs of child words at nominal size $P^2$. Use one new $O(s)$-bit seed for each height, shared by all nodes at that height on all sequences. Conditional on earlier heights, all the tested sets are fixed. On success each parent's size divided by $P$ is the product of its children's ratios times $1\pm\delta$. Summing logarithmic errors over the subtree gives relative error $\exp(O(ls\delta))-1$ at most. Choose $A$ large enough that this is $o(s^{-2})$, justifying every factor-two condition inductively. Failure over the tree is at most $2^s l\,2^{-10s}$.

Finally use a dyadic test rounded down from $2^{16}s/P$ with rounding loss at most one in the mean. On any successful root the mean is at least $2^{15}s$ and at most $2^{17}s$ for large $s$. Use the same moment proof with $\rho=1/2$, $k=8s$ and $H$ a large constant times $s\log(s+2)$. The independent ratio $2ek/(\rho^2\mu)$ is below $1/100$, and the change in the normalized moment is at most $2^{-10s}$ by the choice of $H$. Except with probability less than $2^{-5s}$ the number of complete paths is between one and $O(s)$. A union bound over all sequences gives a simultaneous choice of advice. All tests have polynomial complexity on one proposed computation, and all seeds together cost $O(s\log(s+2))$ bits.

Crucially, tree keys use just the ordered request witnesses and their padding. They contain no unused data from the original input. Two inputs inducing the same genuine sequence therefore give identical witness sets throughout this calculation. Their deterministic processing outside the questions may differ. This proves the lemma.

Taking $s$ a sufficiently large common integer upper bound of order $S$ or $S'$ proves Theorems 1 and 2. Indeed $\log(n!)\le s$ and $\log(s+2)=O(\log(n+2))$. Bounds depending on the family may be encoded in the advice with $O(\log(n+2))$ additional bits. Bounded exceptional sizes are handled directly.


## 5. Dense examples and further consequences

### Many isomorphism classes

Take $k$ vertex classes of even size $m\ge 4k$ each. In class $i$, $1\le i\le k$, place any $2i$-regular graph, for example the circulant using the first $i$ positive and negative differences. Between every two classes place any bipartite graph regular of degree $m/2$ on both sides. No vertex colors are supplied.

The degrees $(k-1)m/2+2i$ distinguish the classes. Ordinary color refinement makes no further split since each vertex has fixed neighbor counts in all classes. Every pair of classes is coupled by a dense relation. There are at least
$$
2^{\binom k2 m^2/4}
$$
labeled choices even with all the internal graphs fixed. Pair the vertices within each class just for this count. Between each pair of pairs in distinct classes choose either perfect matching, independently. The number of isomorphism classes is at least this expression divided by $(km)!$, hence $2^{\Theta(n^2)}$ when $n=km$ grows and $k\ge2$.

Take $m=4k$, so all stable classes grow as $\sqrt n$. Theorem 1 uses $O(n^{3/2}\log n)$ advice and $O(n^{3/2})$ paths for comparison, noncomparison and the groups. More generally for $k/\log n\to\infty$ the two bounds are both sublinear in the number of input bits. The theorem covers every permitted choice of the internal and bipartite graphs. The matching pattern in the counting argument need not be present.

### A sufficient condition using pair refinement

On a graph one can color ordered vertex pairs initially by equality and adjacency. Repeatedly append to the color of $(x,y)$ the multiset of pairs of colors on $(x,z),(z,y)$ as $z$ ranges over all vertices. Use common names by sorting the descriptions across the two inputs. Stop when no further classes split. This operation is invariant under relabeling by induction, it never merges old classes, and at most $2n^2$ strict refinement steps occur. The classes refining the edge relation give an ordered list of binary relations. An isomorphism of these lists is a graph isomorphism by taking their union, and conversely every graph isomorphism preserves them.

Consequently Theorem 2 applies if each such class on the source has maximum outdegree or maximum indegree at most $r$. One may check the same bounds in the same orientations on the second graph and reject any failure for the decision problem. The same method works with classes refining the distinct nonedges. More generally, on a pair of given vertex classes it suffices to keep all **but one** of the pair colors if each color has constant adjacency status, since the omitted color is then recovered by complementation inside the rectangle. Make the omissions consistently on both sides, using the same list of names including empty classes. This permits one high-valency color per rectangle even with the small row condition on all the others.

### Restrictions by a given group

The argument works from any common starting group $G_0$ supplied by generators in polynomial time, with an increase of $J$ in the exponent $s$ of Section 4 if there are at most $2^J$ distinct starting groups. Recompute a canonical generating table first. For Theorem 1 use the vertex orbits of the starting group as initial classes. For coset comparison, first absorb the fixed coset representative into one input, then allow the direct product of two copies of $G_0$ with side interchange. A swapping element supplies a transporter belonging to $G_0$ before undoing the fixed transformation. The count of starting groups in this construction is still at most $2^J$.

There is a second bound independent of the sizes of the vertex orbits. If every ordered-pair orbit of $G_0$ has at most $w$ positions in any one row, then every later pair orbit inherits this property. For comparisons take the two-copy group above and ignore cross-side pairs. Use $w$ bits per representative row in (2), even for completely arbitrary binary patterns. The argument of Theorem 2 now uses
$$
s=O\left(J+n\log^2(n+2)+nw\,\frac{\log(n+2)}{\log(w+2)}\right).
$$
This condition is compatible with transitivity of the starting group.

### Bounded arity

For a polynomial list of relations of arity at most a fixed $d\ge2$ take the disjoint union of vertex tuples of arities $1,\ldots,d$ as the domain of (1). Its logarithmic size is $O_d(\log(n+2))$. On each active orbit choose any one coordinate as the row index. The argument only needs a bound $W$ on the number of bits to specify one row inside this known orbit. The pattern is determined by one row per new orbit in the projection onto the chosen coordinate. There are still at most $t$ new orbits on the tested tuple orbit. Thus exactly the proof of Theorem 2 gives
$$
s=O_d\left(n\log^2(n+2)+nW\,\frac{\log(n+2)}{\log(W+2)}\right).
$$
In particular maximum initial vertex class size $r$ allows $W=r^{d-1}$ for one copy and $(2r)^{d-1}$ for comparisons. These bounds also apply to arrays with explicitly encoded entries under **permutations** of named index sets by replacing the entries by their binary digit relations.

### Quantifiers

All simultaneous statements use the number of true request sequences on the indicated family. A polynomial list of adaptive calls to the same comparison routine can be included by counting the concatenated true sequences. For $u$ calls each with at most $2^s$ sequences, the exponent can be taken $O(u(s+1))$, or smaller if a sharper bound on concatenations is available. No restriction is imposed on the number of input strings that lead to the same sequence.

The full advice includes every seed of every filter. There is no separate table of random choices furnished at no cost. The arguments give no sublinear bound for arbitrary dense uncolored graphs with one vertex class and unrestricted pair valencies. They also impose no ambiguity bound after an arbitrary replacement of the chosen advice string.

