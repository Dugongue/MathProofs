# Simultaneous failure of algebraic formulas for every hit number

For a square board $B$ of side $N$, let $m_i(B,q)$ count matrices over $\mathbb F_q$ of rank $i$ supported on $B$. Write $M_i=m_i/(q-1)^i$ and let $H_d(B,q)$ be the [Lewis–Morales hit numbers](https://arxiv.org/pdf/1707.08192#page=7).

**Theorem.** For every sufficiently large $N$ there exists one board $B$ of side $N$ for which all of the following functions fail to satisfy any nonzero polynomial relation over $\mathbb Q$ with the field size, even on primes alone.

* Every $H_d(B,q)$ for $0\le d\le N$.
* Every $m_i(B,q)$ and $M_i(B,q)$ for $3\le i\le N$.

The board omits at most a fixed constant number of cells in each row and column, independently of $N$. More precisely, it is the complement of a fixed square board enlarged by a disjoint matching. For every positive integer $L$, every listed function $f$ and every nonzero $P\in\mathbb Q[X,Y]$, there are infinitely many primes $p\equiv1\bmod L$ with $P(p,f(p))\ne0$.

Thus even a finite list of algebraic formulas selected by arbitrary cases cannot suffice, since one could multiply their defining relations. This disproves the expectation of polynomiality on residue classes in the [Chen–Selover preprint, introduction](https://arxiv.org/pdf/2504.09300#page=2). The expectation is separate from their positivity Conjecture 4.1, which concerns coefficients when congruences to polynomials hold.

## 1. A point count and a common sequence of primes

Let $Y(q)$ count affine solutions of $y^2=x^3-x$. For $p\equiv1\bmod4$ there are integers $a,b$ with

$$
Y(p)=p+2a,\qquad a^2+b^2=p.
\tag{1}
$$

Indeed let $\psi$ be a multiplicative character of order four, $\chi=\psi^2$, extending both by zero. In $\sum_x\chi(x^3-x)$ group the terms by $t=x^2$. The sum of $\chi(x)$ over the two roots of a nonzero square is $\psi(t)+\bar\psi(t)$, and both sides vanish for nonsquares and zero. Since $\chi(-1)=1$, we get $Y(p)-p=2\operatorname{Re} J$ where $J=\sum_t\psi(t)\chi(1-t)$ is a Gaussian integer. Its squared norm is $p$. To see this, for a nontrivial character $\eta$ take the Gauss sum $g(\eta)=\sum_x\eta(x)e^{2\pi i x/p}$. In the squared norm set $x=uy$ for $y\ne0$. Summing over $y\ne0$ gives $p-1$ at $u=1$ and $-1$ otherwise, hence $|g(\eta)|^2=p$. Grouping the product $g(\psi)g(\chi)$ by the sum of the two arguments gives $Jg(\psi\chi)$, since the part of sum zero vanishes by nontriviality of $\psi\chi$. This proves (1).

For any nonzero $P\in\mathbb Q[X,Y]$, the primes $p\equiv1\bmod4$ with $P(p,Y(p))=0$ have convergent reciprocal sum. Up to $X$ there are $O(\sqrt X)$ choices for $a$. For each, $P(T,T+2a)$ has boundedly many roots except for finitely many $a$ where it vanishes identically, since $P(T,T+2A)$ is a nonzero polynomial in $T,A$. For each exceptional $a$ the equation $p=a^2+b^2$ leaves $O(\sqrt X)$ possibilities. This gives $O_P(\sqrt X)$ primes in total, proving convergence by dyadic summation.

Enumerate the nonzero rational polynomials in two variables. At step $j$ choose a larger prime congruent to one modulo $4j!$ avoiding the first $j$ relations for $Y$. Such primes exist by the [positive Dirichlet density of this progression](https://math.mit.edu/classes/18.785/2021fa/LectureNotes18.pdf#page=7), which implies divergence of the reciprocal sum. Thus $Y$ eventually avoids each relation and the sequence is eventually one modulo every fixed modulus.

We use a field to keep track of cancellations. Consider all rational polynomial expressions in the sequences $p$, $Y(p)$ and the matrix counts on all finite boards at these primes. There are countably many. Successively pass to infinite subsequences on which each expression either vanishes throughout or is nowhere zero. Taking an increasing diagonal subsequence gives this dichotomy eventually for each expression. The ring of these expressions modulo eventual equality is an integral domain, since two nonzero elements are eventually nonzero. In its fraction field $F$, denote the class of $p$ by $q$ and let $K=\mathbb Q(q)$. The element represented by $Y$ is transcendental over $K$. The elements of $F$ algebraic over $K$ form a subfield $A$, in particular a $K$-vector subspace. Any count outside $A$ has the prime progression property in the theorem, since an eventual polynomial relation on a single such progression would hold along our subsequence.

## 2. Starting in rank three

There is a square board $S$ with $m_3(S)\notin A$. Here are details of a point-line construction. Use labeled projective points and lines over $\mathbb F_q$, imposing selected incidences and nonincidences. Require three points and three lines to have a diagonal evaluation matrix with nonzero diagonal, and a fourth point to be off all three lines. The points form a projective frame and the lines are determined. A unique projectivity sends the frame to

$$
[1:0:0],\quad [0:1:0],\quad O=[0:0:1],\quad U=[1:1:1].
$$

Indeed the first three points determine coordinates up to diagonal scaling and the fourth fixes the ratios. The first two points give horizontal and vertical directions. In the affine chart the horizontal and vertical lines through $U$ yield $E=(1,0)$ and $F_0=(0,1)$ on the axes. The line $EF_0$ gives the direction $(1,-1)$ at infinity.

Represent numbers by points $(a,0)$ on the horizontal axis off the line at infinity. Transfer to $(0,a)$ and back along the direction $(1,-1)$. To add $a,b$, intersect the vertical through $(a,0)$ and horizontal through $(0,b)$ and transfer $(a,b)$ to $(a+b,0)$ along that direction. To multiply, the parallel through $(a,0)$ to the line joining $E$ and $(0,b)$ cuts the vertical axis at $(0,ab)$. Transfer back. Each operation uses joins of distinct points and intersections of distinct lines, specified by their defining incidences. The line from $E$ to $(0,b)$ is never vertical, including when $b=0$. Coincidences among unrelated labels are allowed. Thus $y^2+x=x^3$ can be imposed by these operations and a final incidence of one result with the vertical through the other. Each solution has exactly one extension after fixing the frame.

With $l$ labels in total there are $|\mathrm{PGL}_3(q)|Y(q)$ projective configurations. Taking nonzero vector and covector representatives gives $(q-1)^l$ choices per configuration. Their evaluation matrices have rank exactly three by the diagonal pattern. Conversely a rank-three matrix satisfying the imposed zero and nonzero entries, with no zero row or column, gives such a configuration by rank factorization. Each matrix occurs $|\mathrm{GL}_3(q)|$ times by change of basis. Thus the count is $(q-1)^{l-1}Y(q)$. Inclusion-exclusion for required nonzero entries and for excluded zero rows and columns gives a signed sum of ordinary supported rank-three counts. Padding by zero rows or columns makes each board square. Since $Y\notin A$, some summand is outside $A$.

For every board the counts of ranks zero through two belong to $K$. Rank zero is immediate. For rank one, specify the nonempty supports of the two vectors of an outer product, requiring their Cartesian product to lie on the board. Count nonzero coordinates and divide by $q-1$. For rank two use row vectors and column covectors in a plane, each list spanning. Fix the nonzero labels, with each side nonempty. Associate a line to each nonzero row and its kernel line to each nonzero column. Each forbidden cell between these labels requires equality of lines. Requiring at least two lines on each side is handled by inclusion-exclusion on the two events of being constant on that side. Each term is a power of $q+1$, one factor per equivalence class. Multiply by $q-1$ per nonzero label and divide by $|\mathrm{GL}_2(q)|$ for change of basis. This proves the assertion.

## 3. A fixed square with a nonalgebraic full-rank count

Choose a $K$-linear functional $\phi:F\to K$ vanishing on $A$ and taking $m_3(S)$ to one. This is possible by extending a basis in $F/A$. Applying $\phi$ turns identities linear in the counts into identities of rational functions of the indeterminate $q$. A nonzero output proves the input is outside $A$. In what follows the degree of a nonzero rational function means its numerator degree minus its denominator degree.

Write $[n]!=\prod_{j=1}^n (1-q^j)/(1-q)$ and $G(n,j)$ for the Gaussian binomial, zero if $j>n$. We use [Lewis–Morales, Section 3](https://arxiv.org/pdf/1707.08192#page=7). For a board $D$ of side $r$,

$$
\sum_{d=0}^r H_d(D)t^d
=q^{\binom r2}\sum_{i=0}^r M_i(D)[r-i]!\prod_{j=0}^{i-1}(tq^{-j}-1).
\tag{2}
$$

Also [Theorem 3.9 and Corollary 3.10](https://arxiv.org/pdf/1707.08192#page=10) give

$$
H_{r-d}(\overline D)=q^{dr-|D|} H_d(D),\qquad
H_0(D)=q^{|D|}M_r(\overline D).
\tag{3}
$$

Pad $S$ by empty rows and columns to a square $D$ of side $r$. After applying $\phi$ to the constant term in (2), the first nonzero summand is $i=3$ and all the $\phi(M_i(D))$ are independent of $r$, zero beyond the original size. For sufficiently large $r$ the term $i=3$ has strictly highest degree because $\deg [r-i]!=\binom{r-i}2$. Fix such an $r$ and set $C=\overline D$. By (3),

$$
\phi(m_r(C))\ne0,\qquad \phi(m_3(\overline C))=1.
\tag{4}
$$

For $u\ge0$ adjoin to $C$ a disjoint matching of size $u$, forming $C_u$ of side $N=r+u$. The board for the theorem is $B=\overline{C_u}$. It misses at most $r$ cells in each row or column.

## 4. No exceptional hit indices

Set $b_i=\phi(M_i(C))$ and $b_j(u)=\phi(M_j(C_u))$. Ranks add on the disjoint blocks, so

$$
b_j(u)=\sum_{i=0}^r b_i\binom{u}{j-i},
\tag{5}
$$

with ordinary binomials zero outside their range. By (4), $b_r\ne0$. Multiplying $\phi$ by a common nonzero polynomial if necessary, we may assume the $b_i$ are polynomials of degree at most a fixed $D_0$ and the $a_i=\phi(m_i(C))$ are polynomials as well. The nonvanishing statements in (4) persist, with the value one replaced by the common multiplier.

Up to the common nonzero factor $q^{\binom N2-\binom d2}$, the image under $\phi$ of $H_d(C_u)$ is

$$
\sum_{j=d}^N (-1)^{j-d}\,G(j,d)\big|_{q\mapsto q^{-1}}\,[N-j]!\, b_j(u).
\tag{6}
$$

This follows by expanding the product in (2). The reciprocal Gaussian has degree zero, so the degree of a nonzero term is between $\binom{N-j}2$ and $\binom{N-j}2+D_0$.

Fix $L>D_0+1$. For any fixed $v\ge0$, (5) gives $b_{N-v}(u)$ polynomial in $u$ of degree $v$ over $K$, with leading coefficient $b_r/v!$. Indeed the binomial in its $i$th term is $\binom{u}{v+i-r}$. In particular $b_{N-L}(u)\ne0$ for all sufficiently large $u$. If $d\le N-L$, the first nonzero term of (6) therefore has $j\le N-L$. Its factorial degree exceeds every subsequent factorial degree by at least $L-1>D_0$. Hence (6) is nonzero.

If $d=N-v$ for $0\le v<L$, consider the term with $j=N-w$ for $0\le w\le v$. In the formal expansion at $q=\infty$ the coefficient of each fixed power in

$$
G(N-w,v-w)\big|_{q\mapsto q^{-1}}
=\prod_{i=1}^{v-w}
\frac{1-q^{-(N-v+i)}}{1-q^{-i}}
$$

stabilizes for large $u$. The same is true after multiplication by the fixed $[w]!$. Since $b_{N-w}(u)$ has bounded degree in $q$, each fixed coefficient of the whole term is eventually a polynomial in $u$ of degree at most $w$. Choose a power of $q$ with nonzero coefficient in $[v]!\, b_r$. For this power the $w=v$ term has degree exactly $v$ in $u$, and all other terms have smaller degree. Thus (6) is nonzero for all sufficiently large $u$ also in these finitely many cases. By (3) every hit number of $B$ is outside $A$.

## 5. No exceptional ranks above two

We use the [Delsarte complement identity in Lewis–Morales, Theorem 2.1](https://arxiv.org/pdf/1707.08192#page=6). In a square of side $N$ it is

$$
q^{|T|}m_k(\overline T)=\sum_{j=0}^N K_{N,k}(j)m_j(T),
$$

$$
K_{N,k}(j)=\sum_{s=0}^k
(-1)^{k-s}q^{Ns+\binom{k-s}2}
G(N-s,k-s)G(N-j,s).
\tag{7}
$$

For clarity, sum an additive character of the entrywise pairing against rank $k$ matrices and matrices supported on $T$. Summing over the latter first gives the left hand side, by orthogonality for a nontrivial character. For a fixed matrix of rank $j$ on $T$, first prescribe a $k$-space as the column space of the other matrix. Möbius inversion over its $s$-subspaces uses the weights $(-1)^{k-s}q^{\binom{k-s}2}$ by the finite $q$-binomial theorem. Summing over matrices with columns in the $s$-space gives $q^{Ns}$ if that space is orthogonal to the fixed column space and zero otherwise. Counting the $s$-spaces and their $k$-dimensional extensions gives (7).

Applying $\phi$ with $T=C_u$, the expression to prove nonzero is

$$
\sum_{i=0}^r\sum_{h=0}^{u}
a_i\binom uh(q-1)^h K_{N,k}(i+h).
\tag{8}
$$

### Large ranks

Write $\delta(j)=\deg K_{N,k}(j)$. The degree of the summand of (7) increases by $N-j-s$ from $s$ to $s+1$ up to $s=\min(k,N-j)$, by $\deg G(n,m)=m(n-m)$. The maximum is unique. It follows that

$$
\delta(j)-\delta(j+1)=\min(k,N-j),\qquad 0\le j<N,
$$

by summing the positive increments from the common degree at $s=0$. Let $i_0$ be the first index with $a_{i_0}\ne0$, which exists by (4). For $k$ larger than a fixed bound, and $N$ sufficiently large, $\min(k,N-i_0)$ exceeds $1+\max_i\deg a_i$ over nonzero coefficients. For any other nonzero term with $j=i+h>i_0$, the degree drop in the kernel is at least

$$
\min(k,N-i_0)+(j-i_0-1).
$$

Since $h\le j-i_0$, the term $(i_0,0)$ has strictly highest degree in (8). This treats all large ranks uniformly.

### Each remaining fixed rank $k\ge3$

Set $W_\ell=\sum_i a_i q^{-\ell i}$. At least one of $W_0,W_1,W_2,W_3$ is nonzero. Indeed at $N=r,k=3$ the kernel (7) is polynomial of degree at most three in $q^{-j}$ over $K$. If all four moments vanished, applying $\phi$ with $T=C$ would contradict (4).

For fixed $k$ express the kernel in terms of $X=q^N$ and $Z=q^{-j}$ as

$$
K_{N,k}(j)=\sum_{\ell=0}^k R_\ell(X)Z^\ell,\qquad
R_\ell\in K[X],\qquad \deg_X R_\ell=k+\ell.
\tag{9}
$$

To verify the degree, the two Gaussian factors in (7) are

$$
\prod_{i=0}^{k-s-1}\frac{Xq^{-s-i}-1}{q^{k-s-i}-1},
\qquad
\prod_{i=0}^{s-1}\frac{XZq^{-i}-1}{q^{s-i}-1}.
$$

For $s\ge\ell$, the $Z^\ell$ term, including the factor $X^s$, has highest $X$-degree $k+\ell$. At every real $q>1$ its leading coefficient has sign $(-1)^{k-s}(-1)^{s-\ell}=(-1)^{k-\ell}$. Thus those leading coefficients do not cancel.

By (9) and the ordinary binomial theorem, (8) equals

$$
\sum_{\ell=0}^k R_\ell(q^N)\, W_\ell
\big(1+(q-1)q^{-\ell}\big)^u.
$$

Here $W_0=0$, because $\sum_i m_i(C)=q^{|C|}$ and $\phi$ vanishes on $K$. For $\ell\ge1$ the last factor has degree zero in $q$, even when raised to the power $u$. Each nonzero term therefore has degree $(k+\ell)N+O(1)$ for all sufficiently large $N$, since the leading term in $X$ of the fixed polynomial $R_\ell$ then dominates. The greatest $\ell$ with $W_\ell\ne0$ exists and contributes the unique highest degree. This proves nonvanishing for every remaining fixed rank. Taking the maximum of the finitely many thresholds proves the theorem simultaneously in all indices.

