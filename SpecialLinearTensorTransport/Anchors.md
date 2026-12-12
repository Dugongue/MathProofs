# Matching random code coordinates and removing the tensor oracle

## 1. Two results

Let $k=\mathbb F_q$ be fixed, with an involution $\sigma$ possibly the identity. Use column coordinates, $G^*=\sigma(G)^t$, and $A=\{a\in k^\times:a\sigma(a)=1\}$. A comparison of codes is a monomial map $G e_i=a_i e_{\pi i}$ taking one code to the other with $a_i\in A$. For $q=2,3$ take the identity and for $q=4$ take the nonidentity involution. Then $A=k^\times$.

**Code theorem.** Fix $\eta>0$ and $B>0$. There is a deterministic polynomial-time test on a uniform $d$-space $C\le k^N$ with
$$
                         \eta N\le d\le (1-\eta)N
$$
which passes with probability $1-O_{q,\eta,B}(N^{-B})$. On a passing code the algorithm finds **all** comparisons to any target, in polynomial time without a graph oracle. It can also restrict to any subgroup of the allowed scalars. The source test and conclusions hold under arbitrary coordinate permutations and allowed scalings. A test failure means no conclusion.

**Tensor consequence.** Over $\mathbb F_2,\mathbb F_3,\mathbb F_4$ take the random summand model and notation of [Loophole](Loophole.md). For each fixed $\delta>0$ and all sufficiently large $n$ this includes
$$
   T=\sum_{i=1}^R x_i\otimes y_i\otimes z_i,\quad
   (1+\delta)n\le R\le 2n-\frac{2n}{\lfloor(\log_2 n)/10\rfloor},
$$
with independent uniform factors in $k^n$. With probability $1-O_{q,\delta,B}(n^{-B})$ over the source there is a randomized polynomial-time algorithm **without any TI or graph oracle** finding witnesses and exact counts at every determinant triple for any fixed target, with error at most $q^{-n}$ from its auxiliary choices. Errors can only give a false negative. Section 5 states the guarantees on other inputs.

