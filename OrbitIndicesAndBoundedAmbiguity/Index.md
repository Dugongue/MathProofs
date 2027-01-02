# Permuting a list of objects with hidden orbit classes

## Results

Let $G$ be a finite group acting on objects, with polynomial-size encodings, efficient action and element verification, polynomial-time computable group order, and efficient uniform sampling up to arbitrarily small inverse-exponential error. We use actions with efficient inversion and multiplication. Examples are graphs under relabeling and explicitly represented dense finite-field tensors under independent general or special linear changes. We may tag different types, using the product of the acting groups and type-preserving positions.

Given $x_1,\dots,x_m$ and a generator list for $H\le S_m$, let $O_i=Gx_i$. Define

$$
 K=\{\pi\in H: O_{\pi(i)}=O_i\text{ for every }i\},\qquad J=[H:K].
$$

We see the objects but need not know their orbit labels. Consider the **small index** question $J\le a$, with $a$ given in binary. With two objects, $H=S_2$ and $a=1$ this is the original comparison.

1. Small index lies in $\mathrm{NP}\cap\mathrm{SZK}$. Large index lies in $\mathrm{coNP}\cap\mathrm{SZK}$. Neither assertion needs a numerical gap.
2. If base comparison is in EP, small index is in EP. If it has polynomial-range unique maxima, so does small index.
3. If base comparison is in SPP, **every polynomial-time Boolean statistic of the canonical subgroup table of $K$** is in SPP.
4. For large index a single approximate product of stabilizer orders suffices for a noninteractive result under the quantitative promise below. This gives exact rank and connectivity tests on edges activated by nonisomorphism.

