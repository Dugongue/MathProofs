# Signed decision without directional separation

## 1. A one-sided use of exact signed sums

Let $W\subseteq\mathbb F_2^n$ be given by a polynomial-time membership test or by an exact signed membership bit. Say that $W$ has parameters $(k,h,t)$ if it differs by at most $t$ insertions and deletions in total from a union of at most $k$ affine flats with at most $h$ distinct directions. A direction is the linear subspace parallel to a flat. The empty union is permitted. No directions or flats are given. Assume $1\le h\le k$, and $t\ge0$. Bounds on the parameters are supplied or fixed by the verifier family.

**Theorem 1.** Suppose $N$ is the input length, $n,t$ are polynomially bounded, and
$$
 7^h \log_2(k+1)=O(\log(N+2)).
$$
There are uniform signed bits for nonemptiness, for the lexicographically first witness with a designated empty output, and for the corresponding questions under **any additional affine restriction**. In particular any fixed number of directions with polynomially many arbitrary translates and polynomially many point errors is allowed. There is no separation, angle, intersection or dimension condition on the directions.

A signed bit is a GapP function with the required value zero or one throughout the promise. This gives SPP decisions and $\mathrm{FP}^{\mathrm{SPP}}$ search for families satisfying the hypotheses on every input. The theorem also holds relative to a common oracle. For instance the parameter inequality allows $h\le c\log_2\log_2 N$ and $k$ polylogarithmic in $N$ for any fixed $c<1/\log_2 7$ at sufficiently large $N$. The bound concerns decision and search. It does not assert canonical recovery of each component or of cardinality bits.

The argument exploits a distinction between decision and obtaining a complete description. To prove nonemptiness one successful trial suffices. A trial on a positive input need not even return a Boolean value if another trial returns exactly one. The geometric argument will find a successful trial without computing the correct partition of the hidden flats.

### Signed operations

