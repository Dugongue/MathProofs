# Common zeros and maximal zero boxes of two random trilinear forms

Fix a prime power $q$. Let $A,B$ be independent uniform trilinear forms on three copies of $V=\mathbb F_q^n$. Write $Q=q^n$, $M=(Q-1)/(q-1)$ and $N=M^3$. Let $Z$ count common zeros on the product of the three projective spaces over the field. A zero box of side $k$ is a triple of $k$-dimensional vector subspaces, one per factor, on whose product both forms vanish identically. Let $X_k$ count these and let $K$ be the largest side, allowing zero.

## Joint law

Put

$$
p=q^{-2},\quad G=\frac{Z-Np}{\sqrt{Np(1-p)}},\quad
s=\frac{\sqrt{9+24n}-3}{4},\quad
\lambda=\prod_{j\ge1}(1-q^{-j})^{-3}.
$$

As $n$ grows, $G$ converges to a standard normal. Along nonintegral values of $s$ we have $K=\lfloor s\rfloor$ with probability tending to one. Along integral values $k=s$,

$$
(G,X_k,K-k)\ \Longrightarrow\ (H,P,-\mathbf1_{\{P=0\}}),
$$

where $H$ is standard normal and $P$ is independent Poisson of mean $\lambda$. Thus even conditioning on the existence of a critical box leaves the limiting standardized point count unchanged.

The proof uses the codimension of simultaneous restrictions, a viewpoint illustrated by OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q* (December 19, 2026), ?1.3, Example 1.4. The finite-field argument below is self-contained apart from standard probability results.

## Restrictions and the threshold

Identify a box with the tensor subspace $U_1\otimes U_2\otimes U_3$. Conditional on both forms killing a subspace $S$ of the tensor product, the chance they kill another subspace $W$ is

$$
q^{-2(\dim W-\dim(W\cap S))}.
$$

Each form is uniform on the dual of the quotient. A basis of the image of $W$ gives independent constraints. Distinct projective pure tensors give pairwise independent evaluations before conditioning, proving the centering and variance in $G$.

Write $D=3(n-k)-2k^2$. Counting ordered bases gives

$$
\mu_k=\mathbb E X_k=\binom{n}{k}_q^3 q^{-2k^3},\qquad
\binom{n}{k}_q=q^{k(n-k)}\prod_{j=1}^k\frac{1-q^{j-1-n}}{1-q^{-j}}.
$$

Thus $\mu_k\asymp_q q^{kD}$ and at $D=0$ it tends to $\lambda$. A negative $D$ excludes side $k$ with high probability as $k$ grows.

Call a list of boxes direct if their subspaces sum directly in each factor. Fix a direct list of length $t$, with spaces $U_{ij}$ in factor $i$ and box $j$, and let $S$ be the sum of its tensor subspaces. For a uniformly sampled box $W$ write $r_{ij}=\dim(W_i\cap U_{ij})$. Then

$$
\dim(W\cap S)=\sum_{j=1}^t r_{1j}r_{2j}r_{3j}.
$$

Indeed project onto block $j$ in a factor other than $i$, killing the other blocks. The isolated summand still has its $i$-th support in $W_i$, for each $i$. Intersecting the three support conditions gives precisely the tensor product of the intersections, by adapted bases. The reverse inclusion is immediate.

For fixed $t$ the probability of a specified array is at most

$$
C_{q,t} q^{-\sum_{ij}r_{ij}(n-2k+r_{ij})}.
$$

Choose the intersection spaces inside each block using the displayed subspace count. Their sum in factor $i$ has dimension $R_i=\sum_j r_{ij}$, and the chance of containing it is $\binom{n-R_i}{k-R_i}_q/\binom{n}{k}_q\ll_q q^{-R_i(n-k)}$ for feasible arrays. Multiplication gives the bound.

After weighting by $q^{2\dim(W\cap S)}$, each column $(a,b,c)$ contributes an exponent at most

$$
-\frac D3(a+b+c)
-\left(\frac{2k}3-1\right)\big[a(k-a)+b(k-b)+c(k-c)\big].
$$