The counting results are transfers. The known graph SPP result is [Arvind and Kurur](https://doi.org/10.1016/j.ic.2006.02.002). For EP on graphs and tensors and SPP on tensors the inputs used here are the preprints [Power-of-two witnesses](https://hexagonmath.org/pdf/2612.11552v1) and [Exact signed counting](https://hexagonmath.org/pdf/2612.09926v1). The applications assume those results in their stated finite-field models. The transfer does not require unique maxima for tensors.

## Subgroup certificates

Use the base $1,\dots,m$ and write $U_i$ for the subgroup of $U$ fixing positions before $i$. Encode $U$ by one row for each $i$, recording for each possible image of $i$ the lexicographically least permutation realizing that image in $U_i$, or an absent symbol. Rows generate $U$ by successive stripping. Table verification generates the group from the proposed entries and reconstructs the table. Orbit, stabilizer and membership calculations are polynomial by the standard permutation group algorithms of Furst, Hopcroft and Luks. To minimize a representative, successively choose the smallest attainable next image using the current coset, then restrict to its point stabilizer coset. Fix a single encoding, including padding. Thus there is one table per subgroup. Its order is the product of row orbit sizes.

Guess such a table for $U\le H$ and verify for each listed permutation $\pi$ and position $i$ that $x_i$ and $x_{\pi(i)}$ are equivalent, using group elements as certificates. This proves $U\le K$. Requiring $a|U|\ge |H|$ is necessary for some such table and sufficient, since the full $K$ itself can be used. This proves the NP assertion. Strict comparisons or complements follow by integer thresholds.

## Unsigned counts

EP means an NP witness count zero on negatives and a power of two on positives. For the subgroup test use the EP certificates of the individual comparisons and score the table by $\lfloor\log_2 |U|\rfloor$. On a positive instance the single highest table is $K$, since every proper subgroup has index at least two. Its certificate count is a product of powers of two. There is no constraint on the counts at lower scores. The score range is polynomial because $|H|\le m!$.

Here is the needed conversion, included to make the transfer explicit. Let $c_i$ count the witnesses of score $i$, each with at most $w$ bits, and suppose only the highest nonempty level is promised to have power-of-two count. Scan levels in increasing order with $F=0$ initially. Put

$$
 D=\prod_{j=0}^w2^j,\qquad
 XQ(X)=D-\prod_{j=0}^w(2^j-X).
$$

Then $Q$ has polynomial degree and polynomial-bit integer coefficients. Replace $F$ at level $i$ by

$$
 F'= D F+c_i(C_i-Q(c_i)F).
$$

The positive and negative parts of $Q(c_i)$ have polynomial witness representations by choosing a term, a tag below the absolute coefficient and the indicated tuple of witnesses. Write them as $P_i,N_i$. Choose $C_i$ a power of two equal to the full padded domain size for the verifier counting $P_i F$. The bracket counts the rejecting strings of that verifier plus the accepting strings for $N_i F$. This is complementation of a deterministic test on a given string. The length grows additively by a polynomial per level, since any branch calls the preceding verifier at most once, possibly negating its answer. All lengths and padding are determined before counting. Empty levels multiply by $D$. At the highest occupied level $c_i Q(c_i)=D$, so $F'=C_i c_i$. This proves the EP assertion, including zero when no level is occupied.

For base verifiers having a unique highest witness on YES and none on NO, first maximize the table score and second the sum of all comparison scores. This orders a polynomial range of values. The unique best table has unique best local witnesses. This proves the unique-maximum version.

## Signed counts

SPP means that the characteristic function is a GapP function, a signed polynomial witness sum. Products of polynomially many such sums are represented by tuples and multiplication of signs. Thus $U\le K$ has a signed indicator on valid subgroup tables if the base comparisons do. For any polynomial-time predicate $f$ of a table and the input, form the sum

$$
 \sum_{U_0<\dots<U_s\le K}(-1)^s f(U_0).
$$

The sum ranges over nonempty strict chains. They have at most $1+\lfloor\log_2 |H|\rfloor$ members. Guess the tables, check strict inclusions in $H$ and use signed comparison tests for the last one. Each chain ending below $K$ pairs with the chain obtained by appending $K$. Only the singleton $K$ remains, giving exactly $f(K)$. This argument also works for general subgroup membership in SPP on a supplied permutation domain, by testing the generators. The graph application is consistent with the more general FIND-GROUP result of Arvind and Kurur.

## Statistical zero knowledge without a gap

Let $b_{ij}$ mean that some member of $K_i$ sends $i$ to $j$. This is orbit equality of the two marked lists $(x_1,\ldots,x_m;i)$ and $(x_1,\ldots,x_m;j)$ under the group of independent $G$-moves followed by a position permutation from $H_i$. A move on the mark is just that permutation. The independent moves exist exactly when all required orbit equalities hold.

For orbit equality, sample a random translate of each input. In the ideal experiment the distributions are equal or have disjoint support. Approximation to variation error below $1/12$ per distribution preserves a constant gap. Statistical Difference and closure under complement put each bit in SZK. Uniform permutation sampling here follows by choosing successive transversal representatives along the stabilizer chain. Graphs and tensors admit the required samplers, for instance by uniform independent columns in a basis and determinant adjustment for SL. A uniform GL element adjusted by scaling its last column by the inverse determinant gives a uniform SL element by equal fiber sizes. All rejection samplers can be truncated with the indicated error.

Now $|K|=\prod_i\sum_j b_{ij}$. Comparing $a|K|$ with $|H|$ is a uniform $\mathrm{NC}^1$ operation on the bits, by [Hesse, Allender and Barrington](https://www.sciencedirect.com/science/article/pii/S0022000002000259) on iterated multiplication and the simulation of constant-depth threshold circuits by logarithmic-depth bounded-fan-in circuits. The input-dependent constants are computed in polynomial time. By [Sahai and Vadhan, Corollary 4.14](https://www.cs.ucla.edu/~sahai/work/web/2003%20Publications/J.ACM2003.pdf#page=29), SZK admits these truth-table reductions. This proves the two exact SZK results. In particular no entropy gap between successive large integers is needed.

## One aggregate promise for noninteractive verification

Write $P=\prod_i|\mathrm{Stab}_G(x_i)|$. Let $1\le a<b$ and $0<L\le P\le U$ be input bounds of polynomial bit length. Promise either $J\le a$ or $J\ge b$, and require

$$
 bL/(aU)\ \ge\ 1+1/p
$$

for a fixed known polynomial bound $p\ge1$ in input length. Then **large index** is in NISZK on this promise.

Take independent uniform translates of the objects and uniformly permute the resulting list by $H$. Two image boxes of $\prod_i O_i$ coincide or are disjoint, and the number of distinct boxes is $J$. Each box occurs equally often. The distribution is uniform on exactly

$$
 J\prod_i|O_i|=J |G|^m/P
$$

points. Thus the high to low support ratio is at least $bL/(aU)$. Take $r=8\lceil p\rceil$ independent copies, giving a ratio of at least $256$ by the binomial theorem. For $A=(a|G|^m/L)^r$ the ideal low entropy is at most $\log_2 A$ and the high entropy at least $\log_2 A+8$. Use the integer threshold $\lfloor\log_2 A\rfloor+4$. It is computable by binary length and rational comparison. Impossible cases can be settled directly if the low support bound is below one or the high lower bound exceeds the full output domain. One may pad the domain by constant bits.

The circuit uses enough random bits that total variation error of the entire experiment is at most $1/(100(s+1)^2)$ for $s$ output bits. The corresponding entropy error is at most $H_2(\epsilon)+\epsilon s<1$ by coupling and conditioning on disagreement. The remaining gap suffices for [Goldreich, Sahai and Vadhan's Entropy Approximation](https://doi.org/10.1007/3-540-48405-1_30). No certification of the aggregate promise has been assumed inside the protocol.

## Rank and connectivity

Take $m$ pairs $(x_i,y_i)$, using $2m$ positions, and any explicit binary matrix $D$ with $m$ columns. Let $H$ act by swapping pairs according to vectors in the row span of $D$. Write $S=\{i:x_i\not\sim y_i\}$. The kernel on the orbit labels consists of vectors zero on $S$, hence

$$
 J=2^{\mathrm{rank}_{\mathbb F_2} D_{*,S}}.
$$

Thus rank at least $k\ge1$ is in $\mathrm{coNP}\cap\mathrm{SZK}$ exactly, and in NISZK given aggregate bounds with $2L/U\ge1+1/p$, using $a=2^{k-1}, b=2^k$. Under the counting inputs above the opposite rank inequality is in EP and both directions are in SPP. Taking an incidence matrix of a loopless graph gives connectivity of the subgraph whose edges are activated by nonisomorphism. Indeed the left kernel of its incidence matrix consists of vertex labels constant on connected components, so rank is the number of vertices minus the number of components. This specializes to an arbitrary threshold on the number of inequivalent pairs by using an identity matrix.

The promise concerns just the product over the original $2m$ objects. Individual stabilizer sizes may vary. This does not place unrestricted isomorphism or nonisomorphism in NISZK.
