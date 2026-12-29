# Interpolation inside the modular tensor spectrum

Fix a finite set of $v\ge2$ labeled legs and the field $\mathbb Q$. A spectral point is a nonnegative real-valued unital semiring homomorphism for direct sum and grouped tensor product, monotone under independent local rational linear maps. Use pointwise convergence. Write $\Delta_M$ for those points monotone also under two-error comparison on nonzero integral tensors. We use [Eto, Section 4](https://arxiv.org/pdf/2612.39031#page=20) and [Arithmetic tensor geometry, Section 5](https://mathcommunity.github.io/oai-math-revised/papers/Arithmetic-tensor-geometry-December-11-2026/paper.pdf#page=12). Clear fixed denominators when using rational tensors. Nonzero rational rescaling and exact rational restrictions preserve comparison in the required direction by the exact-to-modular implication and transitivity. Write $R_i$ for the flattening rank at leg $i$ and use binary logarithms.

**Theorem.** The ordinary singleton interpolation from a spectral point $f$ to $R_i$ preserves $\Delta_M$. In particular $\Delta_M$ is contractible, by a contraction fixing $R_i$, for every $i$. Every noncrossing upper quantum functional restricted to rational tensors belongs to $\Delta_M$.

We use the ordinary interpolation and noncrossing identification of [Vrana and Zuiddam, Theorems 2.10, 3.1 and 6.8](https://arxiv.org/pdf/2611.34664). The issue here is preservation of the extra arithmetic inequalities along their paths. We prove it by deleting summands of low rank in the short-relation formulation.

## 1. The slice test

Use the [integral-relation duality theorem](../TwoDiagonalRestrictionsAndNetworkSupplies/Duality.md). In brief, $a\preceq_M Z$ if and only if for every $\epsilon,C>0$ and all large $m$ there is a list of at most $2^{\epsilon m}$ images of $Z^{\otimes m}$ by local matrices with entries $0,\pm1$ in the format of $a^{\otimes m}$ such that
$$
 \{y\in\mathbb Z^{N}:y\perp U,\ \|y\|_1\le 2^{Cm}\}\subseteq E^\perp .
$$
Here $N$ is the product of output dimensions off $i$, $U$ is the joint rational span of the list slices at $i$ and $E$ is the span of the target slices there. The lists may depend on both constants. The forward implication uses signed binary expansion, the reverse uses finite approximation on the coordinate torus. In this note the tensor entries used to form the lists are integral.

A rational tensor $a$ will be called irreducible at $i$ here if it is nonzero, concise at $i$ (its slices are independent), and invariant under local rational representations of a finite group acting absolutely irreducibly at $i$. The off-$i$ action on the slice span is then the dual of that representation. Powers use the product group acting independently in each position and still have this property. For fixed $a$ these group matrices, after clearing common denominators, have entries and absolute row and column sums bounded by $2^{O(m)}$ on powers.

## 2. Deleting words

**Lemma.** Suppose $a$ is irreducible at $i$ and
$$
                a\preceq_M Z=\bigoplus_{j=1}^q Z_j
$$
with all tensors integral and nonzero. Put $r=R_i(a)$ and $r_j=R_i(Z_j)$. Fix $\delta>\log q$ and $\eta>0$. For all sufficiently large fixed $B$ form
$$
 H_B=\bigoplus_{\substack{w\in[q]^B\\ \sum_\nu\log r_{w_\nu}
                  \ \ge B(\log r-\delta-\eta)}} Z_{w_1}\otimes\cdots\otimes Z_{w_B}.
$$
Then $H_B$ is nonempty and $a^{\otimes B}\preceq_M \langle q^B\rangle\otimes H_B$, where the angle brackets denote a common label on every leg.

**Proof.** Work at length $m=B l$. Split a list for the comparison into contributions of words with rank at least $2^{m(\log r-\delta)}$ and the rest. More precisely we keep the image of the direct sum on the first set and the image of the direct sum on the second set, separately for each list member. Their slice spans $U_0,U_1$ satisfy $U\subseteq U_0+U_1$, which suffices for the short-relation implication. The latter span has dimension
$$
                   s\le 2^{\epsilon m} q^m 2^{m(\log r-\delta)}=o(r^m)
$$
if $\epsilon<\delta-\log q$. Each of its basis slices chosen from the list contributions is integral with sup norm at most $2^{h m}$ for a constant $h$ depending only on $Z$.

Fix a desired detector exponent $C$. Consider the subspace $W$ of $E^*$ spanned by restrictions to $E$ of integral $y\perp U_0$ of length at most $2^{Cm}$. We claim $\dim W\le 2s$ provided the original list was chosen at sufficiently high **fixed** exponent. For $s=0$ this is the original implication. Otherwise, if possible, choose $2s+1$ such vectors with independent restrictions. Use integer coefficients in $[0,2^{Lm}]$, with $L$ an integer exceeding $C+h+\log r+4$. Pair every resulting combination with the $s$ basis slices. There are at most
$$
                  2^{(L+C+h+\log r+3)ms}
$$
possible integer tables for large $m$, fewer than the coefficient choices. A difference gives an integral detector killing both spans but nonzero on $E$, of length at most $2^{(L+C+\log r+3)m}$. Use this last exponent or larger in the original test. This proves the claim. It excludes an empty retained part, since coordinate functionals span $E^*$.

We next clear the surviving detector space by translations. There are $O(1+m)$ translates of $W$ under the dual off-leg action whose intersection is zero. Indeed put an invariant inner product on the complex representation. The average of the conjugates of the orthogonal projector onto $W$ is scalar, with scalar $\dim W/r^m$ by irreducibility. Taking trace against a projector onto a current intersection bounds the mean intersection dimension by this fraction times the current dimension. Iterate, since the fraction is eventually below $1/2$. See also [Vrana and Zuiddam, Lemmas 3.6–3.7](https://arxiv.org/pdf/2611.34664#page=23).

Translate the retained images on the off-$i$ legs by the corresponding group elements. A detector on all translated images pulls back under each action to a detector on $U_0$. After clearing denominators, these have length at most $2^{Cm}$ if the final detector exponent was smaller by a fixed constant depending on the group matrices. Thus its restriction to $E$ belongs to every chosen contragredient translate and vanishes. The matrices of each translated image can be cleared and expanded in signed binary at polynomial list overhead, since the number of legs is fixed. The new span contains each translated span. This proves the test for the retained supply at any requested detector exponent by choosing $C$ appropriately before choosing $L$.

Finally each retained word can be reordered into $l$ blocks of length $B$ with the count of each letter in each block differing from its average by at most one. List the occurrences of each letter consecutively and deal the resulting sequence cyclically into $l$ blocks. The loss per block in the log rank is at most $\sum_j\log r_j$, so take $B$ with $B\eta\ge\sum_j\log r_j$. Then each block occurs in $H_B$. Use a separate common label for each original word to undo its permutation. There are at most $q^m$ such labels in $(\langle q^B\rangle\otimes H_B)^{\otimes l}$. This is a coordinate restriction with no summation collisions, so composing the ternary lists preserves ternary entries. For the test on length $l$ choose the initial list rate below both $\delta-\log q$ and half the requested rate divided by $B$. The polynomial overhead is absorbed. Thresholds in the detector exponent rescale by the fixed $B$. This proves the lemma. $\square$

## 3. The arithmetic interpolation inequality

Let $f\in\Delta_M$. First extend $f$ to an ordinary complex spectral point by [Arithmetic tensor geometry, Proposition 3.1](https://mathcommunity.github.io/oai-math-revised/papers/Arithmetic-tensor-geometry-December-11-2026/paper.pdf#page=8). Equivalently one can extend each finite set of evaluations and use compactness. Apply the ordinary Vrana–Zuiddam path toward $R_i$ and restrict it to rational tensors, writing $F_t$ for the result. Their theorem gives
$$
 F_t(x)\le f(x)^{1-t}R_i(x)^t
$$
with equality on the rational irreducible tensors defined above, since the action remains irreducible over $\mathbb C$.

Suppose in the lemma that all $Z_j$ are also irreducible at $i$. Applying modularity of $f$ to the lemma yields
$$
 f(a)\le q^2\max_{w\ {\rm eligible}}\left(\prod_\nu f(Z_{w_\nu})\right)^{1/B}.
$$
One factor $q$ pays the word labels and one bounds the number of words in $H_B$. The maximizing word also meets the rank threshold. Hence
$$
 F_t(a)\le q^{2(1-t)}2^{t(\delta+\eta)}\max_j F_t(Z_j).
$$
Taking $\delta=\log q+1$ and $\eta=1$ bounds the prefactor by $4q^2$, uniformly in $t$.

Recall the rational decomposition used here. For fixed nonzero rational $x$, decompose the $i$-th leg of $x^{\otimes n}$ under permutation of the $n$ factors into individual irreducible summands. The symmetric group is split over $\mathbb Q$ and its Specht modules are absolutely irreducible. The number of summands, with multiplicities, is at most $(n+1)^{d_i^2}$ for $d_i$ the leg dimension. Indeed the equivariant projections are independent in the commutant, whose matrix entries are constant on pairs of words of given joint type. Each nonzero projected tensor is invariant under the simultaneous permutation action and concise on the chosen irreducible space, by invariance of its support. Each is a restriction, and together their direct sum restricts to $x^{\otimes n}$. Fixed-block denominators can be cleared independently since rational rescalings are reversible.

For $a$ irreducible at $i$ and $a\preceq_M T$, use $a^{\otimes n}$ against this decomposition of $T^{\otimes n}$. Each $F_t(Z_j)\le F_t(T)^n$. The prefactor is polynomial in $n$ so taking roots proves $F_t(a)\le F_t(T)$. For arbitrary $S\preceq_M T$ decompose $S^{\otimes n}$ the same way. Each summand compares to $T^{\otimes n}$, so summing their $F_t$ values and taking roots proves the full assertion.

## 4. Topology and noncrossing cuts

The choice of complex lift is immaterial. For the rational decomposition $x_j$ of $x^{\otimes n}$ with $q_n$ nonzero summands,
$$
 \max_j(f(x_j)^{1-t} R_i(x_j)^t)^{1/n}
 \ \le F_t(x)\le\
 q_n^{1/n}\max_j(f(x_j)^{1-t} R_i(x_j)^t)^{1/n}.
$$
The two bounds converge together uniformly in $(f,t)$ since $q_n$ is polynomial and the values at $x$ are bounded by its tensor rank. The lower bounds are continuous, so the path is jointly continuous on the rational spectrum. The path begins at $f$, ends at $R_i$, and is constant for $f=R_i$. The rank itself is modular by the elementary determinant test on a fixed full-rank rational minor, or by moving that minor to an identity and using the two-leg comparison. This proves contractibility. In particular the possible modular evaluations on any fixed tensor form a closed interval, by compactness and continuity.

For a noncrossing family of bipartitions, follow [Vrana and Zuiddam, Section 6.5 and Theorem 6.8](https://arxiv.org/pdf/2611.34664#page=46). Orient each cut away from a fixed leg and order the resulting nested or disjoint subsets with larger sets first. At each step refine the grouping of the legs by the next cut. Its oriented side is now a single group. Pull the previous point back by merging groups and interpolate toward that singleton rank with the new weight divided by cumulative weight. Start at matrix rank, drop zero weights, and finally pull back to all legs. Grouping preserves modular comparison by tensoring the local maps within each group separately on each copy index. The same entrywise errors remain, and heights only grow by a fixed factor. Hence the pullbacks are modular, and Section 3 preserves modularity at every step. At each stage one may use the complex lift from the preceding construction by lift independence. The cited identification gives the upper quantum functional of [Christandl, Vrana and Zuiddam, Definition 3.3](https://arxiv.org/pdf/1709.07851#page=18). $\square$

Contractibility of this subspace does not identify it with the whole ordinary spectrum. The argument uses the irreducible action on a single leg at the interpolation step. For crossing cuts the necessary successive grouping need not exist.