Indeed $3abc\le k(ab+bc+ca)\le k(a^2+b^2+c^2)$. When $D\ge0$, an interior entry costs at least $(2k/3-1)(k-1)$ in the exponent. A column mixing only endpoints $0,k$ costs at least $k(n-k)$ by the original formula. A full column costs $kD$. There are at most $(k+1)^{3t}$ arrays.

For $D\ge1$ and $t=1$ the weighted sum over nonzero arrays is therefore $o(1)$ as $k$ grows. The full weighted expectation equals $\mathbb E X_k^2/\mu_k^2$ by conditioning on the first box. Hence the relative variance tends to zero. Applying the two bounds at adjacent integers around $s$ proves the off-critical claim and confines $K$ to $k-1,k$ at criticality, since every smaller side occurs inside a larger box.

## Critical configurations

Suppose $D=0$. Condition on a fixed direct list of $t$ zero boxes. The expected number of distinct new zero boxes that spoil directness is $o(1)$ uniformly for fixed $t$. Indeed multiply the weighted probabilities above by $\mu_k$. Full columns repeat an old box and all other nonzero arrays contribute $o(1)$. For the zero array there is no weight gain. Failure of directness requires meeting a fixed sum of dimension $tk$ in some factor, of probability $O_q(q^{(t+1)k-n})$ by counting lines. Thus the expected number of direct extensions tends to $\lambda$.

Let $Y_t$ count ordered direct zero lists of length $t$, with $Y_0=1$. Iteration gives $\mathbb E Y_t\to\lambda^t$. Write $B_m$ for existence of a nondirect list of at most $m$ distinct zero boxes. Even conditional on our fixed list, its probability is $o(1)$ for fixed $m,t$. Append the new members of a witnessing list, omitting repeats of fixed boxes. There must be a first failure of directness, since directness passes to sublists. At each of at most $m$ steps the expected number of good prefixes is bounded by iteration, and each admits $o(1)$ expected bad extensions. Consequently $\mathbb E[Y_t\mathbf1_{B_m}]=o(1)$ by summing over fixed lists. This avoids any assumption about the number of additional boxes on exceptional events.

## Gaussian fluctuations under conditioning

More generally condition both forms to vanish on any $S\subseteq L_1\otimes L_2\otimes L_3$ with $\dim L_i=d=o(n)$. This covers the preceding lists with $d=tk$, and no conditioning with $d=0$. We prove the same Gaussian limit uniformly.

Points with at least two factors inside the respective $L_i$ number $O(Qq^{2d})=o(\sqrt N)$. Points with exactly one inside number $O(Q^2q^d)=o(N)$ and have pairwise independent uniform evaluations. Indeed each pure tensor survives modulo $S$. For two such points, at least one coordinate is outside for both. Projecting that coordinate modulo its $L_i$ kills $S$, so proportionality modulo $S$ forces the other two projective coordinates to agree. One of these is also outside, and projecting it forces the remaining coordinate to agree. Thus the centered contribution of these points divided by $\sqrt N$ tends to zero in mean square.

For points outside in every factor choose fixed representatives $x,y,z$. The centered indicator on evaluation values $v\in\mathbb F_q^2$ is

$$
f(v)=p\sum_{\ell\in\mathbb F_q^2\setminus\{0\}}\psi(\ell\cdot v)
$$

for a nontrivial additive character $\psi$, by orthogonality. In the moment of order $h$ a term survives precisely when

$$
\sum_{i=1}^h x_i\otimes y_i\otimes z_i\otimes\ell_i
\ \in S\otimes\mathbb F_q^2.
$$

Indeed averaging over the two annihilators gives zero unless both coefficient tensors belong to $S$, and one otherwise.

Project all three factors modulo the $L_i$. Denote the resulting column matrices by $X,Y,Z'$ with ranks $a,b,c$. The projected sum vanishes. Over an infinite extension contract the last two factors by a functional nonzero on every $\bar z_i\otimes\ell_i$, possible by avoiding finitely many hyperplanes. This gives $X D_0 Y^\top=0$ for an invertible diagonal $D_0$. Hence $a+b\le h$, and likewise for the other pairs. Thus $a+b+c\le3h/2$.

