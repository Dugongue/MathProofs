# Hit numbers of disjoint Ferrers boards

Let a board $B$ be contained in an $N$ by $N$ square. Assume that, after row and column permutations, it is a disjoint union of Ferrers boards $B_i$, each in its own square of side $N_i$, where $\sum_i N_i\le N$. The squares have pairwise disjoint row sets and pairwise disjoint column sets. The Ferrers condition means the row supports within each component are nested. Empty rows and columns are allowed. In particular the size assumption holds whenever the total number of occupied rows plus the total number of occupied columns is at most $N$.

**Theorem.** Under these hypotheses every Lewis–Morales hit number $H_j(B,q)$ belongs to $\mathbb N[q-1]$, where $\mathbb N$ includes zero. For the complementary board the values are nonnegative at prime powers, and the same coefficientwise conclusion holds if $|B_i|\le\binom{N_i}2$ for each $i$. If there are at most two components, then the reduced full-rank count for matrices zero on $B$ belongs to $\mathbb N[q]$.

This proves [Lewis and Morales, Conjecture 6.3 and Question 6.7](https://arxiv.org/pdf/1707.08192#page=23) in the indicated classes. For Question 6.7 one can take arbitrary skew sums of $3412$-avoiding permutations. Indeed their coinversion diagrams split into the indicated disjoint squares, and each component is Ferrers after permutations as recalled in [the discussion of Question 6.5](https://arxiv.org/pdf/1707.08192#page=23). Since there are at most $\binom{N_i}2$ coinversions within each block, the complementary-board statement applies as well.

The full-rank result gives a case of [Conjecture 6.9](https://arxiv.org/pdf/1707.08192#page=24) without a sparsity restriction on the cells. For example it includes skew sums of two permutations each avoiding both $123$ and $3412$. Each block may give a dense Ferrers diagram. The proof uses the identity for hit numbers together with finite differences in the size of the ambient square.

## Normalization

Write $[u]=(1-q^u)/(1-q)$, $[u]!=\prod_{i=1}^u[i]$, and let $G(u,v)$ be the Gaussian binomial coefficient counting $v$-subspaces of a space of dimension $u$, zero outside $0\le v\le u$. Let $M_i(B)$ count matrices of rank $i$ supported on $B$ over $\mathbb F_q$, divided by $(q-1)^i$. These counts ignore padding by empty rows or columns. Define

$$
Q_i(t)=\prod_{j=0}^{i-1}(tq^{-j}-1),
\qquad
P(B,N,a;t)=\sum_i M_i(B)Q_i(t)\frac{[N-i]!}{[N-a]!},
\tag{1}
$$

where $a$ is the number of designated rows, possibly including empty rows, and $a\le N$. By [the defining identity in Section 3](https://arxiv.org/pdf/1707.08192#page=7),

$$
H_j(B,q)=q^{\binom N2}[N-a]!\,[t^j]P(B,N,a;t).
\tag{2}
$$

We show that the coefficients of $P$ are sums of terms $q^e(q-1)^f$ with nonnegative integer multiplicities, $e\in\mathbb Z$ and $f\ge0$. We will keep track of the possible negative powers of $q$. For two components the constant coefficient in $t$ will be a polynomial in $q$ with nonnegative coefficients.

## Subspaces of kernels

Consider a Ferrers board with $a$ rows. For fixed $d$,

$$
G(a-i,d)M_i(B)=\sum_J q^{e_J} M_i(B_J),
\tag{3}
$$

where $B_J$ has $a-d$ rows obtained by deleting $d$ rows of $B$, the indices $J$ run over the $d$-element subsets of rows, and $e_J$ are nonnegative integers independent of $i$.

Indeed, count a matrix together with a $d$-dimensional subspace of its left kernel. Order rows by decreasing supports. The reduced echelon form for that subspace has pivot columns $J$, with $e_J$ freely chosen entries. A pivot row of the matrix must be a specified linear combination of later nonpivot rows. This always respects its support and preserves rank. Each choice of the remaining matrix gives one extension. This proves (3), and transposition gives the right-kernel version.

We need a version of (3) for disjoint unions, and also with the extra factor $q^{h(a-i)}$ for any integer $h\ge0$. For each $\ell\ge0$ there is an identity

$$
q^{h(a-i)}G(a-i,\ell)M_i(B)
=\sum_D c_D M_i(B_D),
\tag{4}
$$

where $B_D$ is obtained by deleting a total of $d_D\ge\ell$ rows across the components and $c_D\in\mathbb N[q-1]$ is independent of $i$. For a single Ferrers board with $h=0$, (3) gives $d_D=\ell$ and $c_D\in\mathbb N[q]$.

Here are details for (4). For any $s\ge0$, write

$$
q^{hs}G(s,\ell)=\sum_{d\ge\ell} c(d,h,\ell)G(s,d).
$$

On the left one chooses an $\ell$-space and a map from an $h$-space to the ambient $s$-space. Group the pairs by the span of that subspace and the image. Inside a given $d$-space the count is

$$
c(d,h,\ell)=G(d,\ell)q^{h\ell}\prod_{i=0}^{d-\ell-1}(q^h-q^i)
$$

for $d-\ell\le h$, and zero otherwise. The product counts surjections to the quotient, with $q^{h\ell}$ choices of lift. Each coefficient belongs to $\mathbb N[q-1]$.

For a direct sum of spaces of dimensions $s_1,s_2$ we have

$$
G(s_1+s_2,d)=
\sum_{u+v=d}G(s_1,u)G(s_2,v)q^{v(s_1-u)}.
$$

Indeed one specifies the intersection with the first space, the projection to the second and a map from that projection into the first space modulo the intersection. The factor $q^{v(s_1-u)}G(s_1,u)$ also expands in $G(s_1,w)$ for $w\ge u$ with coefficients in $\mathbb N[q-1]$. In the preceding count take maps directly to the quotient by the $u$-space, so the coefficients are $G(w,u)\prod_{i=0}^{w-u-1}(q^v-q^i)$ when $w-u\le v$, and zero otherwise. Iterating, $G(\sum s_j,d)$ expands into products $\prod_j G(s_j,w_j)$ with $\sum_j w_j\ge d$ and nonnegative coefficients in $q-1$.

For disjoint boards each matrix rank is the sum of its component ranks $i_j$. Thus $M_i$ is the convolution of the $M_{i_j}$. Apply the expansions with $s_j=a_j-i_j$ and then (3) to each component. This proves (4) simultaneously for all $i$. All these counting identities extend from prime powers to polynomial or rational identities by the infinitude of the set of prime powers.

## One Ferrers board

For a single Ferrers board we show $P(B,N,a;t)\in\mathbb N[q,t]$, including the normalization by $[N-a]!$. Take a row of maximal length $L$ and write $C$ for the remaining board. Given a rank $i$ matrix on $C$, the new row has $q^i$ choices preserving rank and $q^L-q^i$ increasing rank. In (1) its two contributions, after extracting $M_i(C)Q_i(t)[N-1-i]!/[N-a]!$, have sum

$$
q^i[N-i]+[L-i]\,(t-q^i)=q^L[N-L]+t[L-i].
$$

Hence the term with $q^L[N-L]$ gives that factor times $P(C,N-1,a-1;t)$, and is omitted when $L=N$. For the term with $t[L-i]$, apply the right-kernel form of (3) on the $L$ columns, with $d=1$. The result is $t$ times a nonnegative combination in $q$ of polynomials $P(C',N-1,a-1;t)$ where one column was deleted. If $L=0$ this term vanishes. Induction from $a=0$, when $P=1$, proves the assertion.

## Differences in the ambient dimension

Let $E$ increase an integer argument by one, and set $D_\ell=\prod_{j=0}^{\ell-1}(E-q^j)$, with $D_0=1$. The Newton identity

$$
E^u=\sum_{\ell=0}^u G(u,\ell)D_\ell
\tag{5}
$$

follows by induction from $ED_\ell=D_{\ell+1}+q^\ell D_\ell$ and the Gaussian recurrence. For $F_v(s)=[s+v]!/[s]!$ one has

$$
D_\ell F_v(s)=q^{\ell(s+\ell)}[\ell]!\,G(v,\ell)
\frac{[s+v]!}{[s+\ell]!}.
\tag{6}
$$

Indeed $F_v(s+1)-F_v(s)=q^{s+1}[v]F_{v-1}(s+1)$ for $v>0$, and the difference is zero for $v=0$. Applying $E-q^\ell$ to the right side of (6) uses this same difference at $s+\ell$, giving the next identity.

For a Ferrers board $C$ with $b$ rows in side $M$, apply (6) to $P(C,M,b;t)$ as a function of $M$, with $s=M-b$ and $v=b-i$ in its rank $i$ term. Then (3) gives

$$
D_\ell P(C,M,b;t)=
q^{\ell(s+\ell)}[\ell]!
\sum_J q^{e_J} P(C_J,M,b-\ell;t).
\tag{7}
$$

This is zero when $\ell>b$. In particular every coefficient in $t$ on the left belongs to $\mathbb N[q]$.

## Combining components

Suppose $B$ has $a$ rows and is already a union of components. Adjoin a single Ferrers board $C$ of $b$ rows in a separate square. Use the variable $N$ for the new ambient size, including both parts. By the square allocation assumption, $M=N-a$ is large enough for $C$ and $N-b$ is large enough for all the squares of $B$. Put $s=N-a-b$.

Ranks add, and $Q_{i+j}(t)=Q_i(t)Q_j(tq^{-i})$. Thus

$$
P(B\sqcup C,N,a+b;t)=
\sum_i M_i(B)Q_i(t)
\frac{[N-b-i]!}{[s]!}
P(C,N-i,b;tq^{-i}).
\tag{8}
$$

Expand the last factor by (5), starting from $M=N-a$ and taking $u=a-i$ shifts. Write
$A_{\ell,h}=[t^h]D_\ell P(C,M,b;t)$, in $\mathbb N[q]$ by (7). This gives the factors $G(a-i,\ell)t^h q^{-ih}A_{\ell,h}$. Rewrite $q^{-ih}=q^{-ah}q^{h(a-i)}$ and apply (4) to $B$, with the row deletions and coefficients there depending on $\ell,h$. Summing the remaining rank terms using (1) gives the identity

$$
P(B\sqcup C,N,a+b;t)=
\sum_{\ell,h,D}
q^{-ah}t^h A_{\ell,h} c_D
\frac{[s+d_D]!}{[s]!}
P(B_D,N-b,a-d_D;t).
\tag{9}
$$

The factorial ratio is a product of $q$-integers. Deleting rows preserves the square allocations of the remaining components.

Write $a_i$ for the designated row count of component $i$. Induction in (9) shows that $P$ is a sum of monomials $q^e(q-1)^ft^j$ with nonnegative integer multiplicities, $f\ge0$, and

$$
e\ \ge\ -\sum_{i<k} a_i a_k.
$$

Indeed the one-component statement was proved above, the new loss $ah$ is at most $ab$, and deletions can only reduce the old bound on the loss. In (2) this loss is covered by $\binom N2$ since $\sum_i a_i\le N$. Each remaining nonnegative power of $q$ is nonnegative in $q-1$.

For the complementary board use [Lewis and Morales, Theorem 3.9](https://arxiv.org/pdf/1707.08192#page=10),

$$
H_{N-j}(\overline B,q)=q^{jN-|B|} H_j(B,q).
$$

This proves nonnegativity of values at prime powers unconditionally in the stated class. If $|B_i|\le\binom{N_i}2$ for all $i$, then

$$
|B|+\sum_{i<k}a_i a_k
\le \sum_i\binom{N_i}2+\sum_{i<k}N_iN_k
\le \binom N2.
$$

Hence even after reciprocity all the powers of $q$ can be taken nonnegative, as needed for coefficientwise positivity in $q-1$.

Finally, for two components, the constant term in $t$ in (9) uses only $h=0$. In that case (4) for a single Ferrers board is (3), so all the factors belong to $\mathbb N[q]$. By [Corollary 3.10 of Lewis and Morales](https://arxiv.org/pdf/1707.08192#page=11), the reduced full-rank count for matrices zero on $B$ is $q^{-|B|} H_0(B,q)$. This is a Laurent polynomial with nonnegative coefficients. It has no negative powers because its values are integers for every prime power by the free action of independent row scalings on invertible matrices. Indeed the part with negative powers would be strictly between zero and one for all sufficiently large prime powers if nonempty. This proves the full-rank assertion. The argument leaves general skew forbidden boards in Conjecture 6.9 outside its scope.

## Which boards in this family have nonnegative coefficients in $q$?

For [Lewis and Morales, Question 6.5](https://arxiv.org/pdf/1707.08192#page=23), the answer within the disjoint Ferrers family is exact. All the hit numbers of $B$ have nonnegative coefficients in $q$ if and only if there is at most one nonempty component. The same equivalence holds for $\overline B$. Consequently, among skew sums of $3412$-avoiding permutations, at most one summand may contain an increasing pair.

Indeed the one-component result follows from (1)–(2) and the Ferrers induction, since the complement of a Ferrers board is Ferrers up to reordering. The empty board is included. For necessity, suppose there are $k\ge2$ nonempty components. In a single component, write the nonempty row lengths as $\lambda_1\ge\cdots\ge\lambda_u>0$ with nested supports. Its reduced rank-one count is

$$
\sum_{i=1}^u q^{i-1}[\lambda_i].
$$

To see this, take $i$ to be the last nonzero row. It can be any nonzero vector on its support, and the preceding rows are arbitrary multiples. Division by $q-1$ gives the formula. Rank one on a direct sum requires rank one on exactly one component and rank zero elsewhere, so $M_1(B)$ has constant coefficient $k$.

At $t=q$ every $Q_i(t)$ for $i\ge2$ vanishes. Hence

$$
\sum_{j=0}^N H_j(B,q)q^j
=q^{\binom N2}[N-1]!\big([N]+(q-1)M_1(B)\big).
$$

The coefficient at degree $\binom N2$ is $1-k<0$. At least one hit number therefore has a negative coefficient. Reciprocity transfers that coefficient to the complementary board, since it shifts degrees by a monomial. For the permutation statement a block has a nonempty coinversion diagram precisely when it contains an increasing pair.

The same test also detects some connected examples. Suppose the nonempty rows consist of $r$ copies of a set $S$ and $s$ copies of an incomparable set $T$, with $r,s>0$ and $c=|S\cap T|<r+s$. Write $u=|S|$ and $v=|T|$. In the outer-product representation of a rank-one matrix, distinguish whether the nonzero rows meet only the first group, only the second, or both. Accounting for scalar ambiguity and rank normalization gives

$$
(q-1)^2M_1(B)=
(q^r-1)(q^u-1)+(q^s-1)(q^v-1)
+(q^r-1)(q^s-1)(q^c-1).
$$

Thus

$$
(1-q)\big([N]+(q-1)M_1(B)\big)=
-q^c+q^u+q^v+q^{r+s}+q^{r+c}+q^{s+c}
-q^{r+u}-q^{s+v}-q^{r+s+c}-q^N.
$$

Every exponent other than the first exceeds $c$, since $c<\min(u,v,r+s)$ and $N\ge r+s$. The lowest nonzero coefficient on the right is negative, and the factor $1-q$ has constant term one. The specialization at $t=q$ again forces a negative coefficient, also for the complementary board. Both hit polynomials are indeed polynomial in $q$. Put the $S$ rows first and order the occupied columns in the three groups $T\setminus S$, $S\cap T$, $S\setminus T$. If the northwest, southwest and southeast corners of a rectangle belong to the board, then so does its northeast corner. This is immediate within one row type. Across the two types the left column is in $S\cap T$, so any later occupied column in the lower row still belongs to $S$. Thus the board has the NE property, giving polynomial reduced rank counts for the board and its complement by [Lewis and Morales, Theorem 4.1 and Corollary 4.2](https://arxiv.org/pdf/1707.08192#page=13). Equations (1)–(2) then give the assertion, as $q^{\binom N2}$ clears every denominator in $Q_i$.
