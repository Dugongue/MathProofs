# Euclidean embeddings and exact Assouad dimension for finite Gromov–Hausdorff spaces

Write $\mathcal M_n$ for the space of isometry classes of nonempty metric spaces with at most $n$ points, equipped with the Gromov–Hausdorff distance. Let $\mathcal M_n(R)$ denote the subspace of diameter at most $R$, where $R>0$. Set $m=\binom n2$.

**Theorem.** For every $n\ge2$ the space $\mathcal M_n$ admits a bi-Lipschitz embedding in $\mathbb R^{2m}$ and an embedding in $\mathbb R^{O(m\log(2m))}$ of distortion $O(m^3)$. Further,

$$
\boxed{\dim_A\mathcal M_n=\dim_A\mathcal M_n(R)=m.}
$$

Every Hilbert embedding of $\mathcal M_n(R)$ has distortion at least $\sqrt m$. In particular, $\bigcup_{n\ge1}\mathcal M_n(R)$ has no bi-Lipschitz embedding into any Hilbert space.

For $n=1$ both spaces are singletons. These conclusions answer Questions 5.5–5.7 in Section 5.1 of [Nicolò Zava, *Coarse and bi-Lipschitz embeddability of subspaces of the Gromov–Hausdorff space into Hilbert spaces*](https://doi.org/10.2140/agt.2025.25.5153), using the published numbering. The [preprint](https://arxiv.org/abs/2303.04730) splits the last question into two parts. The local dimension lower bound is already described there. Our construction gives a global embedding across all changes of cardinality.

## 1. Three successive decompositions by thresholds

Recall the correspondence formula

$$
2d_{\rm GH}(X,Y)=\min_C\|p^*d_X-q^*d_Y\|_\infty ,
\tag{1}
$$

where $C\subseteq X\times Y$ projects onto both sets, $p,q$ are its coordinate maps, and $p^*d_X(c,c')=d_X(p(c),p(c'))$. Equivalently use any finite nonempty set with surjections to $X$ and $Y$, since its image in $X\times Y$ is a correspondence with the same error. This formulation allows repeated labels for a single point.

For a finite nonnegative array $z=(z_i)_{i\in I}$ define an array $\Delta z$ indexed by nonempty subsets $S\subseteq I$ by

$$
(\Delta z)_S=\left(\min_{i\in S}z_i-\max\big(\{0\}\cup\{z_i:i\notin S\}\big)\right)_+.
$$

Its positive coordinates are exactly the distinct nonempty sets $\{i:z_i\ge t\}$ for positive entry values $t$. They form a strict chain under inclusion, and the coefficients give the successive gaps between those values, starting from zero. In particular

$$
z_i=\sum_{S\ni i}(\Delta z)_S,\qquad
\|\Delta z-\Delta w\|_\infty\le 2\|z-w\|_\infty .
\tag{2}
$$

The inequality follows from the individual Lipschitz bounds for minima and maxima.

Start on $I=X\times X$ with $z=d_X$. Set

$$
a=\Delta z,\quad b=\Delta a,\quad c=\Delta b.
$$

Denote their indices by $S,T,U$, respectively. Thus $S$ is a set of ordered pairs, $T$ a set of such sets, and $U$ a set of such families. At most $m$ coordinates are positive at each stage. Indeed a distance array has at most $m$ distinct positive values, and each subsequent array has no more positive entries than its predecessor. Each positive $U$ consists of members of the strict inclusion chain supporting $b$, hence its elements $T$ **all have distinct cardinalities**. This will ensure a common correspondence for the lower bound.

For any surjection $p:Z\to X$ pull a set $S$ back by $(p\times p)^{-1}$, and pull back families $T,U$ by applying the operation to each member at the preceding level. All these operations are injective and preserve inclusions. They preserve the cardinalities of $T$ and $U$ as families, even though the cardinality of $S$ may change.

Applying the three decompositions to $p^*d_X$ gives exactly the pullbacks of the positive indices with their coefficients unchanged. At the first level this follows by taking positive superlevel sets. At successive levels the same argument applies, since any extra indices have coefficient zero and never enter a positive superlevel set.

## 2. Coordinates independent of the point labels

Declare $U$ on $X$ and $V$ on $Y$ equivalent when their pullbacks agree on some common finite set surjecting to $X$ and $Y$. This is an equivalence relation. For transitivity take the fiber product of the two witnessing sets over the intermediate label set. Both projections from the fiber product are onto, and pullbacks compose.

For spaces of size at most $n$ only finitely many classes arise, as one can use labelled sets of each size up to $n$. Give each class an orthonormal coordinate $e_{[U]}$, and set

$$
F(X)=\sum_{U:c_U>0} c_U e_{[U]}.
$$

This construction is isometry invariant. Within one array, distinct positive indices $U$ have different cardinalities by the strict chain property, so no two coordinates in this sum coincide. The same definition may be applied to pullbacks on larger sets when comparing spaces, since the positive indices represent the same classes.

Take an optimal correspondence in (1). On its common label set, (2) applied three times gives coordinate differences at most $16d_{\rm GH}(X,Y)$. For any class with a positive representative on the first side, look at that precise index on the second side. Its coefficient there is either the second class coefficient or zero. This bounds the excess of the first class coefficient over the second by $16d_{\rm GH}$. Interchange the sides to bound the opposite excess. There are at most $2m$ participating classes. Hence

$$
\|F(X)-F(Y)\|_2\le16\sqrt{2m}\,d_{\rm GH}(X,Y).
\tag{3}
$$

## 3. A simultaneous correspondence for all shared coordinates

