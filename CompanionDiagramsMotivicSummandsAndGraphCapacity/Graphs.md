# Identical optimal classical codes and a range of exact entanglement-assisted capacities

Two letters of a finite simple graph are confusable if equal or adjacent. In the strong product $\boxtimes$ this must hold in every coordinate. An ordinary code is an independent set. Write $\alpha_*$ for the largest entanglement-assisted code size and $\Theta_*$ for the supremum of its blocklength roots over strong powers. Let $h_2$ denote binary entropy in bits.

**Theorem.** For every $\varepsilon>0$ and every sufficiently large $N$ there are integers $2\le L<T$ with

$$
T-L+1\ge N^{1/2-\varepsilon},\qquad
T/L\ge N^{(1-h_2(1/4))/2-\varepsilon}
$$

and graphs $G_L,\ldots,G_T$ on the same $N$ vertices, each obtained from the preceding one by deleting edges. They are connected of diameter two. There is a fixed set $S$ of $L$ letters and a common induced graph $B$ with the following properties. For every nonempty list $t_1,\ldots,t_n$ in this interval put $X=G_{t_1}\boxtimes\cdots\boxtimes G_{t_n}$.

1. The unique maximum ordinary code of $X$ is $S^n$.
2. $\alpha_*(X)=\Theta_*(X)=\prod_i t_i$.
3. For **every** nonempty auxiliary graph $H$ and each of the Lovász, Schrijver and Szegedy numbers $\psi\in\{\vartheta,\vartheta',\vartheta^+\}$,

$$
\psi(X\boxtimes H)=\psi(B^{\boxtimes n}\boxtimes H).
$$

Thus even all the ordinary optimizers and these three families of tests leave a polynomial range of exact assisted capacities possible. For comparison, [Chen et al.](https://arxiv.org/abs/2612.24294) study how much a fixed finite prefix reveals about ordinary capacity. Here the ordinary optimum is fixed at every length. We use [Li's operator bound](https://arxiv.org/abs/2612.15316) and the orthogonality graph method of [Briët et al.](https://arxiv.org/abs/1308.4283).

## 1. Bounds compatible with a join

A fitting matrix has diagonal one and vanishes on distinguishable pairs. By [Li, equation (13) and Theorem 7](https://arxiv.org/pdf/2612.15316), $\Theta_*$ is at most the trace norm of any Hermitian $U$ with orthogonal projections $Q_x$ satisfying

$$
\|Q_x U Q_x\|_1\ge1,\qquad Q_x U Q_y=0
\quad\text{on distinguishable pairs }x,y
$$

where the first inequality applies to every vertex. These witnesses tensor under strong products. For a join, which adds all edges between different blocks, witnesses of costs $c_j$ give one of cost $c=\max_j c_j$. Use $U=c\bigotimes_j(U_j/c_j)$ and the projection in its own factor tensored with identities. Compression norms are at least $c/c_j$ in block $j$. A partition into $t$ cliques gives cost $t$ by the identity matrix with projections onto the corresponding coordinate lines.

For a Hermitian fitting matrix $F$, put $a=\max_x |F|_{xx}$ where $|F|=(F^2)^{1/2}$. Use $U=a\,\mathrm{sign}(F)$ and project onto $|F|^{1/2}e_x$. The inner products with the sign operator recover $F_{xy}$, so compression norms are $a/|F|_{xx}$ and cost is $a\,\mathrm{rank}(F)$.

There is also a strict classical bound. Suppose a join consists of the edgeless block $S$ of size $L$ and blocks admitting binary fitting matrices of rank less than $L$. In any mixed product of $n$ such joins, fix $u\in S^n$. In coordinate $i$ assign to $S$ the standard basis vectors as both row and column factors. Factor each other block's fitting matrix in the hyperplane of $\mathbb F_2^L$ omitting coordinate $u_i$, by any rank factorization. Cross-block entries are unrestricted. Tensoring gives a fit of rank at most $L^n$. On a code it restricts to the identity. If $u$ is absent, every tensor column factor has zero $u$-coordinate, reducing the bound to $L^n-1$. Since $S^n$ is a code, uniqueness follows.

## 2. A common block with large Schrijver number

For any fixed small $\delta>0$ and all sufficiently large $b$, we need a translation-invariant graph $B$ on the binary $b$-cube with

$$
\vartheta'(B)\ge 2^{(1/2-\delta)b}
$$

and both binary fitting rank and operator cost at most a polynomial in $b$. We give the details because the exponent in the theorem depends on this block.

Use a fixed finite set of distinguishing distances $d$ proportional to $b$, each twice an odd integer. If $u$ is Hamming distance, $\prod_d(1-u/d)$ gives a real fit of polynomial rank by multilinear expansion in the column bits. Its entries are bounded by a constant. Translation symmetry makes the diagonal of its absolute value constant. By Cauchy–Schwarz on singular values this constant is at most the Frobenius norm times the square root of the rank divided by $2^b$. Thus the cost is polynomial. A binary fit is $1+\binom{u}{2}\bmod2$, since every chosen distance is $2$ modulo four. Its degree in column bits is at most two.

Write $A_d$ for the distance matrix. The Walsh characters of weight $s$ diagonalize $A_d/\binom bd$ with eigenvalue

$$
r_d(s)=[z^d](1-z)^s(1+z)^{b-s}/\binom bd.
$$

The trace of the square gives $|r_d(s)|\le\sqrt{2^b/(\binom bd\binom bs)}$. By evenness of the chosen distances we may restrict to $\sigma=s/b\le1/2$. Use natural entropy $H(x)=-x\log x-(1-x)\log(1-x)$ with continuous endpoints. Set

$$
a=\tfrac12-\sqrt{\sigma(1-\sigma)},\quad
E=(\log2-H(\sigma))/2,\quad
z(x)=\frac{1-2\sigma+\sqrt{(1-2\sigma)^2-4x(1-x)}}{2(1-x)}.
$$

For $\lambda=d/b\le a$ and $\sigma<1/2$ we have

$$
r_d(s)\ge\exp\left(b\int_0^\lambda\log z(x)\,dx\right)>0 .
$$

Indeed the generating function gives $(b-i)r_{i+1}=(b-2s)r_i-ir_{i-1}$. The larger root $z(x)$ of $(1-x)z^2-(1-2\sigma)z+x=0$ is nonincreasing up to $a$ by implicit differentiation. Starting at $r_1/r_0=z(0)$, the recurrence yields $r_{i+1}/r_i\ge z(i/b)$ up to the desired step. Multiply and use a left Riemann sum.

We use the identity

$$
H(a)/2+\int_0^a\log z(x)\,dx=E.
$$

For $0<\sigma<1/2$ the endpoint term cancels since $\log z(a)=-H'(a)/2$. Differentiating the integrand and integrating gives

$$
-2\int_0^a\frac{dx}{\sqrt{(1-2\sigma)^2-4x(1-x)}}
=-\operatorname{arcosh}\frac1{2\sqrt{\sigma(1-\sigma)}}=-H'(\sigma)/2 .
$$

One may first stop at $a-\xi$, since the omitted derivative integral is uniformly $O(\sqrt\xi)$ on compact interior parameter intervals. Both sides tend to $(\log2)/2$ as $\sigma\to0$. For fixed $0<\eta<1/10$ and $\eta/2\le\lambda\le a\le1/2-\eta$ this implies

$$
H(\lambda)/2+\int_0^\lambda\log z(x)\,dx
\ge E-C_\eta(a-\lambda)^{3/2}.
$$

Indeed the derivative in $\lambda$ is $\log(z(\lambda)\sqrt{(1-\lambda)/\lambda})$, zero at $a$ and bounded in absolute value by $O_\eta(\sqrt{a-\lambda})$ by the root formula.

Choose a mesh of $m$ equally spaced points from $3\eta/4$ to $1/2-2\eta$ with spacing $h<\eta/10$. For each choose $d_j\equiv2\bmod4$ with $\lambda_j=d_j/b$ within $h/10$ of that point, numbering from 1. Set

$$
\beta=\eta+\max_{a(\sigma)\le\eta,\ 0\le\sigma\le1/2} E(\sigma),\quad
\gamma=(4^{3/2}C_\eta+1)h^{3/2},\quad
w_j=\exp\big(b(H(\lambda_j)/2-\beta-j\gamma)\big).
$$

The matrix $M=I+\sum_j w_j A_{d_j}/\binom b{d_j}$ is positive semidefinite for sufficiently large $b$. Indeed the trace estimate and $\binom bi\ge \exp(bH(i/b))/(b+1)$ give

$$
|w_jr_{d_j}(s)|\le(b+1)\exp(b(E-\beta-j\gamma)).
$$

For $a\le\eta$ the sum of these bounds tends uniformly to zero. For $a\ge\lambda_m$ all terms are positive. Otherwise take the last $\lambda_i\le a$. Then $a-\lambda_i\le2h$, the terms through $i$ are positive and the $i$th is at least $\exp(b(E-\beta-i\gamma-C_\eta(2h)^{3/2}))$. It dominates the sum of the later absolute bounds by the choice of $\gamma$.

Schrijver's program maximizes the sum of entries of a positive semidefinite matrix of trace one, zero on edges and entrywise nonnegative. The feasible matrix $M/2^b$ gives $1+\sum_jw_j$. The exponent per bit in natural logs is at least $H(1/2-3\eta)/2-\beta-m\gamma$. First make $\eta$ small, so $\beta\to0$, then make $m$ large, since $m\gamma=O_\eta(\sqrt h)$. This proves the block claim.

## 3. Cliques carrying an assisted code

Let $m=2^d\ge8$ be a fresh parameter, $q=m/4$. On even binary words of length $m$ with first bit zero join pairs at distance $m/2$, forming $A$. The Walsh words $(a\cdot z)_{z\in\mathbb F_2^d}$, with $z=0$ first, form a subgroup of size $m$. Every coset is a clique. In each coset the vectors $v_x=((-1)^{x_j})_j/\sqrt m$ form an orthonormal basis.

In the matrix model of assisted codes the positive semidefinite matrices for each message sum over letters to a common density matrix, and matrices of distinct messages multiply to zero on confusable inputs. For the message indexed by a coset use $v_xv_x^*/m$ on its letters and zero elsewhere. Each sum is $I/m$, and adjacency gives orthogonality. Tensoring gives one message per product clique in $A^{\boxtimes k}$, and any subcollection remains a code on the induced union.

A binary fitting rank bound for $A$ is

$$
r=m^2\sum_{j<q}\binom mj .
$$

Use entries $\binom{u/2-1}{q-1}\bmod2$ at distance $u$, with the generalized binomial at $-1$. The diagonal is one. For positive even $u$, parity is odd precisely when $q\mid u/2$, by the binary digit rule since $q$ is a power of two. The first bit excludes distance $m$, leaving only $m/2$. For each pair of fixed weights the upper argument is $c-|\mathrm{supp}(x)\cap\mathrm{supp}(y)|$ for an integer $c$. By integral finite differences $\binom{c-v}{q-1}$ is an integer combination of $\binom vj$ for $j<q$. Each intersection kernel factors through incidence with $j$-subsets. Summing the ranks over at most $m^2$ weight pairs gives the bound.

## 4. Assembly and size

Take $b=\lfloor\log_2 N\rfloor-1$, $m$ the largest power of two at most $\sqrt b$ and $k=\lfloor(1/2-\delta)b/m\rfloor$. Put

$$
T=(2^{m-2}/m)^k,\qquad L=r^k+1.
$$

Join $B$, the edgeless $S$, and the union of the first $t$ product cliques with all edges induced from $A^{\boxtimes k}$. Make the other vertices of that power universal, and add universal vertices to reach $N$. There is room because $2^b\le N/2$, $|A|^k\le2^{b/2}$ and $\log_2 r=(h_2(1/4)+o(1))m$ by the binomial estimate. Consequently $\log_2 T=(1/2-\delta+o(1))b$ and $\log_2 L=((1/2-\delta)h_2(1/4)+o(1))b$. Choosing $\delta$ small proves both size bounds.

The binary fits of all blocks outside $S$ have rank less than $L$, by tensoring and restriction for the active cliques. Section 1 gives classical uniqueness. The costs of the blocks are at most $t$ by the polynomial bound for $B$, the clique partitions and $L\le t$. Tensoring the witnesses and the codes gives the exact assisted assertions. Increasing $t$ only deletes edges. The join and the nonadjacent letters of $S$ give diameter two.

## 5. Why arbitrary auxiliary graphs cannot distinguish the three bounds

The Lovász program omits entrywise nonnegativity from Schrijver's program. Szegedy's program starts from Lovász's and allows nonpositive entries on edges. We give a direct vector argument related to [Cubitt et al.](https://arxiv.org/abs/1310.7120).

Write $v=|B|$. Average a Schrijver certificate over translations and mix with $D=I/v$ to get a matrix $M$ with objective exactly $t$, possible since $\vartheta'(B)\ge T$. Its diagonal is $1/v$ and each row sum is $t/v$. Take vectors $u_{ix}$ for $1\le i\le t$, $x\in B$, with Gram matrix having diagonal blocks $D$ and all off-diagonal blocks $(M-D)/(t-1)$. It is entrywise nonnegative and positive semidefinite. The constant block direction gives $M$, and its orthogonal complement gives $(tD-M)/(t-1)$, positive semidefinite by the row sum bound. The sums over $x$ are the same unit vector $e$ since their pairwise inner products are one. For different $i$ the cross inner products vanish on confusable $x,y$.

Partition the vertices outside $B$ into at most $t$ cliques by reusing clique indices across joined blocks. For such an input $a$ in clique $i$ put $v_{ax}=u_{ix}$. For $a\in B$ put $v_{ax}=\mathbf1_{a=x}e$. Inner products are nonnegative, each input sums to $e$, and different outputs for one input are orthogonal. Distinguishable inputs have orthogonal vectors on confusable outputs.

For an optimal Gram family $z_{ah}$ on $G_t\boxtimes H$ use on $B\boxtimes H$ the vectors

$$
z'_{xh}=\sum_a v_{ax}\otimes z_{ah}.
$$

The sum of all vectors becomes $e$ tensored with the original sum, preserving the objective. On an output edge, surviving terms have confusable original letters, and equal original letters cannot contribute when the output letters differ. Hence every surviving term comes from an input edge, preserving zeros or nonpositivity. Entrywise nonnegativity is preserved when required. In the trace expansion the diagonal terms give one since $\sum_x\|v_{ax}\|^2=1$. Cross terms vanish for Lovász and Schrijver and are nonpositive for Szegedy. In the latter case the trace stays positive by the positive objective, so normalization can only help. This proves the upper bound. Induced inclusion gives the reverse inequality. Replacing factors successively proves assertion 3.
