# Stable splitting of Kneser representations over arbitrary fields

Let $N>2m$ and let $K(N,m)$ have the $m$-subsets of $[N]$ as vertices with disjointness edges. A representation of type $(n,l)$ assigns rank-$l$ idempotents $P_S$ on $k^n$ with $P_SP_T=0$ for disjoint sets. The coordinate representation has type $(N,m)$ and projects onto the labels of each subset. We call a direct sum decomposition reducing if all the idempotents preserve every summand.

**Theorem 1.** There is an effective constant $C_{N,m}$ independent of the field such that every representation of type $(n,l)$ splits as
$$
\text{coordinate representation}^{\oplus d}\ \oplus\ \text{a representation in dimension at most }C_{N,m}(mn-Nl).
$$
The defect $\Delta=mn-Nl$ is nonnegative. The splitting is by ordinary similarity over any field and may be taken orthogonal for complex orthogonal projections.

This gives an exact common summand on the original space. In particular the dimension of an indecomposable representation of positive defect is bounded linearly in its defect. Here a summand must have uniform rank across vertices, which may be zero.

**Theorem 2.** Write $b_l$ for the minimum $n$ in type $(n,l)$, either over a fixed field or in the complex orthogonal model. Above an effective threshold depending only on $N,m$ one has
$$
b_{l+m}=b_l+N,
$$
and **every** minimizing representation at length $l+m$ splits into a coordinate summand and a minimizer at length $l$. Consequently all minimizers in all lengths arise by adjoining coordinate copies to minimizers of bounded dimension.

Here $b_l$ in the field model equals the block fitting rank of the complement graph. One passes between the models by factoring a fitting matrix and taking the column block times the row block at each vertex, or conversely by factoring each idempotent through its image. The restriction to diagonal zero-one idempotents gives the classical multicoloring problem. For context see [Multi-Colouring of Kneser Graphs: Notes on Stahl's Conjecture](https://arxiv.org/abs/2407.05730). We make no assertion of a particular formula for all initial values.

## 1. An effective bounded-rank calculus

Write $X\simeq Y$ when $\operatorname{rank}(X-Y)\le c\Delta$ for a constant depending only on $N,m$. For every use the constant can be obtained by the following rules. Each exact identity costs zero. Adding comparisons or chaining two comparisons adds their constants. Multiplication by any fixed common factor on either side leaves the constant unchanged. Comparing two products costs the sum of the constants for their corresponding factors by telescoping. Transpose preserves the constant. Thus this notation permits algebraic calculations in a quotient by bounded-rank errors, including when $\Delta=0$. We give the starting estimate and the finite derivation of the relations used below, so the constants require no compactness argument or search over fields.

For $m=1$ the images are already independent and one can split off $l$ coordinate copies with common kernel of dimension $\Delta$. Henceforth $m\ge2$.

## 2. From small defect to local exchange estimates

We use the consecutive span method of [Kneser rigidity](../RationalHaemersRigidity/README.md). Fix any cyclic order of the labels. Write $f(t)$ for the average dimension of the span of $t$ successive images belonging to consecutive length-$m$ windows. Two strings shifted by one position have the common shorter string in their intersection, so submodularity gives concavity of $f$.

Set $a=\lfloor N/m\rfloor$, $T=(a-1)m+1$, $s=N-2m+1$. Then $1<s<T$, $f(1)=l$, $f(T)\ge al$ by disjoint windows, and $f(s)\le n-l$ because all windows in a string of length $s$ avoid a common $m$-set. Thus the concave function
$$
g(t)=f(t)-l-(t-1)l/m
$$
is nonnegative on $[1,T]$ and $g(s)\le\Delta/m$, proving $\Delta\ge0$. For $t\le s$ interpolate between $t,T$, and for $t\ge s$ between $1,t$, to see $g(t)\le T\Delta/m$. Each string of $m+1$ windows already spans at least $2l$ by its disjoint endpoints. Since there are $N$ starting positions,
$$
\dim\left(\text{span of any such string}\right)\le 2l+NT\Delta.
$$

Put $L=NT$. For disjoint $m$-sets $S,T'$ let $Q=P_S+P_{T'}$. If $D$ is any $m$-subset of their union, an ordering of $S$ followed by $T'$ makes $D$ a window between them. Hence
$$
QP_D\simeq P_D,\qquad P_DQ\simeq P_D
$$
at cost $L$ each, the second by applying the same argument to transposes. Indeed $(I-Q)$ kills the entire $2l$-dimensional span of the endpoints. For another decomposition of the same union with sum $Q'$ this gives $QQ'\simeq Q'$ and $QQ'\simeq Q$, hence $Q\simeq Q'$ at cost $4L$.


## 3. Approximate coordinate projections

For distinct $i,j$ fix one $(m-1)$-set $B$ avoiding them and put $D_{ij}=P_{B+i}-P_{B+j}$, where $B+i=B\cup\{i\}$. Use the same $B$ in reverse order. Any other allowed base gives a comparable difference. For disjoint bases this follows by swapping $i,j$ between the two sets in the preceding union estimate. Each single exchange of bases can be made in two disjointness steps, since among the $N-2$ remaining labels there is room for a third base disjoint from both. Thus changing base costs at most $8(m-1)L$. In particular $D_{ij}+D_{jk}\simeq D_{ik}$ by using a shared base.

