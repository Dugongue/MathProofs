# Higher-order crossings of weighted transporter worlds

Let A be an n-by-n zero-one matrix and Z_A(x) = sum over permutations pi of product_i A[i,pi(i)] x[i,pi(i)]. In the diagonal-tensor transporter model, every summand is one stabilizing triple. A commitment to edge (i,j) means restricting to triples whose permutation sends i to j.

Here is the stabilizer fact used below. Let D=Σ_l e_l⊗e_l⊗e_l over the binary field. If an invertible triple (P,Q,R) fixes D, its third-coordinate slices satisfy `P diag(R[h,*]) Q^T=E[h,h]`. Since the rows of R span all diagonal vectors, each rank-one matrix `P E[l,l] Q^T` is diagonal. The corresponding nonzero columns of P and Q have the same singleton support. Their independence makes those supports a permutation, and all nonzero binary scalars equal 1. Thus P=Q is the permutation matrix, and the slice equations force R to be the same matrix. Conversely every common permutation triple fixes D.

## Simultaneous commitment theorem

For a set F of committed edges, a compatible transporter triple exists if and only if F has distinct rows and columns, every edge of F lies in the support of A, and the submatrix B obtained by deleting those rows and columns has a perfect matching. When the conditions hold, the number of compatible triples is exactly perm(B), with perm(empty)=1.

Proof: A stabilizing triple is uniquely specified by a permutation. The remaining permutation is a bijection from unused rows to unused columns along support edges, and every such bijection extends uniquely by F. These bijections are counted by perm(B). In particular, Hall's condition on the remaining bipartite graph is a constructive sufficient condition.

For a disjoint supported F, the coefficient of the product of x_e for e in F, after setting other variables to 1, is perm(B); for a conflicting or unsupported F, it is zero. Since Z_A is multilinear, this is also the corresponding mixed derivative at x=1. This defines an exact algebraic crossing of any finite family of commitment worlds.

## Arbitrarily high-order incompatibility

For k >= 2, set n=k+1. Let A_k have diagonal entries A[i,i]=1 for i <= k; star entries A[i,n]=A[n,i]=1 for i <= k; and every other entry 0, including A[n,n]=0. Let e_i=(i,i) for i <= k.

**Theorem.** Every proper subset of {e_1,...,e_k} is compatible with a transporter triple, but the whole family is incompatible. For each F subset of these diagonal edges, its exact compatible-triple count is k-|F|. Thus all pairwise crossings are nonempty for k >= 3 while the k-fold crossing is empty.

Proof: The last row must map to some column j <= k, forcing row j to map to the last column. All other rows use their diagonal edges. Hence there are exactly k permutations, indexed by j, each omitting exactly e_j. A proper subset F is contained in precisely k-|F| of these permutations. The whole set is contained in none.

If diagonal edges have weights x_1,...,x_k and star edges weight 1, then Z_{A_k}(x)=sum_{j=1}^k product_{i != j} x_i = e_{k-1}(x). For k = 3 the four-by-four matrix is

    1 0 0 1
    0 1 0 1
    0 0 1 1
    1 1 1 0

It has three perfect matchings, one matching for each pair of diagonal commitments, and no matching for all three.

**Corollary (no fixed crossing depth suffices).** For every fixed d >= 2 there is a family of d+1 commitment worlds such that every intersection of at most d of them is nonempty, while their total intersection is empty. Take k=d+1 above. Thus an inference method that records only the existence of intersections through a fixed depth d cannot decide consistency of all finite world collections, even in this elementary transporter sector. This statement concerns the information retained by those intersection tests, not a computational lower bound for richer algorithms.

For any fixed d, all intersections of at most d of the O(n²) possible edge worlds can nevertheless be tested in polynomial time: enumerate O(n^{2d}) edge sets and run bipartite matching on each residual graph. The preceding construction shows precisely why success of every such fixed-depth test does not certify a larger conjunction.

**Sharp finite crossing depth.** For every n >= 3, if every subfamily of at most n−1 edge-commitment worlds has a common transporter triple, then the entire family has a common triple. The threshold n−1 is sharp in general.

Proof: A minimally incompatible family of at least three commitments has all its pairs compatible. Its edges are therefore pairwise row- and column-disjoint. It cannot have more than n edges; if it had n, those n supported edges would themselves be a perfect matching, contradicting incompatibility. Thus every minimally incompatible family has size at most n−1, unless it has size one or two, which are also at most n−1 for n >= 3. The star construction with k=n−1 has a minimally incompatible family of exactly that size. (For n=2 the sharp general depth is two, witnessed by two different edges in one row of the full two-by-two support.)

## Counting crossings at every depth

Write C_A(F) for the number of transporter triples satisfying all edge commitments in F. For each 0<=r<=n,

    sum_{F subset support(A), |F|=r} C_A(F) = binomial(n,r) perm(A).

Indeed, count pairs (F,pi) with pi a supported permutation and F any r of its n edges. The left side first fixes F; the right side first fixes pi. This double count includes intersecting F, whose C_A(F) is zero. Thus the numerical intersection data at any one depth recovers the total transporter count, while the pattern of zero and positive intersections distinguishes dependencies that the total count loses.

When perm(A)>0 and pi is drawn uniformly from supported permutations, the exact joint probability of all commitments in a disjoint F is C_A(F)/perm(A). This identifies each higher-order crossing with a concrete matching marginal; in the star family, the probability that every edge in F occurs is (k-|F|)/k.

## Scope

These elementary informal proofs use the permutation parametrization of the diagonal-tensor stabilizer. They show that pairwise compatibility data cannot in general determine higher-order world intersections. They do not assert a complexity-class separation or an independent Lean kernel audit. The sets F with C_A(F)>0 are exactly the faces of the *perfect matching complex* of the support graph, an established object; see [Bayer, Jelić Milutinović and Vega, *Perfect Matching Complexes of Honeycomb Graphs*, Definition 1](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v30i2p45/pdf). [Chandrakar and coauthors, *Perfect Matching Complexes of 3×2n Grid Graph*, 2026](https://arxiv.org/pdf/2611.18058) call minimal nonextendable matchings *bad matchings* and note examples of size three in their restricted grid family. The present crossing statements are elementary consequences in the transporter setting, with no originality claim for the matching-complex construction.