For fixed ranks there are $O_{q,h}(Q^{a+b+c}q^{3dh})$ choices, by selecting basis columns in the quotients, coefficients for the others, and lifts. After division by $N^{h/2}$ all strict inequalities contribute $o(1)$ since the gap is at least one half.

Equality forces $h=2r$ and $a=b=c=r$. Now $\operatorname{row}(X)D_0$ is the whole left kernel of $Y^\top$. For a second contraction giving $D_1$, the row space of $X$ is therefore invariant under $D_1D_0^{-1}$. Choose the second functional so its ratios to the first separate the projective classes of $\bar z_i\otimes\ell_i$, again avoiding finitely many hyperplanes. Polynomial interpolation in the diagonal matrix projects onto each class, preserving the row space. Thus the equation $X D_0 Y^\top=0$ holds separately on each class. No singleton is possible. Rank $c=r$ requires at least $r$ classes, so each is a pair. Within each pair the projected first and second factors are also proportional by the two-term matrix equation. The projected representatives of different pairs are independent in each factor.

These pairs lift to identical original projective points. Project only the second and third factors in the original relation, killing $S$. Independence across pairs isolates each pair and forces proportionality of the original first factors. Cycling gives the other two. With fixed representatives the two frequencies must then be opposite.

For each pairing the number of point assignments with independent projected representatives across pairs in every factor is $N^r(1+o(1))$. At each choice only a subspace of dimension at most $d+r$ is excluded in each factor. Each assignment contributes $[p^2(q^2-1)]^r=[p(1-p)]^r$ after summing frequencies. The pairing is unique for these assignments. Consequently the normalized moments tend to zero for odd orders and to $(2r-1)!!$ for even orders. The normal law is moment determinate, proving the conditional assertion.

Without conditioning the same count gives moment errors $O_{q,h}(Q^{-1/2})$ for odd orders and $O_{q,h}(Q^{-1})$ for even orders, since the even rank gap is integral. The odd rate is attained at order three. Indeed

$$
\mathbb E (Z-Np)^3=Np(1-p)(1-2p)+3N(M-1)(q-1)p^2(1-p).
$$

Besides identical triples only distinct collinear triples contribute, with joint zero probability $p^2$. A line through two pure points contains a third pure point precisely when just one coordinate differs. Otherwise flattening across a differing coordinate gives matrix rank two for every combination with both coefficients nonzero. This gives three choices of coordinate, $M-1$ second points and $q-1$ third points per initial point.

## Combining the laws

Let $F$ be the standard normal distribution function. Uniform conditional convergence gives $\mathbb E[Y_t\mathbf1_{\{G\le u\}}]\to\lambda^t F(u)$ for every fixed $u,t$. For fixed $m$ replace $X_k$ by $T_m$ equal to zero on $B_m$ and unchanged elsewhere. For $1\le t\le m$ its falling factorial equals $Y_t$ off $B_m$ and vanishes on it. Hence the same limits hold with the falling factorial in place of $Y_t$, also trivially for order zero.

For fixed $j\le m$, truncated inclusion-exclusion bounds $\Pr(G\le u,T_m=j)$ above for even $m-j$ and below for odd $m-j$ by

$$
\sum_{t=j}^m\frac{(-1)^{t-j}}{j!(t-j)!}
\mathbb E\left[\mathbf1_{\{G\le u\}}(T_m)_t\right].
$$

This follows by multiplying the alternating binomial bounds for zero remaining objects by $\binom{T_m}{j}$ when $T_m\ge j$. The replacement changes the probability by $o(1)$ for fixed $m$. Taking the limit in $n$ first and then sending $m$ to infinity through both parities gives $F(u)e^{-\lambda}\lambda^j/j!$. These masses exhaust the normal marginal, proving joint convergence and the assertion for the largest side.

