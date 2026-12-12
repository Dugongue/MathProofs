# A mixed exterior flattening and a finite-field corank law

Let $k=\mathbb F_q$ be fixed and write $T\in X\otimes Z\otimes Y$ with natural changes $(g,h,f)$ in that order. Use the dimensions
$$
 \dim X=n,\qquad \dim Z=a=(n+2)s,\qquad
 \dim Y=m=\binom{n+1}2 s,\qquad n\ge3 .
 \tag{1}
$$
The ratio is $m/a=(n-1)/2+1/(n+2)$. Thus the first exterior and symmetric tests on the $X$ mode in [Orientation](Orientation.md) are both nonsquare. We construct a square test using an additional trace equation on simultaneous exterior products.

## 1. Independent uniform entries

Set $v=q-1$ and assume
$$
        v\mid\binom{n+1}2,\qquad n\equiv-1\pmod v,\qquad (s,v)=1 .
 \tag{2}
$$
For example $n\equiv-1\bmod 2v$ suffices for the two conditions on $n$. Put
$$
            d=(n+2)\binom n2,\qquad s\ge d^2\log^2(n+1).
$$
All three dimensions may grow faster than the logarithm of the input size.

**Theorem.** There is a deterministic, always correct reduction of special-linear TI to **one ordinary TI decision over $k$** for (1)–(2). With independent uniform entries of the source and an arbitrary target, even one chosen after seeing the source, the expected construction time and expected output size are polynomial in the dense input length. A constant number of decisions gives the full set of simultaneous determinant triples. One can instead impose a polynomial worst-case cutoff and decline with probability at most $q^{-\Omega(\log^2(n+1))}$. Arbitrary basis changes are allowed.

The construction uses a square matrix of size $md$ linear in the entries. Without (2) the following probability statement still holds. Its corank has total variation distance at most
$$
                         q^{-\Omega(s/d^2)}
 \tag{3}
$$
from that of a completely independent uniform $md$-by-$md$ matrix. In particular, the probability of invertibility tends to $\prod_{i\ge1}(1-q^{-i})$ at fixed $q$ as $n$ grows. The entries in our matrix have extensive dependencies. The general estimate behind (3) applies to rectangular blow-ups of any strictly expanding tuple with scalar endomorphisms.