Suppose there is a class present on both sides. Choose the common class whose representatives $U_*$ on $X$ and $V_*$ on $Y$ have largest cardinality. Fix a common label set with surjections $p,q$ witnessing

$$
p^*U_*=q^*V_*.
$$

For any other common class let $U,V$ be its positive representatives. Then $U\subseteq U_*$ and $V\subseteq V_*$ by nesting. Equivalence implies that the sets of integers

$$
\{|T|:T\in U\},\qquad \{|T|:T\in V\}
$$

are equal, since pullback preserves these sizes. Inside the shared family $p^*U_*=q^*V_*$ there is at most one member of each cardinality. Thus $p^*U=q^*V$. This proves that the chosen correspondence aligns every shared coordinate. If there are no shared classes, take any common label set, for example $X\times Y$.

By iterating the reconstruction in (2) we have

$$
d_X=\sum_{U:c_U>0}c_U B_U,\qquad
B_U=\sum_{T\in U}\sum_{S\in T}{\bf 1}_S.
$$

Each $B_U$ has entries at most $m^2$ and commutes with pullback. Aligned indices give identical pulled-back matrices. Subtract the expansions using the chosen correspondence to obtain

$$
2d_{\rm GH}(X,Y)
\le \|p^*d_X-q^*d_Y\|_\infty
\le m^2\|F(X)-F(Y)\|_1
\le m^2\sqrt{2m}\|F(X)-F(Y)\|_2.
\tag{4}
$$

Equations (3) and (4) prove distortion at most $16m^3$.

## 4. Target dimension and Assouad dimension

The image lies in a finite union of coordinate subspaces of dimension at most $m$. Every difference therefore belongs to one of finitely many subspaces of dimension at most $2m$. A linear map to $\mathbb R^{2m}$ with independent standard Gaussian entries is injective on each such subspace almost surely, by full rank on an orthonormal basis. The least of the finitely many smallest singular values on nonzero subspaces is positive. This gives the asserted bi-Lipschitz embedding with no quantitative bound on its distortion.

For the quantitative claim, the number of possible supports of $F$ is at most $\exp(O(m\log(2m)))$. Indeed after choosing the number of labels, the first chain is determined by the weak ordering of the at most $m$ distances on unordered pairs, with at most $(m+1)^m$ choices of ranks including zero. The second chain is determined by the weak ordering of at most $m$ positive coefficients on the first chain, and likewise the third by the second. Passing to classes can only reduce the count.

Let $P$ have $D$ rows and independent centered Gaussian entries of variance $1/D$. For a fixed unit vector $v$, the probability that $\|Pv\|_2$ falls outside $[3/4,5/4]$ is at most $2e^{-cD}$ by the chi-square tail bound. In each sum of two support subspaces take a $1/8$-net of its unit sphere with at most $17^{2m}$ members, using a maximal separated set and comparing ball volumes. With $D=Cm\log(2m)$ rounded up and $C$ large enough, a union bound gives a choice preserving the stated interval on all nets. On each such subspace the operator norm is at most $(5/4)/(1-1/8)=10/7$ by approximation from the net. Thus every unit vector has image norm at least $3/4-(10/7)/8>1/2$. This proves the polynomial distortion claim in the stated dimension.

A subset of a finite union of Euclidean subspaces of dimension at most $m$ has Assouad dimension at most $m$. Indeed in each subspace the part in an ambient ball of radius $s$ can be covered at radius $t<s$ by at most $(1+4s/t)^m$ balls centered in that part, by a packing argument. The number of subspaces is a fixed factor for each $n$. Bi-Lipschitz invariance gives the two upper bounds for Assouad dimension.

## 5. Local lower bounds and the diameter restriction

We recall the local argument for the dimension lower bound described in [Zava, Section 5.1](https://arxiv.org/abs/2303.04730). Choose all $m$ unordered distances distinct in $(R/2,3R/4)$. In a sufficiently small open box around these values all arrays are metrics, and the ranges for different pairs are separated by more than the side length of the box. The identity correspondence between any two arrays in the box has error at most that side length. A correspondence failing to be a bijection has error at least $R/2$, by identifying distinct points on one side. A bijection moving an unordered pair has error larger than the side length by construction. Hence the distance in the box is exactly half the sup norm of the difference of the arrays. This gives Assouad dimension at least $m$ by ordinary cube packing.

For completeness, any Hilbert embedding of an open box with the sup metric and distance bounds $1,L$ has $L\ge\sqrt m$. Here is an argument using only smooth approximations. Restrict to a closed cube of side $a>0$ inside the box. Convolve the embedding on a neighborhood of the cube with a smooth probability density supported in a sup ball of radius $\eta$ small enough to stay inside the box. The smooth map $f_\eta$ has the same upper Lipschitz bound and uniform error at most $L\eta$. At each point the derivative $A$ satisfies $\|A\varepsilon\|\le L$ for all sign vectors. Averaging the square over signs gives

$$
\sum_{j=1}^m\|\partial_j f_\eta\|^2\le L^2 .
$$

On every coordinate segment spanning the cube the endpoint images are at distance at least $a-2L\eta$. Thus the line average of $\|\partial_j f_\eta\|^2$ is at least $(1-2L\eta/a)^2$ for sufficiently small $\eta$, by integration and Cauchy–Schwarz. Integrating the derivative bound over the cube yields $L^2\ge m(1-2L\eta/a)^2$. Letting $\eta$ decrease to zero proves the claim. Since $m$ is unbounded as $n$ increases, no common Hilbert distortion is possible under a diameter bound alone.