For $S$ avoiding $i,j$, choose a base disjoint from $S$ to get
$$
P_SD_{ij}\simeq D_{ij}P_S\simeq0 .
$$
For $S$ containing both, take a disjoint $m$-set $T'$. Use as base $S$ with both labels removed and one label from $T'$ added. The difference is supported modulo the estimates of Section 2 on the projection $P_S+P_{T'}$, and $P_{T'}$ kills it up to the preceding error. Thus
$$
P_SD_{ij}\simeq D_{ij}P_S\simeq D_{ij}.
$$
For four distinct labels $D_{ij}D_{kh}\simeq0$ by choosing the first base to avoid $k,h$.

For each $i$ fix $E_i=D_{ij}D_{ik}$ with three distinct indices. Changing either auxiliary label while keeping them distinct gives a comparable product, by the difference addition rule and the four-label estimate. The choices are connected by at most three such changes, using a spare label to exchange the two positions if necessary. In particular one may reverse the factors. For $S$ containing $i$ choose the adjoining auxiliary index in $S$, and for $S$ avoiding $i$ choose it outside $S$. The two formulas for differences now give
$$
P_SE_i\simeq E_iP_S\simeq \mathbf 1_{\{i\in S\}}E_i. \tag{1}
$$
Thus $D_{ij}E_i\simeq E_i$, whence $E_i^2\simeq E_i$. For $i\ne j$, separating their labels by $S$ gives $E_iE_j\simeq0$.

We claim
$$
P_S\simeq\sum_{i\in S}E_i . \tag{2}
$$
To verify it set $F=I-\sum_iE_i$ and $R_S=FP_S$. Modulo the estimates, $F$ is idempotent and commutes with every $P_S$, and the $R_S$ are idempotents annihilating one another for disjoint sets. Every product $FD_{ij}FD_{kh}$ is comparable to zero. For four distinct labels this follows as above. With one label shared the product of the differences is comparable up to sign to the corresponding $E_i$ with that shared label. For the same two labels use
$$
D_{ij}^2\simeq D_{ij}(D_{ik}+D_{kj})\simeq E_i+E_j.
$$
Any $R_S-R_{T'}$ is comparable to a sum of at most $m$ terms $FD_{ij}$ by successive exchanges. For disjoint $S,T'$ its square is thus comparable both to zero and to $R_S+R_{T'}$. Multiplication by $R_S$ gives $R_S\simeq0$, proving (2). This argument involves only bounded sums and products, so the comparison constants can all be propagated by Section 1.

## 4. Exact splitting from the approximate projections

Fix an integer $K\ge1$ bounding the comparison constants in (1), (2), $E_i^2\simeq E_i$ and $E_iE_j\simeq0$ for $i\ne j$. Let $M=\binom Nm$. Put $r_i=\operatorname{rank}E_i$. By (2),
$$
l-K\Delta\le\sum_{i\in S}r_i .
$$
For the reverse estimate restrict each $\operatorname{im}E_i$, $i\in S$, to vectors fixed by $E_i$ and killed by every other $E_j$, $j\in S$. This loses at most $mK\Delta$ dimensions per image, by the estimates on the products. The resulting spaces are independent and contained in the image of the sum. Thus
$$
\left|\sum_{i\in S}r_i-l\right|\le B\Delta,\qquad B=(1+m^2)K .
$$
Single exchanges imply $|r_i-r_j|\le2B\Delta$, so $r_i\ge l/m-3B\Delta$.

Let $V=k^n$. Inside $\operatorname{im}E_i$ take the vectors fixed by $E_i$ and satisfying **all** exact eigenvalue conditions $P_Sv=\mathbf 1_{\{i\in S\}}v$. Call this space $U_i$. Each condition costs at most $K\Delta$ dimensions by (1) or approximate idempotence. Hence $\dim U_i\ge r_i-(M+1)K\Delta$. Make the dual construction $Z_i$ inside the row space of $E_i$ with the corresponding right multiplication conditions. It has the same lower bound.

The entire row space of $E_i$ separates $U_i$ because $E_i$ fixes its vectors. Passing to $Z_i$ therefore leaves a pairing of rank at least
$$
l/m-\bigl(3B+2(M+1)K\bigr)\Delta.
$$
For $i\ne j$ the pairing of $Z_i$ with $U_j$ is zero by a separating $P_S$. Let $d$ be the minimum of the $N$ diagonal pairing ranks. Choose $d$ vectors and $d$ covectors for each label paired by the identity matrix. Together they give a direct summand of $V$ with complement the common kernel of the chosen covectors. Both are invariant under every $P_S$ by the exact eigenvalue conditions. The first summand consists of $d$ coordinate copies. For orthogonal projections one can instead choose $d$ orthonormal vectors from each $U_i$ and use the orthogonal complement.

The remaining dimension is bounded by
$$
n-Nd\le \left(1+N(3B+2(M+1)K)\right)\Delta .
$$
All remaining ranks equal $l-md$. This proves Theorem 1, allowing rank zero on a leftover summand. $\square$


## 5. Minimizers

By repeating the coordinate representation and restricting the images in the last copy, one obtains
$$
b_l\le N\lceil l/m\rceil,\qquad mb_l-Nl\le N(m-1).
$$
For example, a partial last copy simply chooses the required number of coordinates in each $m$-set. Put $D=C_{N,m}N(m-1)$. Every minimizer has a reducing decomposition with residual dimension at most $D$. If $l>D$, the minimizer at length $l+m$ has at least one coordinate summand since its dimension exceeds $D$. Removing one gives $b_l\le b_{l+m}-N$, and adding one to a minimizer at length $l$ gives the opposite inequality. The residual after removing any such summand must therefore be minimizing.

More generally the entire residual in Theorem 1 must itself minimize at its own block length, since a strictly smaller replacement would contradict minimality. At rank zero the minimum dimension is taken to be zero. This proves Theorem 2. In particular over any fixed finite field only finitely many residual minimizers occur up to similarity. $\square$
