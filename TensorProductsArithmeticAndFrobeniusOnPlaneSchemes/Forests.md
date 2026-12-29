# Several stars and the two diagonals

Use the [rational two-error convention and copy costs](Stars.md). Suppose the target is a product of $t$ stars on disjoint sets of legs. A star has a single center with one independent wire to each leaf. A wire alone is a star. Trivial legs can be incorporated as one-dimensional leaves. Put $d_i$ equal to the center dimension in component $i$, $D_i=d_i^n$ and $D=\prod_i d_i$. Choose an ordering of the components.

For a witness **image before either error is added**, write $h_i$ for its flattening rank with component $i$ on one side and all other components on the other. Fix $c>\log_2 D$.

**Theorem.** With $J_n$ the number of supply copies, the exact copy exponent satisfies
$$
 \rho(S,T)=
 \inf_{\rm witnesses}\limsup_{n\to\infty}
 \frac1n\log_2\left(J_n\prod_{i=1}^{t-1} h_i^{\,t-i+2}\right).
$$
The infimum uses the same dyadic height condition as the two-error comparison, at this one fixed precision $c$. In particular there is exact asymptotic restriction if subexponential copies and subexponential component ranks can be achieved jointly. Equivalently one may require rates arbitrarily close to zero, allowing constants depending on the requested rate.

In the two-diagonal test from [Eto, Corollary 8.15](https://arxiv.org/pdf/2612.39031#page=53), for the matching on $(1,3),(2,4)$ the overhead in the formula is $h^3$ for the cut $13\mid24$. The number of available helper legs may be arbitrary and fixed. This is a condition on the modular witnesses. It leaves open whether the needed control can always be obtained.

## 1. Separating one star

We prove the following rational extraction lemma. View a tensor as a matrix between the centers and leaves, of dimensions $DN'$ by $DN'$ in this lemma only, where $D$ is the first center dimension and $N'$ the product of the remaining center dimensions. Suppose the rank is $\delta DN'>0$ and the rank of the cut separating the first star from the others is $h$. With
$$
                 O\big((h^2/\delta)(1+\ln(hD))\big)
$$
copies, local maps give exactly the first star times a remaining tensor of matrix rank at least $\delta N'/(2h)$. The remaining tensor is a contraction on the removed component, so none of the other component ranks increases.

Write the tensor as $\sum_{j=1}^h A_j\otimes B_j$ with the $A_j$ and $B_j$ independently linearly independent in their respective matrix spaces. Orient $A_j$ as maps from the first leaf product to the center. Set $r=\lfloor\delta D/(2h)\rfloor$. Reduce this span until every nonzero complex combination of the remaining $A_j$ has rank at least $r+1$.

Indeed if there is a bad combination, impose a coordinate normalization and all minors of order $r+1$. These equations over $\mathbb Q$ then have a solution over $\overline{\mathbb Q}$. The Galois span of the resulting matrix has some dimension $g$, with a basis of $g$ conjugates. Their joint image has dimension at most $gr$ and is defined over $\mathbb Q$ by Galois stability, as seen by unique reduced echelon bases. Quotient the first center by this image. The total matrix rank drops by at most $grN'$ and the first span dimension by at least $g$. Reexpress using a rational basis. All the remaining $B_j$ are still contractions of the original tensor. The total loss is at most $hrN'$, so at least half the initial matrix rank survives. Write $l\le h$ for the final span dimension. Since the total rank is bounded by $D\sum_j\operatorname{rank}B_j$, some $B_{j_0}$ has rank at least $\delta N'/(2h)$.

## 2. Simultaneous control of the first matrices

Let $W$ be the real first leaf product space of dimension $D$ and $E\subset W\otimes\mathbb R^l$ the row space of $[A_1\ \cdots\ A_l]$ in the natural ordering. Give $E$ an orthonormal row basis $A$ of size $e$. Every contraction $A(I_W\otimes u)$ by a unit vector $u$ has rank at least $s=r+1$. Its $s$-th largest singular value is bounded below uniformly by compactness. A row basis change and deletion of dependencies preserve these contraction ranks.

Choose a symmetric positive definite matrix $H\ge I_l$ minimizing
$$
       \log\det\big(A(I_W\otimes H)A^t\big)-\frac{s}{2l}\log\det H.
$$
A minimum exists. If the largest eigenvalue $b$ tends to infinity, the first determinant is at least a positive constant times $b^s$ by testing the top eigenvector and using $H\ge I_l$. Indeed at least $s$ eigenvalues grow at that rate in the sense of a linear lower bound in $b$, and the others are at least one. The penalty is at most $(s/2)\log b$.

Put $P$ equal to the orthogonal projector on the row space of $A(I_W\otimes H^{1/2})$. Differentiate at the minimum along the feasible positive direction $H^{1/2}vv^t H^{1/2}$. The log determinant derivative, using $P=B^t(BB^t)^{-1}B$ for $B=A(I_W\otimes H^{1/2})$, gives
$$
                    \operatorname{Tr}_W P\ \ge\ \frac{s}{2l} I_l .
$$
Here the partial trace sums diagonal blocks indexed by a basis of $W$. Averaging conjugates by independent signed permutations on each first-star leaf gives $I_W/D\otimes\operatorname{Tr}_W P$. By the same dimension-increase argument as for a single star, at most
$$
                 1+\left\lceil(2lD/s)\ln(lD)\right\rceil
$$
such translates span all of $W\otimes\mathbb R^l$. Undoing the invertible change on the multiplicity factor, which commutes with every translate, gives the same statement for $E$. The original spaces and translates are rational. Thus the span is full over $\mathbb Q$.

For each desired center row prescribe its $l$ leaf rows jointly, with the identity row at $j_0$ and zero elsewhere. Spanning gives rational center combinations on the translated copies realizing precisely these rows. The output is $I_D\otimes B_{j_0}$. Since $s>\delta D/(2h)$, this proves the lemma. The real minimizer is only used for the existence of finitely many signed permutations. It never appears in a restriction map.

## 3. Rates

Flatten the original witness image with all centers against all leaves. The target matrix up to ordering is the identity of size $D^n$, with $D$ again the product in the theorem. For finite upper copy rate the [determinant bound](Stars.md) gives rank fraction at least a positive constant $\delta_1$ for every sufficiently large $n$. Apply the lemma successively to the first $t-1$ components, with $\delta_{i+1}\ge\delta_i/(2h_i)$. The last component uses the one-star spanning lemma with rank fraction $\delta_t$. Previously obtained stars are carried along by the identity. A restriction on several copies of the image costs that many times the original copy count by composition of local maps. Each $h_i$ is at most exponential in $n$ by the formats. The final exact cost is at most
$$
             C(1+n)^t J_n\prod_{i<t}h_i^{\,t-i+2}
$$
where $C$ may depend on the witness height and rate. Thus the left side of the theorem is at most the right side. Conversely the fixed-block construction in [Section 1](Stars.md) gives images equal to nonzero scalar multiples of the target at rates arbitrarily close to $\rho$, with every $h_i=1$.

For two diagonals any failure of exact asymptotic comparison despite modular comparison must therefore force exponentially large crossed rank whenever the copy exponent is sufficiently small. More precisely, if $\rho>0$ and $J_n\le2^{\epsilon n}$ for some $\epsilon<\rho$, every such witness sequence has
$$
                 \liminf_n n^{-1}\log_2 h\ \ge\ (\rho-\epsilon)/3
$$
by submultiplicativity of the exact costs. This bound does not supply an upper bound on $h$.
