# One middle catalecticant suffices for a whole output

**Theorem.** Exact middle derivative dimension on sparse homogeneous multilinear unit-coefficient forms of even degree is complete for polynomial-space functions of polynomial output length under polynomial-time metric reductions. A single query suffices. The forms are absolutely irreducible, all their derivative matrices are totally unimodular, and the same reduction works over every field. The answer is obtained by subtracting an explicit polynomial-time computable offset, reducing modulo $2^{q+1}$ and dividing by two.

Use the notation and machine forms of [Packing](Packing.md), based on [Huang §3](https://github.com/kolinhuang0427/open-math-results/blob/d1fa85ff4ff0facb5db49b76e52af41016f9d18d/targets/garcia-marco-1607.05494-partial-deriv-dim/PROOF.md) and [RankBits](../GeometricIPSAndDerivativeBits/RankBits.md). Write $b_j(f)$ for the rank at order $j$ with the state $Z$ on the row side and the rule $W$ on the column side. Let $B(f)=\sum_j b_j(f)$.

For $1\le j\le D-1$ the gain $b_j(f_{2,i})-b_j(f_{1,i})$ is
$$
 2\binom{2m}{j-1}
 -{\bf1}_{j\le m}\binom m{j-1}
 -{\bf1}_{j=m+1}\chi_i .
$$
Below the middle the sweeps isolate both endpoint vectors for subsets of the prescribed blank tape. At the middle one path loses a rank precisely upon acceptance. Above it every subset indexing a path has a helper variable, so every path adds two. These are the incidence counts of RankBits §3. Hence
$$
 B(f_{2,i})-B(f_{1,i})=2^{2m+1}-2^m+1-\chi_i\equiv w_i\pmod {2^q}.
$$

## Sampling every coefficient in the same degree

For $0\le a\le q$ multiply a machine form by a fresh monomial of degree $a$, writing $g$ for the result. Strip the two labels from each monomial and call the remaining degree $d=D-2+a$. The sum of the indicated incidence ranks becomes $2^a B(f)$ by complement pairing. Fix $M>D+q$ the same for all forms. For each $0\le j\le d$ make one separate copy, replacing every state by a private product of $u=M-j$ variables and every rule by a private product of $v=M-d+j$ variables. The degree is $2M$.

When both groups are unsplit, exactly one lies on each side at the middle, since $d<M$ and $u+v>M$. With state on the row side this gives exactly $b_{j+1}(g)$, and the reverse contributes its transpose. These direct blocks are isolated since each side's label counts force the complementary counts. At every order unsplit blocks are subblocks of the original derivative matrices (with the label counts fixed), so are totally unimodular.

## Computing the rest without a rank oracle

A split label identifies itself from either side, including its precise partition. Fix the numbers $r,s$ of state and rule tags on the row side. For a split state fix its identity and for a split rule fix its identity. Multiply the following counts by $\binom ur\binom vs$ to account for choices of positions.

* If both split, each existing label pair specifies a unique residual monomial. Its contribution is $\binom d{M-r-s}$.
* If only one splits, the side carrying the whole other label identifies a unique monomial. Its indices have at most one nonzero each. Rank equals the number of distinct supported indices on the opposite side. This is the number of subsets of size $k$ contained in at least one stripped support with that fixed split label, where $k=M-r-s$ for the row side or $d-(M-r-s)$ for the column side. Out-of-range counts are zero.

These blocks too are totally unimodular, at every order. For a fixed rule there are at most two supports, so use inclusion-exclusion. For a fixed state the following explicit count avoids any bound on its incidence degree. First handle the $a$ common variables by convolution with $\binom{a}{e}$ (that is, choose $e$ of them in $\binom ae$ ways and count size $k-e$ on the rest). On the remaining variables an ordinary support contains the private rule variable $y_\rho$ and all tape literals except one. Subsets containing that private variable are counted separately for each incident rule by $\binom{2m-1}{k-1}$, now writing $k$ for the reduced size. No state occurs twice in one rule. Without private variables, take the union over the distinct omitted literals. If there are $b$ such literals the count is
$$
 \binom{2m}k-\binom{2m-b}{k-b}
$$
since a missed subset must contain them all. An additional path support is the single set of blank literals and helpers, possibly repeated. Add $\binom{2m}k$ and subtract the overlap, which is the same omitted-literal union restricted to the $m$ blank literals. That overlap equals $\binom mk$ if any omitted literal lies outside the blank set and otherwise $\binom mk-\binom{m-b}{k-b}$. When $b=0$ the union is empty. The isolated padding state has just one support. Thus every offset uses polynomially many operations on polynomial-bit integers.

Summing the middle ranks over $j$ now gives a known offset plus $2^{a+1}B(f)$. For each $i$ use $f_{2,i}$ at $a=i$ and $f_{1,i}$ at $a=i,\ldots,q$, exactly as in Packing. Sum all copies on disjoint variables. At the middle these ranks add without endpoint corrections. After subtracting all split offsets, the answer modulo $2^{q+1}$ is $2w$. The disjoint blocks give absolute irreducibility and preserve total unimodularity as in Packing. The upper bound follows from RankBits §5. No unknown rank occurs in the offset.
