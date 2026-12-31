# Isolation from the presentation of an isomorphism instance

Consider explicitly encoded simple graphs and dense three-tensors over explicit finite fields with ordered modes. In tensor comparison use independent general linear groups or independent special linear groups. A presentation change means a permutation of the vertices or an independent basis change in each mode from the specified group. Random changes are uniform. We fix the mathematical objects first and randomize their presentations. One member of a comparison pair may remain completely fixed.

## Results

1. There are uniform polynomial-time nondeterministic verifiers for the exact comparison count and both stabilizer orders, with no random tape or advice, on a high-density promise in each orbit of sufficiently high presentation entropy. The precise criterion is in Sections 3 and 4. On a fraction at least $1-2^{-k}$ of the presentations the verifier has at least one and at most
$$
                 e(\ln 2)k-\tfrac12\ln(k+2)+O(1)
$$
accepting paths, all giving the right answers. Here $k\ge1$ is a prescribed polynomially bounded precision. Filtering the answer gives promise FewP for comparison and its complement on the same promise. A separate verifier has exactly one correct path and no other path on a fraction at least $1/e-N^{-a}$, for any fixed $a>0$ and input size $N$.
2. Every graph pair and every rectangular tensor pair admits a polynomial-size embedding meeting the criterion for $k=\lceil A\log_2(N+2)\rceil$, for any fixed $A>0$. For graphs one can use a rigid tree. For three-tensors one can stay in order three and preserve **both** comparison problems by adjoining copies of a matrix multiplication tensor. There is an explicit multiplier on counts. No padding data or hidden decomposition is needed to use the verifier on the resulting pair.
3. Separately, any Martin-Löf random tape provides simultaneous advice with an ambiguity bound governed by prefix description length. Section 6 gives the connection to the probability statement of the Newtonian preprint.

The first two statements are finite. They use neither the Newtonian claim nor the unique-maximum hypothesis. The guarantee concerns the fraction of presentations with a specified witness property. An arbitrary presentation may be exceptional. The proofs do not put unrestricted comparison in FewP.

## 1. Precision and witness budgets