These are sufficient formats for [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). For context on independent entries and general linear comparisons see [Li, Li, Qiao, Tao and Wang, Section 1.3](https://arxiv.org/pdf/2604.00591#page=8). For related flattening and blow-up questions see [Kothari, Moitra and Wein, §2](https://arxiv.org/pdf/2411.14344#page=11) and [Iwamasa on noncommutative rank](https://arxiv.org/abs/2611.31963). The use of the same index in every copy of a multiplication map is related to the discussion of shared indices in [OpenAI, *Arithmetic tensor geometry*, Section 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf). We work by a subspace count over the finite field. The result does not cover equal-sided large cubes or unrestricted worst-case formats.

## 2. The matrix and its character

Write
$$
      N=\binom{n+1}2,\qquad P=\binom n2,\qquad B=(S^2X)^* .
$$
Thus $B$ consists of symmetric bilinear forms, also in characteristic two. For $u\in X,\ \beta\in B$ use the contraction $u\otimes\beta\mapsto\beta(u,-)$ and form
$$
     E=\ker(X\otimes B\to X^*),\qquad
     F=\bigwedge^2 X\otimes B.
$$
Contraction is onto, so $\dim E=n(N-1)=(n+2)P=d$ and $\dim F=NP=e$. Define
$$
 \mu_x:E\longrightarrow F,\qquad
          \sum_j u_j\otimes\beta_j\longmapsto
                  \sum_j(x\wedge u_j)\otimes\beta_j.
$$
The desired map
$$
 L_T:E\otimes Y^*\longrightarrow F\otimes Z,\qquad
 L_{x\otimes z\otimes y}(w\otimes\lambda)=\mu_x(w)\otimes z\,\lambda(y)
 \tag{4}
$$
is square since $md=ae$. We apply the original exterior map in parallel on $B$ and restrict its domain to the kernel of the trace equations. The full unrestricted domain would have $nm$ excess dimensions.

For $T'=(g\otimes h\otimes f)T$, the comparison on the source of (4) is $E(g)\otimes f^{-t}$ and on its target it is $F(g)\otimes h$. Write $p,b,c$ for the three determinants in order. The relative determinant, target divided by source, is
$$
                    \chi(p,b,c)=p^{md/n} b^e c^d .
 \tag{5}
$$
Indeed $F$ has central weight zero and $E$ has weight $-1$. On a diagonal matrix the determinant exponents of the $n$ entries are equal by permutation symmetry, and upper transvections act with determinant one, giving $\det F(g)=1,\ \det E(g)=p^{-d/n}$. This also follows from the contraction exact sequence.

Under (2), $m,e$ are multiples of $v$ and $d=n(N-1)\equiv1\bmod v$, so $\chi=c$. Also $n,a$ are units modulo $v$. The scalar changes $(\alpha I,\beta I,(\alpha\beta)^{-1}I)$ stabilize every tensor and realize every triple $(p,b,1)$. Thus it suffices to prescribe (5).

## 3. Strict expansion including in characteristic two

For $U\le E$ write $XU$ for the span of all $\mu_x(U)$. We prove over $\bar k$ that $XE=F$ and
$$
                  \dim XU>\frac ed\dim U\qquad(0<U<E).
 \tag{6}
$$
We also prove that the simultaneous endomorphisms $R:E\to E,\ S:F\to F$ with $\mu_xR=S\mu_x$ are just scalar pairs.

For a covector $l$ write $l^2=l\otimes l$. The vectors $u\otimes l^2$ with $l(u)=0$ span $E$. Indeed a functional killing them corresponds to a polynomial linear in $u$ and homogeneous quadratic in $l$ vanishing whenever $l(u)=0$. If its coefficient vector in the $u$ variables is $Q(l)$ then $Q(l)$ is proportional to $l$ pointwise. The polynomial identities $l_iQ_j=l_jQ_i$ show by divisibility that $Q_i=l_i L(l)$ for a common linear form $L$. Hence the annihilator has dimension $n$. Here and below the pure squares span $B$, since expanding $(l+l')^2$ supplies the off-diagonal symmetric basis tensors in every characteristic. For each $l\ne0$ we have $X\wedge\ker l=\bigwedge^2 X$, proving $XE=F$.

An endomorphism $R$ preserves each $\ker\mu_u$, which for nonzero $u$ consists of $u\otimes\beta$ with $\beta(u,-)=0$. For fixed nonzero $l$ it follows that
$$
               R(u\otimes l^2)=u\otimes\beta_l\quad(u\in\ker l)
$$
for one $\beta_l$, by linearity using sums of independent $u$'s. Its radical contains $\ker l$, so it is proportional to $l^2$. The proportionality factor is common to all $l$. Indeed for two independent covectors choose a nonzero $u$ annihilated by both and vary the covector on their projective line. The corresponding nonzero tensors are eigenvectors of $R$. An irreducible line cannot be covered by finitely many proper closed inverse images of eigenspaces. Thus $R$ and then $S$ are scalar.

It suffices to prove (6) on nonzero proper subspaces invariant under the algebraic group $\mathrm{GL}(X)$. In fact the defect $(e/d)\dim U-\dim XU$ is supermodular. A positive maximum has a unique largest maximizing subspace, hence an invariant one. If the maximum is zero, sums and intersections of zero-defect spaces have zero defect. Take a minimal nonzero such space. The sum of its group translates is invariant and has zero defect. If this sum is all of $E$, add translates successively until spanning, keeping only those enlarging the sum. Each such addition is direct by minimality applied to the intersection. The images under $X$ then also sum directly by the dimension equalities. More than one summand would give a nonscalar simultaneous endomorphism pair by projection.

For the invariant subspace calculation take a basis $e_i$ with dual $l_i$, and put $b_{ij}=l_i\otimes l_j+l_j\otimes l_i$ for distinct indices. An invariant subspace splits into the weight spaces for the diagonal torus, meaning it contains each separate weight component of its elements. There are only three kinds of components.

* A term $e_i\otimes l_j^2$ with $i\ne j$ generates all of $E$ under the group, by the pure-square spanning argument.
* A term $e_i\otimes b_{jk}$ with three distinct indices generates the preceding kind in odd characteristic, by replacing $l_j$ by $l_j+l_k$ while fixing $e_i$ and $l_k$.
* A component of weight $-l_k$ in additive weight notation, meaning the inverse of the $k$th diagonal entry, is a vector
  $$
      c_k e_k\otimes l_k^2+\sum_{i\ne k}c_i e_i\otimes b_{ik},
                    \qquad \sum_i c_i=0 .
   \tag{7}
  $$
  Replacing $e_k$ by $e_k+t e_j$ with the dual change $l_j\mapsto l_j-tl_k$ gives coefficient $t(c_k-2c_j)$ at $e_j\otimes l_k^2$. Also a shear $e_i\mapsto e_i+t e_j$ for $i,j$ distinct from each other and from $k$ gives coefficient $t(c_i-c_j)$ at $e_j\otimes b_{ik}$.

Suppose first that a nonzero proper invariant space contains no component with three distinct indices. Then (7) requires all $c_i$ for $i\ne k$ to agree and $c_k$ to be twice their common value. By permutations it is precisely the subspace of maps
$$
          (y,z)\longmapsto l(y)z+l(z)y,\qquad l\in X^*,
$$
which can occur only when $n+1$ vanishes in the field. It has dimension $n$. Applying $X$ gives the image of the map on $\operatorname{End}(X)$ sending $M$ to
$$
            (y,z)\longmapsto My\wedge z+Mz\wedge y .
$$
The kernel consists of scalars. Indeed evaluation on distinct basis vectors forces the off-diagonal entries to vanish by using a third index, then all diagonal entries agree. Thus the image has dimension $n^2-1>ne/d$.

The remaining case is characteristic two and at least one component with three distinct indices. A proper invariant space contains no term of the first kind, hence $c_k=0$ in (7). It therefore lies in
$$
                W=E\cap(X\otimes\operatorname{Alt}(X)),
$$
where $\operatorname{Alt}(X)$ denotes alternating bilinear forms. In fact it equals $W$. By permutation all distinct-index terms occur. Applying $e_i\mapsto e_i+t e_j$ to $e_i\otimes b_{jk}$ and taking the inverse-$k$ weight component gives $t(e_j\otimes b_{jk}-e_i\otimes b_{ik})$. These differences span the remaining trace-zero components.

Now $\dim W=n(P-1)$, and $XW$ has dimension at least $P^2-1$. Indeed in $\bigwedge^2 X\otimes\operatorname{Alt}(X)$ every basis tensor except the matching pairs $(e_j\wedge e_k)\otimes b_{jk}$ is already obtained from a distinct-index term. Wedging the displayed differences with $e_k$ supplies differences between matching pairs sharing an index. The graph on pairs joined when they intersect is connected. Hence
$$
             \frac{\dim XW}{\dim W}\ \ge\ \frac{P+1}n
                    >\frac{PN}{n(N-1)}=\frac ed.
$$
This completes the proof of (6).

## 4. A corank law for rectangular blow-ups

This section applies to any tuple $\mu_x:E\to F$ linear in $x\in X$ over $k$ satisfying (6), $XE=F$ and the scalar endomorphism condition over $k$. Let $d=\dim E$, $e=\dim F$, and choose $m,a$ with $md=ae$. Write $u$ for the denominator of $e/d$ in lowest terms and put $w=a/u$. Thus $w$ is an integer, and $m\ge w$. Take independent uniform entries of $T$ in (4), and let $t$ be the corank. Equivalently, form the sum of the coefficient matrices $\mu_{e_i}$ tensored with independent uniform $a$-by-$m$ matrices.

For $w/d^2$ sufficiently large at fixed $q$, set
$$
                    L=\left\lfloor\frac{\sqrt w}{4d}\right\rfloor .
$$
We show total variation distance at most $q^{-\Omega(L^2)}$ from the independent square matrix law, together with a uniform moment bound up to order $L$. In (1) we have $e/d=N/(n+2)$ so $w\ge s$.

### 4.1. Subspaces of parallel copies

On $\ell$ copies use $\mu_x\otimes I_\ell$ and the same notation $XU$. For $U\le E\otimes k^\ell$,
$$
         \delta(U)=\dim XU-\frac ed\dim U\ \ge\ 0,\qquad
         \delta(U)=0\ \Longleftrightarrow\ U=E\otimes W
                  \text{ for some }W\le k^\ell .
 \tag{8}
$$
Induct on $\ell$. Project onto all but the last copy and intersect with the last copy. The product image projects onto the product of the projection and contains the product of the intersection in its kernel. Thus the two smaller defects add to at most $\delta(U)$. For equality at zero the intersection is full or zero by (6), and the projection is $E\otimes W_0$ by induction. The full-intersection case is immediate. Otherwise $U$ is a graph over $E\otimes W_0$ and its product image is also a graph over $F\otimes W_0$ by dimension. On each basis vector of $W_0$ the two graph maps form a simultaneous endomorphism pair. Hence they are scalar on that copy, proving (8).

### 4.2. Moments

Write $G_{\ell j}$ for the number of $j$-subspaces of $k^\ell$. For $1\le\ell\le L$ we claim
$$
 \left|\mathbb E q^{\ell t}-\sum_{j=0}^\ell G_{\ell j}\right|
                          \le q^{-w/2}
 \tag{9}
$$
for sufficiently large $w/d^2$. Indeed an ordered $\ell$-tuple of kernel vectors is an array $S:Y\to E\otimes k^\ell$ whose coordinate projections satisfy (4). For fixed $S$ of image $U$, the random equations for each output coordinate in $Z$ range uniformly over $XU$, independently between coordinates. The probability is $q^{-a\dim XU}$. There are at most $q^{m\dim U}$ choices of $S$ with that image. Thus the contribution per $U$ is bounded by $q^{-a\delta(U)}$.

Positive defects are at least $1/u$, so their total contribution is at most $q^{d^2\ell^2-w}$, by counting subspaces as column spans of square matrices. For $U=E\otimes W$ with $\dim W=j$ the exact contribution, by counting surjections, is
$$
                       \prod_{i=0}^{dj-1}(1-q^{i-m}).
$$
Since $d\ell\le\sqrt w/4$ and $m\ge w$, the deviations of these products from one sum to at most $q^{\ell^2+d\ell-m}/(q-1)$. This proves (9). In particular $\mathbb E q^{\ell t}$ is bounded in terms of $q,\ell$ for each fixed $\ell$ in range. For the corank $t_0$ of an independent uniform $md$-by-$md$ matrix, (9) follows by the same count with a single scalar coefficient, giving products with $j,md$ in place of $dj,m$.

### 4.3. Inverting the moments

Let
$$
                 M_j(t)=\mathbb E G_{tj},\qquad
                 U_j(t)=|\mathrm{GL}_j(k)| M_j(t)
$$
with the convention $G_{tj}=0$ for $t<j$. The second quantity counts expected injections into the kernel. Classifying maps out of $k^\ell$ by their kernels gives
$$
    \mathbb E q^{\ell t}=\sum_{j=0}^\ell G_{\ell j}U_j(t),\qquad
    U_j(t)=\sum_{i=0}^j(-1)^{j-i}q^{\binom{j-i}2}G_{ji}\mathbb E q^{it}.
$$
The inverse follows by counting nested subspaces and using
$\sum_i(-1)^i q^{\binom i2}G_{hi}=\prod_{a=0}^{h-1}(1-q^a)$.
This identity follows by induction from the Gaussian binomial recurrence. Since $G_{ji}\le C_q q^{i(j-i)}$ with $C_q=\prod_{a\ge1}(1-q^{-a})^{-1}$, (9) implies for $j\le L$
$$
             |U_j(t)-U_j(t_0)|\le q^{-w/3},
             \qquad U_j(t)\le2.
$$
Here $U_j(t_0)\le1$ directly by counting injections and $L^2\le w/16$.

For $0\le h<L$ approximate $\Pr(t=h)$ by
$$
                \sum_{j=h}^{L-1}
                     (-1)^{j-h}q^{\binom{j-h}2}G_{jh} M_j(t).
 \tag{10}
$$
The absolute error is at most $q^{\binom{L-h}2}G_{Lh}M_L(t)$. In fact for a fixed realization $t\ge L$, use $G_{tj}G_{jh}=G_{th}G_{t-h,j-h}$ and the partial sum identity
$$
        \sum_{i=0}^l(-1)^i q^{\binom i2}G_{zi}
             =(-1)^l q^{\binom{l+1}2}G_{z-1,l}
                        \quad(0\le l<z),
$$
again by the recurrence. The right side in absolute value is at most $q^{\binom{l+1}2}G_{z,l+1}$. Realizations below $L$ are exact by full inversion.

Each absolute coefficient at $j$ in (10) is at most $C_q q^{j^2/2}$, while $|\mathrm{GL}_j(k)|\ge C_q^{-1}q^{j^2}$. Consequently the difference of the truncated answers for $t,t_0$ is $O_q(q^{-w/3})$, and both truncation errors are $O_q(q^{-L^2/2})$. The two tails at $L$ are bounded by $M_L(t),M_L(t_0)$ respectively. Summing proves the total variation assertion. In particular (3) holds.

## 5. The ordinary TI endpoint

We give the details to make explicit how the characteristic-two spaces and the singular matrices are handled. Compute $K_T=\ker L_T$ and $C_T=\operatorname{coker}L_T$, and likewise at the target. A dimension mismatch gives a fixed negative ordinary instance. Otherwise write $t$ for the common dimension of these four spaces.

Fix bases of $K_T,C_T$. Extend the first by a list $J$ to a basis of the domain of $L_T$. In the codomain use the images of $J$ followed by lifts of the second basis. Let $\tau_T$ be the determinant of this codomain basis in standard coordinates divided by the determinant of the domain basis. Use the same conventions at $T'$. For a comparison denote by $\kappa,\gamma$ its two induced determinants on $K_T,C_T$. Then
$$
                     \chi=\frac{\tau_{T'}}{\tau_T}\frac{\gamma}{\kappa}.
$$
Indeed the two complementary blocks for the coimage and image have the same matrix in these bases.

As in [Orientation, Section 3](Orientation.md), name spaces, linear arrows, bilinear maps and marked vectors in addition to the original tensor. Use a marked scalar line, ordinary duality pairings, tensor products and exterior multiplication. Realize $B$ directly by the inclusion of the subspace of symmetric bilinear forms in the tensor square of $X^*$ and $E$ by its inclusion in $X\otimes B$. This needs no division by two. Include (4), the inclusions of the kernels and the projections onto the cokernels. The operations force the induced maps uniquely by spanning, inclusion or quotient.

For $t>0$ build the exterior powers through degree $t$ of the kernel and cokernel using exterior multiplication by a single vector at a time. For a desired character value $\xi$, join the two top lines from kernel to cokernel by the map of scalar one at the source and scalar $\xi\tau_T/\tau_{T'}$ at the target, using the chosen volume coordinates. The equation for this last map is exactly $\chi=\xi$. When $t=0$ check $\tau_{T'}/\tau_T=\xi$ directly and keep the original comparison if it holds, returning a fixed negative instance otherwise.

The exterior powers have total dimension $2^{t+1}$. They may be packed into a direct sum with degree projectors indexed by a fixed coordinate space, its basis pinned by a starting vector and a forward shift. The resulting constant number of tensors of order at most three compiles by [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4) into one ordinary TI comparison over $k$. The construction costs $2^{O(t)}\operatorname{poly}(n,s)$ time and size. Taking $\xi=1$ proves the desired reduction by (5) and the scalar corrections. Trying all $\xi\in k^\times$ gives the full joint set.

For large $s/d^2$, choose a fixed integer $\ell$ such that $q^{\ell t}$ dominates the exponential cost. Equation (9) gives the expected polynomial bound. The remaining bounded values of $s/d^2$ under our hypothesis bound both $n$ and $s$. For a polynomial cutoff take $t\le C\log(n+1)$ for a fixed sufficiently large $C$. The independent-matrix tail at $j$ is $O_q(q^{-j^2})$ by the expected number of $j$-subspaces in its kernel, and (3) controls the difference. This proves the claimed decline bound.

The method uses the trace condition before taking any large determinant. It supplies an ordinary decision endpoint for the formats (1)–(2) with the stated average cost, without an algorithm for matching a hidden basis or an assumption that an unstructured linear inverse exists on cubes.