We use standard signed sums as in [Fenner, Fortnow and Kurtz](https://doi.org/10.1016/S0022-0000%2805%2980024-8). Guess polynomial-length strings with unique padding and sum signs in $\{-1,0,1\}$. Exponential sums of uniform such expressions follow by guessing an outer index, and polynomial products by concatenating independent guesses. Signed predicates support polynomial-time adaptive queries. Guess a padded transcript and multiply the output bit by a factor $F$ for an answer yes or $1-F$ for an answer no, where $F$ is the signed bit for the query at the current prefix. Only the true transcript contributes, since a first wrong answer gives a zero factor. Promises on the true transcript suffice. We clock every transcript and use only a fixed number of nested constructions.

For a polynomial integer $b\ge1$ put
$$
 J_b(g)=\sum_{j=1}^b(-1)^{j-1}\binom gj .
$$
This is signed polynomial time for any signed sum $g$. If its positive and negative path counts are $a,c$, choose a strictly increasing tuple of positive paths and a nondecreasing tuple of negative paths of combined length $j$. Use the sign $(-1)$ to the power of the number of negative paths. This computes the coefficient of $z^j$ in $(1+z)^a(1+z)^{-c}$, including for negative gaps. Thus $J_b(0)=0$ and $J_b(g)=1$ for $1\le g\le b$. In other cases the value can be arbitrary for our purposes.

**One-sided trial rule.** Suppose polynomially many signed integers $g_i$ all vanish on every negative input, and on each positive input at least one $g_i$ belongs to $[1,b_i]$ for polynomial bounds $b_i$. Then
$$
 1-\prod_i(1-J_{b_i}(g_i))
$$
is an exact signed decision bit. This remains true if the other trials on positive inputs take uncontrolled integer values. We will apply the rule to differently grouped lists of the same unknown flats.

## 2. A test at one size scale

A *bundle* is a nonempty union of parallel affine flats. Its full period space is $H=\{v:B+v=B\}$, a binary linear subspace. Replacing any presenting direction by $H$ cannot increase the number of cosets. Encode a bundle by the row-reduced basis of $H$ and the sorted distinct representatives of its cosets reduced at the pivot columns. This is a unique polynomial-length code for at most $K$ cosets, where $K$ is a trial parameter.

To test a proposed code with direction $H$ and representatives $x_i$, check the local canonical conditions. Each period lies in $(x_j-x_1)+H$ for some $j$, since it takes $x_1$ into the union. Reject if any $x_j-x_1$ with $j>1$ translates the displayed list of cosets onto itself. This suffices for full periodicity. A flat with direction $A$ intersects precisely $[A:A\cap H]$ cosets of $H$ in the ambient partition. Checking by linear algebra which of the listed cosets it meets therefore tests containment in a bundle. It also tests inclusion between two bundles.

Fix integers
$$
 D_K=100(K+1)^2,\qquad L_K=\lceil\log_2 D_K\rceil,\qquad
 T_K=100(K+t+1)^3 .
$$
A scale $\lambda$ will be a power of two satisfying $\lambda\ge K T_K$. A candidate is any canonical bundle of at most $K$ cosets and cardinality at least $\lambda$. Its direction $A$ has dimension $d$ with $2^d\ge\lambda/K\ge T_K$.

We need a deterministic polynomial-size multiset on each candidate flat $S$ which estimates the density of every affine subflat with additive error at most $1/T_K$. For completeness, identify $S$ with $\mathbb F_2^d$. In a field $E$ of the smallest power-of-two size at least $dT_K$, choose a nonzero binary linear functional $\pi$. Use all pairs $y,z\in E$ and sample the vectors
$$
 \big(\pi(z),\pi(zy),\ldots,\pi(zy^{d-1})\big).
$$
This is the polynomial-evaluation method for [small sample spaces](https://johanhastad.se/almostindep.pdf). An irreducible polynomial for $E$ can be found in polynomial time by enumerating monic polynomials of the required logarithmic degree and trial division. For each nontrivial binary character the absolute value of its mean is at most $(d-1)/|E|$, since the associated polynomial in $y$ is nonzero except at at most $d-1$ roots and the average over $z$ vanishes off the roots. A codimension-$c$ affine indicator is an average of $2^c$ signed characters by expanding the product of the $c$ equation indicators. This proves the sample bound. In particular each individual error changes the sampled fraction by at most $2/T_K$.

Pass a candidate $U$ if every constituent flat has sampled fraction in $W$ at least $1-1/(2(K+1))$. This is a polynomial-time test with membership queries, so it has an exact signed bit.

**Lemma 2.** Suppose an uncorrupted union has a presentation by bundles $B_1,\ldots,B_m$ with full periods $H_i$, using at most $K$ cosets in total. Suppose
$$
 \dim(H_i\cap H_j)\le \log_2(\lambda/K)-2L_K\qquad (i\ne j).
 \tag{1}
$$
Then a candidate passes exactly when it lies in one bundle of this presentation. Every passing candidate lies in a unique such bundle.

**Proof.** If $U$ lies in a bundle, all its constituents lose sampled fraction at most $2t/T_K$ and pass. For the converse call $H_i$ close if $\dim(A\cap H_i)>d-L_K$. There is at most one close index, as two would imply intersection dimension greater than $d-2L_K\ge\log_2(\lambda/K)-2L_K$. Each individual coset of a direction that is not close intersects a candidate constituent $S$ in sample fraction at most $2^{-L_K}+1/T_K$.

For a close index $i$, $S$ breaks into $b=[A:A\cap H_i]$ equal pieces according to the $H_i$-cosets. If $S$ is not covered by $B_i$ then at most $\min(K,b-1)$ pieces occur, a fraction at most $1-1/(K+1)$. Their sampled fraction exceeds their true fraction by at most the number of occurring pieces divided by $T_K$. Summing all bounds, including point errors, gives at most
$$
 1-\frac1{K+1}+\frac K{D_K}+\frac{K+2t}{T_K}
 <1-\frac1{2(K+1)}.
$$
This upper bound applies also with no close index. A passing candidate therefore has every constituent in the same close bundle. Any containing bundle must be close since $[A:A\cap H_i]\le K$ for it. $\square$

Let $g_{K,\lambda}$ be the signed sum over strict nonempty chains of passing candidates, a chain of $j$ members contributing $(-1)^{j-1}$. This is a uniform GapP expression. Indeed if $U\subsetneq U'$ have directions $A,H$ then a single constituent of $U$ meets $[A:A\cap H]\le K$ cosets of $H$. Hence $U$ comprises at most $K^2$ cosets of $A\cap H$, whereas $U'$ has at least one more. Each strict step grows size by a factor at least $1+1/K^2$. Every $K^2$ steps at least double it, so $1+nK^2$ members suffice. Guess one chain code and multiply by the signed validity tests.

Under (1) the passing poset splits according to the unique containing bundle. Distinct parts have no comparisons. A bundle of size less than $\lambda$ has no part, while each larger or equal bundle is the greatest element of its part. In each part append the greatest element to chains lacking it or remove it from chains ending in it of length at least two. All paired signs cancel, leaving a singleton contribution one. It follows that
$$
 g_{K,\lambda}=\#\{i:|B_i|\ge\lambda\}.
 \tag{2}
$$
Independently of (1), when $W$ is empty no candidate passes, so $g_{K,\lambda}=0$.

## 3. Merging only to prove existence of a successful trial

Define $K_0=k$ and for $0\le j<h-1$ set
$$
 K_{j+1}=2hK_j^2\,2^{2L_{K_j}} .
$$
All trial parameters are polynomial under Theorem 1. Indeed $2^{L_K}\le 200(K+1)^2$, and $h\le K$, giving $K_{j+1}\le C K_j^7$ for an absolute constant $C$. Taking logarithms bounds $\log_2(K_j+1)$ by $O(7^j\log_2(k+1))$. For any fixed polynomial budget one may cap parameters and clocks outside the stated promise.

Use all trials $(K_j,\lambda)$ with $K_jT_{K_j}\le\lambda\le2^n$ a power of two, taking bound $b_i=h$ in the one-sided rule. Add the trial $g=|W|$ with bound
$$
 b_*=2h K_{h-1}T_{K_{h-1}}+t .
$$
The latter sum just guesses a point and tests membership. Clearly all trials vanish on an empty input.

Suppose $W$ is nonempty. If $|W|\le b_*$ we are done. Otherwise group the original flats by their directions and rewrite each group using its full period space. There are at most $h$ nonempty bundles and $k$ cosets, with largest bundle size $M$. Since $|W|\le hM+t$,
$$
 M>2K_{h-1}T_{K_{h-1}} .
$$
Fix the largest power of two $\lambda\le M$. All the trials at this scale occur in the list. At every subsequent stage each bundle is a union of original bundles and thus has size at most $hM<2h\lambda$. Some bundle always has size at least $\lambda$.

At stage $j$ there is a presentation with at most $K_j$ cosets. If it satisfies (1) for $K=K_j$, then (2) supplies a trial value in $[1,h]$. Otherwise take a violating pair with periods $H_a,H_b$ and put $C'=H_a\cap H_b$. Then
$$
 |C'|>(\lambda/K_j)2^{-2L_{K_j}},\qquad
 [H_i:C']<2hK_j\,2^{2L_{K_j}}\quad (i=a,b).
$$
Replace the two bundles by their union, first writing it in cosets of $C'$ and then passing to its full period. Each old coset of the pair split into fewer than $2hK_j\,2^{2L_{K_j}}$ pieces. The other cosets need no splitting. Thus there are at most $K_{j+1}$ cosets altogether, and one fewer bundle. The process must stop within $h-1$ merges since (1) holds for a single bundle. This proves the existence of a successful trial without adding any guesses of hidden directions to its path count. Applying the one-sided trial rule proves signed decision.

Intersecting with a prescribed affine flat turns all original flats with a given direction into empty sets or translates with a single new direction. The error count cannot increase. Signed decision therefore applies to every restriction, and binary prefix search with the prescribed restriction yields the first witness. This finishes Theorem 1. $\square$

Two features matter here. First, the bound $K_j$ covers the number of cosets after the merges, so there is no need to verify that any guessed merging history is canonical. Second, a wrong scale can leave many incomparable passing candidates. Its chain sum is still an integer and the one-sided product is insensitive to this value once another factor vanishes.

## 4. All binary directions at quasipolynomial signed cost

There is a different construction without any restriction on the number of directions other than $h\le k$. We give a direct version of the weak-design idea of [Raz, Reingold and Vadhan](https://doi.org/10.1006/jcss.2002.1824) specialized to rank. Here signed time measures the running time along one path of a signed machine.

**Theorem 3.** For polynomially bounded $k,t,n$ and arbitrary directions, nonemptiness and lexicographic search for $W$, also after arbitrary affine restrictions, have exact signed time
$$
 2^{O(\log^3(N+2))}.
$$
Specifically there is a deterministic list of that many linear restrictions, each computable in polynomial time from its index, such that for every promised nonempty $W$ at least one restriction leaves between one and polynomially many points of $W$. The list is independent of $W$.

### A short-seed rank lemma

Let $n\ge1$ and put
$$
 \ell=\lceil \log_2(8(n+1)(k+1)(t+1))\rceil .
$$
For every $\ell<d\le n$ construct a family of $(d-\ell)\times n$ binary matrices with seeds of length $O(\log^3(N+2))$. For any list of at most $k$ linear $d$-spaces, some matrix maps **every** space onto $\mathbb F_2^{d-\ell}$.

Use a row generator $r\colon \{0,1\}^m\to\mathbb F_2^n$ with character bias at most $2^{-\ell}$, with $m=O(\log(N+2))$. The field construction of Section 2 with size at least $n2^\ell$ gives such rows, using the two field elements as the seed. For any linear subspace in the row space of codimension at least $\ell$, the probability of membership is at most $2^{1-\ell}$ by expanding its indicator in characters.

Construct $d-\ell$ sets $S_i$ of $m$ seed positions with
$$
 \sum_{j<i}2^{|S_i\cap S_j|}\le d-\ell .
 \tag{3}
$$
Use successive batches. With $R$ sets still required, the next batch contains $b=\lceil R/2\rceil$ sets and uses a fresh block of $4m^2$ positions, arranged in $m$ groups of size $4m$. Each new set takes one position per group. For a uniform choice and any previous set in the same batch, the expected value of $2^{|\mathrm{intersection}|}$ is $(1+1/(4m))^m<2$. Hence one can ensure the sum over predecessors in the batch is at most $2(b-1)\le R$. Choose positions in order, minimizing the conditional expected sum using the product of the factors from fixed positions and $(1+1/(4m))$ for each remaining group. This is deterministic polynomial time with polynomial-bit rationals. Earlier batches are disjoint and contribute $d-\ell-R$, proving (3). There are $O(\log(n+1))$ batches, giving the claimed seed bound.

For a uniform seed let row $i$ be $r$ of the bits in $S_i$, read in increasing order. Fix a $d$-space $H$ and a row $i$. Condition on the bits outside $S_i$. As the still uniform $S_i$ bits vary, the union of the sets of possible values of all earlier rows has at most $\sum_{j<i}2^{|S_i\cap S_j|}$ vectors. Their restrictions to $H$ span a fixed space of dimension at most $d-\ell$. Restriction from the ambient dual to $H^*$ is onto. The preimage of this fixed span has codimension at least $\ell$. Therefore the probability that row $i$ on $H$ is dependent on the actual earlier rows is at most $2^{1-\ell}$. The argument avoids conditioning on the earlier row values themselves. Averaging and taking a union bound over all rows and at most $k$ spaces gives failure probability at most $kn2^{1-\ell}<1$. This proves the lemma.

### From rank to sparse witnesses

Include the full space and all kernels of matrices from the lemma at all indicated values of $d$. Take the common sparsity bound $b=k2^\ell+t$. When the uncorrupted union is empty or has largest dimension at most $\ell$, $|W|\le b$. This also handles $n=0$.

Otherwise let $d$ be the largest uncorrupted flat dimension. Extend each direction to some $d$-space, retaining a largest direction unchanged. No extensions are inputs to the algorithm. For a simultaneous surjection from the lemma each extended space meets the kernel in dimension $\ell$. Every original affine flat thus meets the kernel in at most $2^\ell$ points. A largest flat meets it in exactly $2^\ell$ points because its direction maps onto the output. Even after $t$ errors this leaves at least $2^\ell-t>0$ points and at most $b$.

For each restriction use the signed count of surviving points and apply the one-sided trial rule. The product now ranges over quasipolynomially many factors. Iterating through seeds along a path and multiplying independent signs takes the claimed signed time. An additional affine restriction preserves the parameters, so the same construction gives lexicographic search by the adaptive transcript argument. This proves Theorem 3. $\square$

### What would remove the overhead

A polynomial-time enumerable family of polynomially many matrices with the simultaneous rank guarantee, with $\ell=O(\log(N+2))$ and $2^\ell>t$, would give polynomial signed time for arbitrary directions. The size alone is feasible. A uniform $(d-\ell)\times n$ matrix fails to map a particular $d$-space onto with probability less than $2^{-\ell}$ by a union bound over nonzero output linear forms. A fixed list of $k$ spaces therefore fails with probability below $1/2$ for the chosen $\ell$. There are at most $2^{knd}$ ordered lists of $k$ such spaces by basis descriptions and duplicating entries for shorter nonempty lists. More than $knd$ independent matrices suffice for positive probability of simultaneous coverage of all lists. This gives a nonuniform polynomial list.

The needed parameter is a small **additive** loss over the binary field. For comparison, [Algebraic-Geometric Parvaresh–Vardy Subspace Designs and Rank Condensers, Theorem 1.4](https://arxiv.org/pdf/2609.32834#page=5) assumes $q>1/(\epsilon\delta)$ for its square-output lossy condenser, where $\epsilon$ is fractional rank loss and $\delta$ the bad-seed fraction. Over $q=2$ that stated range does not give the small loss and error used here. This comparison concerns that theorem's parameters and does not assert a lower bound for other constructions.

## 5. Fitting ideals of the highest layer at a fixed optimum

Here is an application to a different decision problem on the witness module in the [fixed-optimum slice construction](../OptimalSliceSubspacesAndWitnessComplexity/algebra.md#7-a-fixed-optimum-carrying-the-whole-verifier-family). It also specifies why the choice of integer encoding matters. Over any field let $R=F[z_1,\ldots,z_m]$. Given the binary witness set $W$ and affine-linear Boolean predicates $P_i$, consider
$$
 M=\bigoplus_{w\in W} R/J_w,\qquad
 J_w=(z_i:P_i(w)=0).
$$
The fixed-optimum construction identifies this module with $I^s$ on its indicated chart. The input model here supplies the verifier and predicates, so this application does not require recovering the witness encoding from an unmarked tensor.

**Theorem 4.** Suppose nonemptiness of $W$ on arbitrary affine cuts has signed bits, as in Theorem 1. For a monomial given by its list of $D$ factors with repetitions, the following hold.

* Membership in $\operatorname{Ann}_R(M)$ has a signed bit.
* Membership in $\operatorname{Fitt}_j(M)$ has a signed bit for unary $j$.
* For binary $j$ the latter problem belongs to PP. It is PP-complete even for the constant monomial one on the subfamily of explicit lists of binary coordinate flats with pairwise direction intersection of codimension at least $r=3\lceil\log_2(100(k+1)^2)\rceil$ in the smaller direction, where $k$ is the list length. These explicit lists have deterministic polynomial-time affine-cut tests, independently of their number of directions.

The upper bounds apply on the stated input promises. For the explicit subfamily one can reject ill-formed lists in polynomial time, giving an ordinary language.

**Proof.** A monomial lies in the annihilator exactly when it lies in each $J_w$, or equivalently when no witness has $P_i(w)=1$ for all its factor indices. These equations describe an affine cut, possibly empty.

Let $a=|W|$. By the [minor definition of Fitting ideals](https://stacks.math.columbia.edu/tag/07Z6), a presentation with one generator per witness and columns $z_i e_w$ for the forbidden indices gives
$$
 \operatorname{Fitt}_j(M)=
 \sum_{\substack{S\subseteq W\\ |S|=a-j}}\prod_{w\in S}J_w\quad (j<a)
$$
and the unit ideal for $j\ge a$. Indeed every nonzero minor uses distinct rows, with a single variable from each, and every such selection occurs. Make $D$ left vertices for the listed factors and one right vertex for each witness. An occurrence of $z_i$ is adjacent to $w$ when $P_i(w)=0$. Since the ideal is monomial, membership is equivalent to
$$
 a\le j+\nu,
$$
where $\nu$ is maximum matching size. A matching gives the dividing generator of the product, and such a divisor assigns distinct factor occurrences to the selected witnesses.

For each left vertex keep its first $D$ neighbors in lexicographic order, or all if fewer. This preserves maximum matching size. If a matching uses an omitted neighbor, that left vertex has $D$ kept neighbors, at least one unused by the other at most $D-1$ matches. Reassign and repeat. There are now at most $D^2$ right vertices. The lists are obtainable by signed prefix searches on the cuts $P_i=0$. To report consecutive witnesses traverse the binary prefix tree in lexicographic order, pruning empty prefixes, stopping after the requested number of leaves. Only polynomially many queries are needed. Thus ordinary matching yields every bit of $\nu$ by a signed transcript.

For unary $j$ one similarly enumerates up to $j+D+1$ witnesses of $W$ to decide the inequality. For binary $j$, guessing a witness and using its signed bit makes $a$ a GapP integer. The binary integer $\nu$ is also GapP by weighting its signed bits by powers of two, using that many copies of each summand. Hence $j+\nu+1-a$ is GapP and positivity is precisely the required comparison, giving PP.

For hardness let $A$ be the number of accepting strings of a polynomial-time verifier on $p\ge1$ bits. Encode the verifier by a CNF with $n$ variables and clauses of width at most three, imposing the truth table at each gate and requiring a true output. Each input has a unique consistent gate assignment. Remove tautologies and keep the output unit clause. For each of the $k$ clauses use its coordinate flat $F_i$ of falsifying assignments. Give each flat a private block of $r$ free binary coordinates, fixing every other block to zero. The resulting union $W$ satisfies the stated separation, since every constituent direction has its private block. The zero-block part has $2^n-A$ points. All other points belong to exactly one constituent. Therefore
$$
 |W|=C-A,\qquad C=2^n+(2^r-1)\sum_i |F_i|.
$$
Take $j=C-2^{p-1}-1$, a nonnegative binary integer of polynomial length. For the monomial one, membership is equivalent to $|W|\le j$, exactly the strict-majority condition $A>2^{p-1}$. The predicates may be chosen constant. This proves hardness even on the explicit subfamily. $\square$

## 6. A limit on universal trials

There is a direct cost bound for the one-sided trial strategy on unrestricted witness sets. Give the algorithm a row of $2^n$ independent membership bits. Suppose each signed trial $g_i$ makes at most $q_i$ row queries per path, possibly adaptive, and vanishes on an empty row. If every nonempty row has some trial of integer value between one and $b_i$, then
$$
 \sum_i b_i q_i\ \ge\ 2^n .
$$
Indeed each trial agrees on Boolean inputs with a polynomial of degree at most $q_i$ by expanding its path transcripts into products of literals. The one-sided trial expression in Section 1 has degree at most $\sum_i b_iq_i$ and computes OR. Its multilinear reduction must equal $1-\prod_x(1-X_x)$ by uniqueness of Boolean multilinear interpolation. The top coefficient is nonzero. The bound is attained by one trial per bit with $b_i=q_i=1$.

This is a black-box lower bound. A general circuit verifier exposes its syntax, so this argument does not rule out a method exploiting that syntax. Theorems 1 and 3 use the geometry of the accepted sets explicitly. Theorem 4 demonstrates a counting threshold at a fixed optimum even when restricted existence is easy. None of these conclusions decides P versus NP.