All logarithms below are binary unless labeled otherwise. We use [the short advice proof, Lemmas 2 and 3, Theorem 4 and the final inverse-polynomial precision argument](../IsomorphismWitnessBounds/Advice.md), with [the order-record construction](../IsomorphismWitnessBounds/Orders.md). The tensor statements use the small-prime subgroup coding input specified in that construction, [Proposition 5.1 of the signed counting preprint](https://hexagonmath.org/pdf/2612.09926v1#page=12). We record the parameters and the extension to the particular subgroups needed here.

For a fixed polynomial-time deterministic computation with adaptive isomorphism and order queries, let $N$ bound input size and let $R$ bound the logarithm of each **individual** ambient order, including pair exchange actions. All record lengths, clocks and the number of queries are polynomial in $N$. There is a public-randomness verifier of the full transcript using at most
$$
            m=C\big(R+(k+\lceil\log(N+2)\rceil)\lceil\log(N+2)\rceil\big)
            \tag{1}
$$
bits, for a sufficiently large fixed integer $C$ and integral $R$. On each fixed input, except with probability at most $2^{-k-2}$, it gives the claimed cap with no missing or false answer. One may fix the seed length at (1) by padding. The same length with $k=\lceil\log(N+2)\rceil$ and a suitable constant depending on $a$ suffices for the variant with a unique correct path with probability at least $1/e-N^{-a}/2$.

For clarity, at a point with actual stabilizer order $h$ the order records return divisors of $h$. At $h$ the header is forced and its witnesses consist of a polynomial number of independent fibers of known sizes. In the tensor construction each prime divisor of the ambient order gives one fiber of size $h$. A witness chooses a Sylow subgroup of the stabilizer and a normalizing element in the stabilizer. The number of subgroups times the normalizer order is $h$. For two points with orders $h_1,h_2$ use the two-copy action with exchange. Its stabilizer order is $2^e h_1h_2$, where $e$ is the comparison bit. A claimed exchange also requires a transporter, a fiber of size $h_1$ at the true positive. Thus the true exchange order forces the two individual orders and bit.

For tensors our smaller ambient group will be an explicit subgroup of the product in the order-record theorem and will contain the **entire** stabilizer of the normalized tensor in that product. Hence the same self-record proof, including its large-prime calculation inside the full stabilizer, applies unchanged, taking just the prime divisors of the smaller ambient order. In particular one need not impose an arbitrary subgroup constraint inside its large-prime calculation. The image filter of the short advice proof only needs the smaller group's order, an efficient action and membership test with unique element encodings. Exchange is handled by the two self-records and the additional transporter, so it requires no new matrix group coding assertion.

Here are details of the precision interpolation in (1). Put $s=k+c\lceil\log(N+2)\rceil$. In the successive population filters of the cited proof take relative tolerance $N^{-A}$ and nominal population $P$ a power of two between $N^B$ and $2N^B$. Choose $A$ larger than the polynomial degrees needed to make the accumulated relative errors $O(N^{-2}(k+1)^{-2})$, then $B$ sufficiently large for the moment bounds and $P\ge N^5(k+1)^5$, then $c$ sufficiently large to absorb all polynomial union bounds. Constants depend on the polynomial clocks, including the allowed growth of $k$.

In Lemma 2 of that proof use per-stage tolerance $N^{-A-3}$. Its log population parameter $u$ is always at least $\log P$, so with moment degree $2\lceil60s/u\rceil$ and precision $\lceil1000(s+u)\rceil$ the same normalized moment bound applies. In fact its base $2e\cdot 2\lceil60s/u\rceil N^{2A+6}/\mu$ is at most $2^{-u/2}$ for mean $\mu\ge2^{u-4}$ by choice of $B$. Individual filter failure is at most $2^{-10s}$. The $O(\log N)$ successive stages use $O(R+s\log(N+2))$ bits since the excess logarithmic population over $\log P$ halves each time. Polynomial size populations take $O(s)$ bits in one stage.

A wrong proposed order at the first error predicts at least twice the actual number of distinct images. The first filter and rounding, then the $64s$-fold product test in the cited proof, bound the expected number surviving a wrong rounded scale after a good first filter by $2P(0.6)^{64s}$. The correct image tuples and the true fibers are combined by the balanced trees there. The product test starts with nominal size $P^{64s}$, still within (1) on a logarithmic scale. At each tree height polynomially many tests share their seed, with the tested sets fixed conditional on previous levels. Thus all earlier errors together cost below $2^{-k-4}$ and the final population is $P(1+O(N^{-2}(k+1)^{-2}))$.

Use the final cutoff of Lemma 3 with threshold
$$
             b=\left\lceil e(\ln 2)k-\tfrac12\ln(k+2)\right\rceil+C_0.
$$
Take independence degree $16b$ and precision a sufficiently large constant times $b\log(N+2)$. The inclusion-exclusion error due to almost independence is bounded by $2^{16b+2}(2P)^{16b}$ times the inverse power of two at that precision. The independent mean is $b/e+\ln b/(2e)+O(1)$, so the lemma's empty and upper tails total $O(\exp(-b/e)b^{-1/(2e)})$. These estimates require just the stated size and relative accuracy of $P$ and its polynomial upper bound in $N$. Increasing $C_0$ makes the total failure at most $2^{-k-2}$, with bounded sizes treated directly. For the unique-path version use the final inverse-polynomial precision argument of the same paper with mean one and error $N^{-a}/2$, increasing the precision exponent by a constant. For the comparison bit alone one can insist on the transporter whenever a positive answer is given. This ensures rejection of false positives even for bad seeds.

## 2. Removing the coins by reading a presentation

Suppose normalization gives a core $z$ determining the answers, together with an integer $j$ uniform on $[0,D)$ conditional on that core and all parameters used in (1). The normalizer is deterministic or has one polynomially verifiable transcript on every valid input. Require
$$
                         D\ge 2^m .
$$
Use the low $m$ bits of $j$ as the seed. A residue has probability at most $2\cdot2^{-m}$. Consequently the failure bound becomes at most $2^{-k}$, without any random tape. For the unique-path variant require $D\ge 2^{m+1}N^a$. The distance from uniform is at most $2^m/D$, sufficient for $1/e-N^{-a}$. Equivalently one may add $1+\lceil a\log N\rceil$ bits to the required entropy.

These are promise results in the ordinary sense. Define the good domain to consist of inputs satisfying the size hypotheses on which the count of complete accepting records lies in the indicated interval and all these records yield the true answers. Truth can be defined by finite group enumeration. The domain contains the asserted fraction for **each** orbit under consideration. Testing the answer bit in the record gives the positive and negative verifiers on this same domain.

There is a sufficient promise independent of performing any such enumeration on the input. Use prefix Kolmogorov complexity $K$ for a fixed optimal prefix machine. For the first verifier it suffices that
$$
 K(j\mid z,D,N,R,k)\ >\ \lceil\log D\rceil-k+O(1),
$$
including all additional normalization parameters relevant to the core test in the condition. Indeed the bad indices can be enumerated given those data by exhaustive finite witness and truth tests. Their number is at most $D2^{-k}$. Their indices in this enumeration have fixed-length codes with length given by the condition. This proves the assertion with a suitable machine constant. The complexity bound is a mathematical promise and need not be recognized by the verifier.

## 3. Graphs

Take any polynomial-time isomorphism-invariant ordered partition of the vertices, meaning that an isomorphism sends cell $i$ to cell $i$ on the target. Stable vertex color refinement, with a deterministic ordering of color signatures, is one example. For cell sizes $d_i$ on $v$ vertices put
$$
     D=\frac{v!}{\prod_i d_i!},\qquad
     R=\left\lceil\log\left(2\left(\prod_i d_i!\right)^2\right)\right\rceil .
$$

Rank the partition of the source in the multinomial ordering by successive choices of the cells. Within each cell list vertices in increasing order and relabel the cells onto consecutive intervals. This gives the normalized graph. Under uniform source relabeling every placement of the cells is equally likely. Conditional on a placement, the bijections within the cells are uniform, with a law after normalization independent of placement. Thus the rank is uniform even conditional on the normalized graph and a fixed target. Normalize the target by the same rule. The comparison is now in the direct product of symmetric groups on the intervals. For different cell sizes answer nonisomorphism directly and use separate self-queries for the orders, increasing $R$ to cover both. In all cases the within-cell group contains the whole automorphism group. Section 2 applies.

For instance if both graphs have maximum cell size at most $v^\epsilon$ for a sufficiently small fixed $\epsilon>0$, the log ambient order per copy is at most $\epsilon v\log v$, and the available entropy is at least $(1-\epsilon)v\log v-O(v)$. In the ordinary adjacency encoding this meets (1) for $k=\lceil A\log(N+2)\rceil$ for every fixed $A$ and large $v$. The cell sizes can thus grow polynomially.

To embed **any** pair on $v$ vertices, attach by disjoint union a single tree with one trivalent vertex and three arms of lengths $1,2,L$ where $L>v+2$. Its size singles it out and the unequal lengths make it rigid. It may be recognized, removed and put back canonically. Alternatively use its vertices in canonical order as singleton cells and all remaining vertices as one cell. This preserves all comparison counts and orders. Taking $L$ a sufficiently large constant times $v+1$ meets the entropy bound, since the placement count is $(v+L+4)!/v!$ while the residual symmetric group still has order $v!$. Small sizes can be handled directly. No input coloring is needed.

## 4. Ordered decompositions of tensors

We describe a larger source of presentation entropy than the unused coordinates of a tensor. Begin with nonzero concise tensors of equal format. Thus every mode is spanned by contractions against the others. First split each tensor into its indecomposable direct summands over the ground field. These are intrinsic as an unordered family of triples of subspaces.

Here are the needed details, as in the [direct-sum argument](../FewWitnessesAndSmallSupports/Oracles.md). The centroid consists of triples of endomorphisms with equal separate actions on the tensor. Compute it by linear equations. The two successive actions of any two such triples on one mode can be moved to the other two distinct modes in either order. They then commute, and conciseness gives commutation on the first mode itself. The same transfer proves closure under componentwise multiplication. Idempotents split the tensor by their images and kernels, since the mixed components vanish. Conversely a direct splitting supplies idempotents. In this finite commutative algebra the dimension of the fixed space of $q$-th powering equals the number of primitive idempotents. Each local ring contributes just the ground field, by reduction to its residue field and absence of nonzero Frobenius-fixed nilpotents. Guess a sorted list of that many nonzero pairwise orthogonal idempotents summing to one. Only the primitive list works. This gives one transcript, including the matched subspaces on the three modes.

Let $d_{ij}$ be the dimension of block $j$ on mode $i$, and $t_i=\sum_jd_{ij}$. Sort the blocks by their ordered formats, resolving ties by the echelon subspaces on a fixed mode other than the one selected for entropy. Select a mode $i$ using dimensions only. Normalize each ordered decomposition in each mode to consecutive intervals by concatenated deterministic bases, adjusting the determinant to one by rescaling a basis vector where required. The normalized tensor and its parameter list form the core.

For format multiplicities $b_f$ the smaller ambient group consists of all blockwise invertible maps together with simultaneous permutations of blocks of the same format, imposing global determinant one in each special mode. Every ordinary comparison of the normalized tensors has the stated block form by centroid invariance. Its admissibility is exactly the extra determinant test. The group order is
$$
                M=\frac{\prod_f b_f!\ \prod_{i,j}|\mathrm{GL}_{d_{ij}}(q)|}
                              {(q-1)^u}
$$
with $u$ the number of special modes. Indeed the blockwise subgroup has surjective independent determinants. Take $R=\lceil\log(2M^2)\rceil$ or the larger of the two bounds if format lists differ. In the latter case the comparison count is zero and the two orders use separate tests.

The observable ordered decomposition in the selected source mode has
$$
                  D=\frac{|\mathrm{GL}_{t_i}(q)|}{\prod_j|\mathrm{GL}_{d_{ij}}(q)|}
                  \tag{2}
$$
possibilities. Fix the changes in all other modes first. The ordering of summands is now fixed independently of the action on mode $i$. Both GL and SL act transitively on the ordered decompositions of those dimensions, since an arbitrary determinant adjustment is possible inside a block. Uniform action gives a uniform decomposition. Conditional on it, the product of the acting matrix with the chosen normalization on the left is uniform among the maps from the initial decomposition to the standard one in the acting group. This law is the same for every observed decomposition. Thus the rank in (2) is uniform conditional on the core. It suffices to randomize just this one source mode.

To rank the decomposition in polynomial time, rank its first subspace by echelon coordinates. Each pivot pattern has $q^e$ choices where $e$ is the number of free entries. With row echelon coordinates for a $d$-space in dimension $t$ and pivots $p_j$, this is $e=\sum_j(t-p_j-d+j)$. The total weight of patterns extending a prefix follows by a table of suffix sums, trying each next pivot and multiplying by its free-entry factor. Rank the free entries in field order. Rank the sum of all the remaining blocks as a complement, by its unique graph map from a fixed complement into the chosen subspace. Finally rank the remaining ordered decomposition inside that sum in deterministic coordinates. The number of continuations depends only on dimensions at each step. Mixed-radix assembly therefore gives a bijection onto $[0,D)$.

For nonconcise tensors pass to the supports of dimensions $t_i$ inside the given dimensions $n_i$, using deterministic extended bases. Retain a special restriction on the support precisely when the original mode was special and $c_i=n_i-t_i=0$. If $c_i>0$, every support map extends by a free shear and invertible complementary block whose determinant can absorb the required correction. Multiply support counts by
$$
       \prod_{i:c_i>0} q^{t_i c_i}
       \begin{cases}
          |\mathrm{GL}_{c_i}(q)| &\text{in an ordinary mode},\\
          |\mathrm{SL}_{c_i}(q)| &\text{in a special mode}.
       \end{cases}
$$

Condition on the observed support in the selected mode. The induced map to the normalized support coordinates is uniform among the allowed support maps by the constant number of extensions. The previous independence proof applies. One may even multiply (2) by the number of $t_i$-subspaces of the full space by including the support rank itself, since its conditional normalized law is independent of the support. Match supports before comparing and handle a zero tensor by the full ambient order formula. All order and comparison outputs transport to the original pair.

## 5. A padding preserving both determinant regimes

Let $n_1,n_2,n_3$ be the original positive dimensions. Set
$$
  a=2n_1n_3,\qquad b=2n_1n_2,\qquad c=2n_2n_3.
$$
Take the matrix multiplication tensor
$$
 F=\sum_{i,j,l} E_{ij}\otimes E_{jl}\otimes E_{li}
       \in M_{a,b}\otimes M_{b,c}\otimes M_{c,a}.
$$
Its dimensions are $d_i=4n_1n_2n_3\, n_i$, even and strictly larger than the corresponding input dimensions. Replace each input $X$ by
$$
                          X^+=X\oplus F^{\oplus r}.
$$
Here $r$ will be a sufficiently large **constant**. These are explicit dense three-tensors even when the original tensor has unused dimensions.

The tensor $F$ is concise by the matrix-unit formula. Its centroid is scalar. In fact equating the first two separate actions on the matrix-unit sum forces the first operator to preserve each row and the second to preserve each column, by inspecting the third tensor coordinate. The induced operators on the shared $b$-index must be mutual transposes independent of $i,l$. The other equalities similarly force preservation of rows and columns in all three factors. Thus each matrix unit is an eigenvector and the coefficients at $(i,j,l)$ force all eigenvalues equal. This proves indecomposability. By centroid uniqueness on the supports, comparisons preserve the original support part and permute the $r$ copies of $F$.

By the [matrix multiplication stabilizer theorem of Burichenko](https://arxiv.org/pdf/2210.16565#page=7), the mode-preserving symmetries are the triples
$$
   U\mapsto P U Q^{-1},\qquad V\mapsto Q V S^{-1},
       \qquad W\mapsto S W P^{-1}.
$$
The theorem on tensor-product transformations gives this also for triples, since three scalars of product one are themselves of the indicated form. The kernel in the parameters is simultaneous scalars, hence the number of triples is
$$
                   J=|\mathrm{GL}_a(q)|\,|\mathrm{GL}_b(q)|\,|\mathrm{GL}_c(q)|/(q-1).
$$
For $\det P,\det Q,\det S$ respectively the three rows of exponents in their contributions to the mode determinants are
$$
         (b,0,-c),\qquad(-a,c,0),\qquad(0,-b,a).
$$
These are respectively $2n_2,2n_3,2n_1$ times the rows
$$
  (n_1,0,-n_3),\qquad(-n_1,n_2,0),\qquad(0,-n_2,n_3).
$$
The latter are realized by the scalar symmetries of **every** tensor of the original format. Block permutations contribute no signs since all $d_i$ are even. In any full-support special mode the gadget determinant can therefore be canceled by a source scalar triple, preserving the support comparison and giving a bijection between adjusted and unadjusted determinant constraints. In modes with unused dimensions there is no support determinant constraint.

For matching support dimensions $t_i$, the exact multiplier on either comparison count and on the corresponding source stabilizer order is consequently
$$
                  r!\,J^r\,q^{\sum_i r d_i(n_i-t_i)} .
$$
The last factor is the ratio of the numbers of free shears. For stabilizer orders use each object's own dimensions. If support dimensions disagree both comparison counts are zero. The zero support case follows as well by the same extension count. In particular the same padding preserves ordinary and special-linear decisions in every characteristic.

To see that a constant $r$ suffices let $w=\max_i d_i$ and use a mode attaining it. By the general linear order formula the logarithm of (2) is at least
$$
               r(r-1)w^2\log q-O(1),
$$
using $\prod_{j\ge1}(1-2^{-j})>0$ and counting cross terms from the $r$ large blocks alone. The logarithm of the smaller ambient order is $O((r+1) w^2\log q+\log(r!))$ because the remaining block dimensions in each mode sum to at most $n_i$, and the remaining permutation count is at most $(\min_i n_i)!$. The dense padded length is polynomial in $r,w,\log q$ under standard encodings. Thus $\log^2(N+2)=O(\log^2(r+2)+w^2\log q)$. The verifier for the intrinsic decomposition does not depend on $r$, so the seed constant in (1) for logarithmic precision can be fixed first. The quadratic term in $r$ then gives the required inequality for a sufficiently large fixed $r$.

This proves the presentation result on embeddings of **all** original pairs. The random basis change is applied after padding. A polynomial-time padding with one fixed presentation would not guarantee that the presentation is good.

## 6. One probability as a common source of advice

The [Newtonian computation preprint, Theorem 1.1 and Corollary 1.2](https://raw.githubusercontent.com/openai/math/main/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/README.md) identifies a survival probability with a universal halting probability. The following argument uses just the claimed Martin-Löf randomness of that number. It applies unconditionally to every Martin-Löf random binary sequence. Here the bits are advice, with no requirement to calculate the probability.

Fix a deterministic polynomial-time computation using the indicated order and comparison oracles. For every Martin-Löf random sequence $\alpha$ there is a constant $d$ such that **simultaneously** on every input $x$ and every allowed precision
$$
                           k\ge K(x)+d
$$
the first $m$ bits of $\alpha$ in (1) work as advice with the path cap of Section 1. The budget $k$ is supplied or chosen by a known bound. No procedure for computing $K(x)$ is assumed.

Indeed enumerate the bad seed cylinders for each $(x,k)$ by exhaustive checks, including exact comparison and order by finite enumeration. Their measure is at most $2^{-k-2}$. For each program $p$ of the optimal prefix machine halting with output $x$, include these cylinders at every $k\ge |p|+d$. The union for index $d$ is uniformly effectively open and has measure at most
$$
        \sum_{p\ {\rm halting}}\ \sum_{k\ge |p|+d}2^{-k-2}
          \ \le\ 2^{-d-1}
$$
by prefix freeness. This is a Martin-Löf test. Avoiding one member gives the result for a shortest program. The same tape serves all fixed computations, with constants allowed to depend on the computation.

For direct positive GI one may replace $K(x)$ by the complexity of the **unlabeled source**. Use the source-only filters in [the direct comparison construction](../IsomorphismWitnessBounds/Advice.md), then require a least transporter to the target modulo the certified source group. In the proof the bad event is stated on the sets of indexed orbit images, including the survival of a wrong proposed scale, before any choice of representatives. It can be checked exhaustively and is identical for every source labeling. On success there is one additional transporter per surviving word for every isomorphic target, and none for a nonisomorphic target. Use the canonical least source labeling as the description and let all seed parameters depend only on source size and precision. The same test proof applies. For instance a computable sequence with one graph per vertex count $v$ has a description bound $O(\log(v+2))$ by a self-delimiting code for $v$, regardless of the time needed to construct it.

This last application to a specific physical number is conditional on the cited preprint. No part of the finite high-density result requires that application. Existence of suitable advice bits does not give a uniform bounded-ambiguity verifier on arbitrary presentations.
