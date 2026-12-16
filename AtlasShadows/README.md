# Four results on real roots, hypergraphs, matroids and difference sets

Research drafts for review, numbered according to [ProofAtlas edition 36](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). Each result addresses part of its problem. The four full questions remain unresolved here. We make no priority claim.

## 433 · Property B

[Testing the second vertex](Colouring.md) gives the proposed lower bound
$$
m(n)>0.7927\,2^n\sqrt{n/\log n}
$$
for all sufficiently large $n$, with natural logarithm. Here $m(n)$ is the fewest edges in a non-two-colourable $n$-uniform hypergraph. The first-vertex integral alone gives a leading constant of $1/\sqrt2$ with the trivial pair estimate. The second test uses exchanges of vertices to account for duplicate witnesses. The asymptotic order remains open.

## 238 · Koiran's real tau conjecture

[Separated groups of scales](Roots.md) gives a polynomial bound for distinct real roots of a difference of two products of powers of $1\pm x^d$ when the ratios within groups satisfy a polynomial bound. The number of groups can grow and the gaps between groups are unrestricted above. The proof estimates a Wronskian on both sides of each group and continues it in the logarithm of the argument. General sparse factors and arbitrary sums remain outside the result.

## 486 · Stanley's conjecture

[A shadow and a residue class](Matroids.md) constructs a pure monomial family for the independence h-vector of matroids of rank $r\ge3$ and girth at least $r-1$ when $h_r\ge h_{r-1}>0$. This includes cogirth at least $r+1$. For $r\ge24$ and at least $16r^2$ elements the sufficient cogirth drops to $\lceil r/2\rceil+4$.

## 487 · Abelian planar difference sets

[Fixed points of numerical multipliers](Multipliers.md) restricts potential examples with noncyclic numerical multiplier group after descent. For an elementary abelian subgroup of order $\ell^2$ the common fixed group has at most $\ell^2-\ell+1$ elements. In the three-axis case over a group of size three the smallest axis order is $1$ modulo $4\ell^2$. These conditions do not force the original order to be a prime power.

## Verification

[Programs and observed results](Checks.md) contains four reproducible checks. They test numerical inequalities and finite instances of the arguments. The general proofs have not been formally verified or independently refereed.