This concerns random summands. Independent uniform entries of the whole cube and the unrestricted problem in [Chen et al.](https://arxiv.org/html/2306.03135v2#S1.SS5) remain outside these results.

The projection method for trivial hull appears in [Bardet, Otmani and Saeed-Taha](https://arxiv.org/abs/1905.00073). See [Sendrier and Simos](https://publications.sba-research.org/publications/codeq3_wccfin.pdf) for support splitting and the small-field setting. Here we use a different test with an explicit probability proof. Unlike [HullGraph](HullGraph.md), we will never need to construct the full graph or solve graph isomorphism. A few marked coordinates split a large set into classes. Pairwise information on that set then identifies the remaining coordinates.

## 2. The algorithm

Let $H=C\cap C^\perp$ using the given involution. Put
$$
             S=\{i:u_i=0\text{ for every }u\in H\}.
$$
Call these positions anchors. On the nondegenerate space $W=H^\perp/H$ let $P$ be orthogonal projection onto $C/H$. This exists since the radical of $C$ is exactly $H$. For $x\in H^\perp$ write $b(x)$ for the list on $S$ of the entries of any representative in $H^\perp$ of $P(x+H)$. It is well defined. One computes it using the projector onto any vector space complement of $H$ inside $C$ with its induced nondegenerate form.

Put $M_{ij}=b(e_j)_i$ for $i,j\in S$. These entries form a Hermitian matrix. Under any comparison,
$$
       b'(Gx)_{\pi i}=a_i b(x)_i,\qquad
       M'_{\pi i,\pi j}=a_i a_j^{-1} M_{ij}.
       \tag{1}
$$
Mark a fixed number $l$ of distinct anchors in order, for example the first $l$ in the input ordering. Require at least $l+2$ anchors. Partition all other anchors by the $l$ bits of zero versus nonzero entries in their rows of the marked columns. For each unmarked anchor $j$, record one integer per bit pattern, counting nonzero entries in column $j$ on rows in that part. Require these histograms pairwise distinct. To have a source test independent of ordering, require this for every ordered choice of $l$ marked anchors. Also require that the graph on $S$ given by nonzero off-diagonal entries is connected.

Enumerate the ordered images of one marked tuple. Match the remaining anchors by histograms for that target tuple. Discard mismatches. For the resulting anchor permutation use (1) on a spanning tree and try all $|A|$ initial scalars. This determines candidate anchor scalars, checked on every entry.

For the last step use the projective lines in $H^\perp$ represented by vectors of weight one or two. They can be listed by checking all such vectors. Require nonzero, projectively distinct $b(x)$ for distinct listed lines. Also require the intersections of supports of the listed lines through each position to be exactly that singleton, with at least one such line per position. An anchor already has its singleton line.

Given the anchor map, (1) determines the list matching by projective lookup. Match the remaining coordinates by intersecting the corresponding supports. Reject inconsistent data or a non-bijection. For any unassigned scalar at position $j$, use a listed line with a representative $x$ nonzero at $j$. The exact vector $b'(Gx)$ is known from the anchor implementation of (1). This determines the scalar multiple of the matched target line, since its $b'$ is nonzero. Hence it determines $a_j$. Check that all choices are allowed and the proposed map is a comparison.

All source tests are preserved by actual comparisons, so a target failing the tests can be rejected. Every returned map is checked and every true one is obtained. Duplicates can be removed. The cost is polynomial for fixed $q,l$. The test does not assume trivial stabilizers.

## 3. Projected columns on a random code

We give estimates taking account of the conditioning implicit in $H$. Write $h=\dim H$. The number of $s$-spaces in dimension $m$ is between $q^{s(m-s)}$ and $C_q q^{s(m-s)}$, with $C_q=\prod_{i\ge1}(1-q^{-i})^{-1}$, by counting independent bases. The bound of [HullGraph, Section 3](HullGraph.md) gives
$$
                    \Pr(h\ge u)\le C_q^2 q^{-u(u-1)/2}.
$$
Thus we may restrict to $h\le h_0=\lceil c\sqrt{\log_q N}\rceil$ with $c$ a sufficiently large constant depending on $B$.

For each $h$ fix a candidate totally isotropic $H$ of that dimension. Count first all codes with
$$
                    H\le C\le H^\perp ,
$$
leaving the exact hull condition for later. Their ratio to all codes is at most
$$
   C_q q^{(d-h)(N-d-h)-d(N-d)}= C_q q^{-h(N-h)}.
$$
Summing this weight over **all** $h$-spaces costs at most $C_q^2$. In particular we can discard rare events for uniform $H$ without first estimating the probability of being totally isotropic. For uniform $H$ take the row space of a uniform $h$-by-$N$ matrix conditioned to have rank $h$, an event of probability bounded below. With failure probability $\exp(-N^{1-o(1)})$ every column value in $k^h$ occurs at least $N/(2q^h)$ times. Indeed each count before conditioning is binomial of mean $N/q^h$, so apply the elementary Chernoff bound and a union bound. We assume these frequency bounds from now on. They are unchanged under changing the row basis. We use only their consequences below, which are invariant under allowed coordinate changes.

In particular $|S|\ge N/(2q^h)=N^{1-o(1)}$, every non-anchor belongs to at least two weight-two supports of vectors in $H^\perp$ with different partners by repeated column values, and every nonzero word of $H$ has weight greater than four for large $N$.

Fix $H$ of this kind. Then $C/H$ is a uniform $e$-space $L$ in $W$ of dimension $m$, where $e=d-h$ and $m=N-2h$. Retain only outcomes with $L$ nondegenerate, meaning exact hull $H$, **without renormalizing probabilities**. Consider any fixed independent $w_1,\ldots,w_r$ in $W$ for bounded $r$. The following bound holds for every event on their projected values:
$$
 \Pr(L\text{ nondegenerate and event on }(P w_i)_i)
 \le O_q(q^{r-\min(e,m-e)})
       + C_q q^{r^2}\Pr(\text{same event on independent uniform vectors in }W).
 \tag{2}
$$

If the projected list or the residual list $(w_i-P w_i)_i$ is dependent, then $L^\perp$ or $L$ contains a nonzero vector of the original span. A union bound gives the first term. Otherwise fix possible images $u_i$ and require
$$
           \langle u_i\rangle\le L\le\langle w_i-u_i\rangle^\perp .
$$
The probability is at most $C_q q^{(e-r)(m-r-e)-e(m-e)}=C_q q^{-mr+r^2}$ by the subspace count. This gives (2) by summation. In the uniform-vector comparison on the right, restriction of representatives to $S$ gives independent uniform entries. Indeed restriction is a surjection from $W$ as all $e_i$ for $i\in S$ are available. Here $e_i$ denotes a coordinate vector.

## 4. Signatures distinguish every coordinate

Apply (2) first to $r=l+2$ coordinate vectors, the $l$ marked ones and any two others in $S$. These are independent modulo $H$ as $H$ vanishes there. In the uniform model the rows of the restricted columns are independent and uniform. Each of the $2^l$ parts defined by the marked columns then has size at least $c_{q,l}|S|$ except with exponentially small probability in $|S|$, by the binomial lower tail. Conditioning on those columns, the counts in the two comparison columns are independent binomials in each part with success probability $1-1/q$. For a part of size $v$ the collision probability is bounded by the largest point mass, $O_q(v^{-1/2})$ by the ratio of consecutive probabilities and Stirling's bounds. Counts on different parts are independent. Thus the collision probability in the uniform model is
$$
                     O_{q,l}(|S|^{-2^{l-1}}).
$$
In the actual model the first term of (2) is exponentially small. Choose $2^{l-1}>B+l+4$. Summing over at most $N^{l+2}$ tuples, the weights for the candidate hulls and all $h\le h_0$ still gives $O(N^{-B})$ failure.

Likewise, every two anchor columns have a common nonzero neighbor other than their own positions except with exponentially small failure in $|S|$ in the uniform model. Use (2) with $r=2$ and a union bound. This proves connectivity. Finally the candidates of weight at most two lie on distinct lines modulo $H$ since $H$ has no nonzero word of weight at most four. Apply (2) with $r=1,2$ to representatives in $W$ of any one or two lines. Uniform vectors restricted to $S$ are nonzero and independent except with probability $O_q(q^{2-|S|})$. Sum over the polynomially many choices. The support intersection test holds by the repeated column property. This proves the code theorem, including in characteristic two without any orthogonal-group transitivity assumption.

## 5. Application after tensor decomposition

Use the oracle-free decomposition procedure of [Loophole, Sections 1–5](Loophole.md). On its source event it recovers $R$ rank-one summands uniquely up to permutation and rescaling in each mode with product one. The analysis there gives full row rank of the three factor lists and shows that the only endomorphisms preserving every line of a list are scalar. It also gives pairwise distinct lines in every mode. These statements concern the independent random summands before rescaling and are preserved by reordering, by rescaling individual vectors, and by any three basis changes.

Use the $n$-by-$R$ second factor matrix $Y$ from the recovery. Before reordering and rescaling, $\operatorname{im} Y^t$ is uniform of dimension $n$ conditional on full rank. Since $R$ is between $(1+\delta)n$ and $2n$, the rate condition holds for fixed $\eta$ sufficiently small. The code test passes with probability $1-O(R^{-B})$ by a union bound with the decomposition event. There is no need to sample codes conditional on successful decomposition. Here arbitrary rescalings are allowed by the restriction on $q$.

For an arbitrary target use the same recovery procedure with the same $R$. Test the code on the source. Once the test passes and both decompositions are certified, enumerate the code comparisons from the second factor to the corresponding target code. Retain each distinct permutation once. Indeed a linear map taking the $y_i$ into the matched lines by nonzero scalings entails such a monomial code comparison by transposing the matrix equation. Every tensor comparison must therefore use a permutation on this list.

For each candidate permutation solve linearly in each mode for a map taking the listed vectors into the prescribed lines. Check on the source that the three endomorphism spaces for identity matching are scalar. Hence if an invertible solution exists its solution space is a line by composition with the inverse. Try all nonzero scalar choices in the three solution lines with invertible generators and verify the tensor identity. Distinct permutations cannot duplicate comparisons since the second list has distinct lines. This gives counts and witnesses in the original bases by taking determinants.

On a failed source test or a failed decomposition certificate one can report inconclusive. For the Monte Carlo version return the empty answer in those cases. Whenever both certificates and the source tests succeed the entire answer is exact, by uniqueness among rational decompositions as proved in Loophole. In particular for an inequivalent target the Monte Carlo answer is always correct. For an equivalent target on the stated source event, the structural success conditions transport and the sampling error is at most $q^{-n}$ by the projection bound and a union bound, enlarging the sampling extension to size at least $q^{3n}$ if needed. On a source outside the high-probability event there is no success probability guarantee. No tensor or graph decision is used at any stage.
