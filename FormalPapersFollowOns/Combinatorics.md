# Combinatorial follow-ons from Formal Papers

## Larger closed out-neighborhoods of quasi-kernels

Every finite loopless digraph on $n$ vertices has a quasi-kernel $Q$ with

$$
 |N^+[Q]|\ge 54^{-1/3} n^{2/3}.
$$

Here a quasi-kernel is an independent vertex set that reaches every vertex in at most two directed steps. The bound improves the constant $1/64$ in Spiro's Theorem 1.4, with the same exponent. The starting point is the Chvátal–Lovász reduction used by Rutschmann and checked in Formal Papers. The two published conjectures ask for linear-scale bounds and remain open in the sources reviewed. [Formal Papers notes](https://github.com/google-deepmind/formal-papers-2026/blob/18792c65c1a00793f457747d168fb4eef3dd5513/arxiv/2610.29659/README.md) · [Rutschmann](https://arxiv.org/html/2610.29659v1) · [Spiro](https://arxiv.org/html/2611.22881v1)

**Lifting.** If $I$ is independent and $R$ is a quasi-kernel of $D-N^+[I]$, then $R\cup(I\setminus N^+(R))$ is a quasi-kernel of $D$ whose closed out-neighborhood contains $I\cup N^+_{D-N^+[I]}[R]$. There are no arcs from $I$ to the residual digraph, and discarding the vertices of $I$ directly reached by $R$ gives independence in the other direction. The resulting set reaches $I$ in one step and its out-neighbors within two. Iterating gives two facts. Any quasi-kernel of a residual digraph lifts to one of the original digraph containing it. A quasi-kernel of the final residual digraph can also be lifted so that its closed out-neighborhood contains every independent set selected in the deletion sequence. Taking singleton steps backwards to the empty digraph establishes existence.

**The triangle of residual digraphs.** Write $L$ for the set of vertices belonging to at least one quasi-kernel of $D$, let $\ell=|L|$, and set $r=\max_Q |N^+[Q]\cap L|$. For $D\ne\varnothing$ we have $r\ge1$. The number $a$ of arcs within $L$ is at most $(r-1)\ell$, because any vertex of $L$ occurs in a quasi-kernel and its own closed out-neighborhood within $L$ therefore has size at most $r$.

Put $q=\lfloor\ell/r\rfloor$. For each outer step $1\le i\le q$, start with the current outer residual $D_i$ and make $q+1-i$ inner steps. In inner step $j$ choose an inclusion-maximal quasi-kernel $R_{ij}$ and delete $N^+[R_{ij}]$. All these residuals arise by successive deletions of the closed out-neighborhoods of independent sets from $D$. Lifting shows that every chosen quasi-kernel lies in $L$ and has closed out-neighborhood meeting $L$ in at most $r$ vertices. At each inner step at most $i+j-2$ deletions have preceded it along its current branch, so at least $\ell-(i+j-2)r\ge r$ vertices of $L$ remain. Use the lifting identity within $D_i$ to obtain a quasi-kernel $Q_i$ whose closed out-neighborhood contains all its inner sets $R_{ij}$. Set $D_{i+1}=D_i-N^+_{D_i}[Q_i]$. The $R_{ij}$ are pairwise disjoint within each row by construction and across rows because the outer deletion removes them all.

Every quasi-kernel maximal under inclusion is a maximal independent set, since adding a vertex preserves two-step coverage. Consequently, each surviving eligible vertex outside $N^+[R_{ij}]$ has an arc to a vertex in $R_{ij}$. Counting such arcs, whose head sets are disjoint, gives

$$
 (r-1)\ell\ge a\ge \sum_{s=1}^{q}s(\ell-sr).
$$

For $h=\ell/r=q+x$, $0\le x<1$, the latter sum divided by $r$ is
$$
 \frac{q(q+1)(3h-2q-1)}6
 =\frac{h^3-h+x(1-x)(3q+x+1)}6\ge\frac{h^3-h}6.
$$
It follows that $\ell^2\le6r^3-5r^2\le6r^3$, so $r\ge6^{-1/3}\ell^{2/3}$.

**From eligible vertices to all vertices.** Put $m=\max_Q |N^+[Q]|$. Starting from $D$, repeatedly delete the closed out-neighborhood of a quasi-kernel maximizing coverage among the current eligible vertices. Backward lifting ensures that eligibility in a residual implies previous eligibility, and that each deleted neighborhood has size at most $m$. At a step with $\ell_i>0$ eligible vertices, the number of eligible vertices falls by at least $6^{-1/3}\ell_i^{2/3}$. Concavity of $x^{1/3}$ then shows that $\ell_i^{1/3}$ falls by at least $6^{-1/3}/3$ per step. The process takes at most $3\cdot6^{1/3}\ell^{1/3}$ steps. The deleted neighborhoods partition $V(D)$, and the bound for $r\le m$ gives $\ell\le\sqrt{6}m^{3/2}$. Thus $n\le3\sqrt6\,m^{3/2}$, giving the result. The empty graph satisfies the bound directly.

## Smaller quasi-kernels in source-free digraphs

Every finite loopless source-free digraph on $n$ vertices contains a quasi-kernel of size at most

$$
 n-(1+3\cdot54^{1/3})^{-3/4}n^{3/4}.
$$

The saving coefficient is approximately $0.152$, compared with $1/768$ in Spiro's stated bound. The proof quantifies Spiro's replacement argument using the preceding coverage theorem. [Spiro, Lemma 3.4 and Theorem 1.4](https://arxiv.org/html/2611.22881v1)

Set $c=54^{-1/3}$. For any digraph on $f$ vertices we can cover all vertices by at most $(3/c)f^{1/3}$ closed out-neighborhoods of quasi-kernels. Greedily select a quasi-kernel with closed out-neighborhood of size at least $cx^{2/3}$ when $x$ vertices remain, and delete its neighborhood. The cube root of the remaining order drops by at least $c/3$ per step, and the lifting identity extends each selected quasi-kernel to the original graph. Its closed out-neighborhood then contains the one selected in the residual digraph.

Let $Q$ be a minimum quasi-kernel of a nonempty source-free digraph $D$, put $A=N^+(Q)$ and $F=V(D)\setminus N^+[Q]$, and choose $Q_1\subseteq Q$ with $N^+(Q_1)=A$ and $|Q_1|\le|A|$ by choosing one predecessor for every vertex of $A$. Set $Q_2=Q\setminus Q_1$. Every predecessor of every $v\in Q_2$ lies in $F$. Independence forbids predecessors in $Q$. A predecessor in $A$ would allow $Q\setminus\{v\}$ to reach $v$ within two steps while still keeping the entire open out-neighborhood of $Q$, contradicting minimality. Source-freeness supplies at least one predecessor.

If $R$ is any quasi-kernel of $D[F]$ and $C_R\subseteq Q_2$ consists of vertices reachable from $R$ in at most two steps in $D$, then $|C_R|\le|R|$. Indeed, the set
$$
 R\cup(Q_2\setminus C_R)\cup(Q_1\setminus N^+(R))
$$
is independent and reaches all of $F\cup Q_2$ in two steps and all of $Q_1$ in one. It then reaches $A$ in two steps. Its size is at most $|Q|+|R|-|C_R|$, and minimality gives the claim. Apply the preceding coverage bound to $D[F]$. Since each vertex of $Q_2$ has a predecessor in $F$, the corresponding sets $C_R$ cover $Q_2$. Summing the size estimate $|R|\le|F|$ gives $|Q_2|\le(3/c)|F|^{4/3}$.

Now write $m=n-|Q|=|A|+|F|$. We have $m\ge1$ by source-freeness and independence. Summing the four parts gives
$$
 n\le2|A|+|F|+(3/c)|F|^{4/3}\le m+(3/c)m^{4/3}\le (1+3/c)m^{4/3}.
$$
The middle inequality maximizes the convex function $2m-f+(3/c)f^{4/3}$ on $0\le f\le m$, whose maximum is at $f=m$ because $m\ge1$ and $3/c\ge1$. Rearranging proves the bound. Again, the empty graph is immediate.

## An explicit linear range for Konoike's minimal-matroid question

Let $1\le k<n$, put $m=n-k$, and let $\phi=(1+\sqrt5)/2$. If $m\ge\phi(k-1)$, the Ehrhart polynomial of the $(n-k)$-dilate of the minimal connected matroid base polytope is magic positive. For $n\ge2k+1$, the $m$-index is then exactly $n-k$. This gives an explicit range in which rank grows linearly with $n$, covering every $k\le(n+\phi)/(1+\phi)$ with $n\ge2k+1$. The critical-dilate theorem of Chen, Crigler, Ding, Paquin and Schennach showed eventual positivity for each fixed rank. [Source paper](https://arxiv.org/html/2610.32050v1) · [Formal Papers notes](https://github.com/google-deepmind/formal-papers-2026/blob/18792c65c1a00793f457747d168fb4eef3dd5513/arxiv/2610.32050/README.md)

For a degree-$d$ polynomial $f$, its magic-basis coefficients are the ordinary coefficients of $(1-z)^d f(z/(1-z))$. At the critical dilation $m$, Ferroni's product formula gives the transformed Ehrhart polynomial up to a positive scalar as $A_m(z)B_{k-1}(z)$, where
$$
 A_m(z)=\prod_{j=1}^m(1+(m/j-1)z),\qquad
 B_r(z)=\sum_{i=0}^r c_i(1-z)^{r-i}P_i(z),\quad
 c_i=\binom{m+i-1}{i},\quad P_i(z)=\prod_{j=1}^i(1+(m/j-1)z).
$$
The factor $A_m$ has nonnegative coefficients, including a zero in degree $m$ because its final linear factor is $1$. The second factor satisfies $B_0=1$ and $B_r=(1-z)B_{r-1}+c_rP_r$.

Use the coefficientwise order $\preceq$, and fix $m\ge\phi(k-1)$. The inductive claim for $0\le r\le k-1$ is
$$
 0\preceq B_r\preceq (c_0+\cdots+c_r)P_r.
$$
The base case holds with equality. Suppose the claim holds at $r-1$. Since $P_r=(1+a_r z)P_{r-1}$ with $a_r=m/r-1\ge0$, the upper bound follows from $(1-z)B_{r-1}\preceq B_{r-1}$ and $P_{r-1}\preceq P_r$. The binomial sum satisfies $(c_0+\cdots+c_{r-1})/c_r=r/m$. The assumption $m\ge\phi r$ is equivalent to $a_r\ge r/m$, so $zB_{r-1}\preceq c_ra_r zP_{r-1}\preceq c_rP_r$. The recurrence gives $B_r\succeq B_{r-1}\succeq0$, proving the lower bound and closing the induction. The product with $A_m$ has nonnegative coefficients, which is precisely the asserted magic positivity.

The source's stated lower bound gives equality for $n\ge2k+2$ in this range. At $n=2k+1$, take the subcritical dilation $t=k$ and replace $m/j-1$ by $t/j-1$ in the linear factors above, with $m=k+1$ still used in $c_i$. The transformed first factor has degree $k$ and negative leading coefficient because the $j=k$ factor is $1$, and the remaining slope at $j=k+1$ is negative while all others are positive. The degree-$(k-1)$ coefficient of the transformed second factor is
$$
 (-1)^{k-1}\sum_{i=0}^{k-1}(-1)^i\binom{k+i}{i}\binom{k-1}{i}
 =(-1)^{k-1}\binom{-2}{k-1}=k
$$
by the generalized Vandermonde identity. The product therefore has a negative degree-$(n-2)$ coefficient. Positive dilation of a magic-positive polynomial by a factor $c\ge1$ preserves magic positivity, since $cx+1=(x+1)+(c-1)x$. Thus no dilation factor at most $k$ works at this boundary, and the critical factor $k+1$ is the least one in the stated range.

## Exact compression of binary grid nullspaces

For integers $m,n\ge2$, a binary nullspace grid of dimensions $(m-1)\times(n-1)$ is an array over $\mathbb F_2$ whose entry plus its four orthogonal neighbors vanishes at each position. Entries across the boundary are zero. Let $M$ be the odd part of $\operatorname{lcm}(m,n)$. For each prime $p\mid M$, define
$$
 d_p=\operatorname{ord}_p(2),\quad w_p=v_p(2^{d_p}-1),\quad
 t_p=w_p+v_p\!\left(\operatorname{ord}_{M/p^{v_p(M)}}(2)\right),
$$
with $\operatorname{ord}_1(2)=1$. Form $m',n'$ by reducing the exponent of each odd prime $p$ in $m,n$ to at most $t_p$, keeping both powers of $2$. Then every grid of dimensions $(m-1)\times(n-1)$ is the unique reflection tiling of a grid of dimensions $(m'-1)\times(n'-1)$. This gives an exact size reduction for the whole nullspace, including its dimension. In particular, if $p$ is odd and $w_p=1$, every nullspace grid with both indices powers of $p$ comes from the $(p-1)\times(p-1)$ grid. Any existing nullspace-prime of index $p^a$ then has $a=1$ and is super nullspace-prime. [Klostermeyer, Theorem 1 and prime-power discussion](https://arxiv.org/html/2610.31475v3) · [Formal Papers notes](https://github.com/google-deepmind/formal-papers-2026/blob/18792c65c1a00793f457747d168fb4eef3dd5513/arxiv/2610.31475/README.md)

**Fibonacci polynomial model.** Define $f_0=0,f_1=1,f_{j+1}=xf_j+f_{j-1}$. For a grid of width $n-1$, let $B$ be the tridiagonal matrix with $1$ on the diagonal and first sub- and superdiagonals. Row $i$, with row 0 set to zero and initial row $u$, is $f_i(B)u$. The opposite boundary requires $f_m(B)u=0$. The vectors $B^je_1$, $0\le j<n-1$, form a basis because the $(j+1)$-st coordinate is $1$ and all subsequent coordinates vanish. The characteristic polynomial is $f_n(x+1)$ by tridiagonal determinant expansion. Thus the nullity is $\deg\gcd(f_m(x),f_n(x+1))$, using multiplication by $f_m$ on the cyclic module $\mathbb F_2[x]/(f_n(x+1))$.

For odd $s$ every root $x$ of $f_s$ has the form $\lambda+\lambda^{-1}$ with $\lambda^s=1$ and $\lambda\ne1$. The identity
$$
 (\lambda+\lambda^{-1}) f_s(\lambda+\lambda^{-1})
   =\lambda^s+\lambda^{-s}=(\lambda^s+1)^2/\lambda^s
$$
follows by the recurrence. A nonzero $x$ lifts by solving the quadratic for $\lambda$, and evaluating at $0$ gives $f_s(0)=1$. Each such root $x$ has multiplicity two because the odd-order roots of $\lambda^s+1$ are simple and the derivative of $\lambda+\lambda^{-1}$ is nonzero at $\lambda\ne1$ in characteristic $2$. The same recurrence identity gives $f_{2s}(x)=x f_s(x)^2$, hence $f_{2^e s}(x)=x^{2^e-1}f_s(x)^{2^e}$. Consequently for any common root $x$ there are odd-order roots of unity $\lambda,\mu$ representing $x=\lambda+\lambda^{-1}$ and $x+1=\mu+\mu^{-1}$, with orders dividing the odd parts of $m,n$. For $x=0$ or $x+1=0$, the corresponding representative is $1$.

**Clipping the orders.** Fix $p\mid M$ and write $\lambda=\zeta^a\lambda_0$, $\mu=\zeta^b\mu_0$, where $\lambda_0,\mu_0$ have order prime to $p$, and $\zeta$ has the largest of the two $p$-primary orders $p^k$. Suppose $k>t_p$. The finite-field degree of $\zeta$ over $\mathbb F_2$ is $d_p p^{k-w_p}$, while that of $\zeta^p$ is $d_p p^{k-1-w_p}$. These formulas follow from the binomial valuation $v_p(2^{d_p p^u}-1)=w_p+u$ and the definition of order. The field generated by $\lambda_0,\mu_0$ has degree dividing $\operatorname{ord}_{M/p^{v_p(M)}}(2)$, since both orders divide that prime-to-$p$ part of $M$. Degrees of composita of finite fields are least common multiples. Therefore $\mathbb F_2(\zeta,\lambda_0,\mu_0)$ has degree $p$ over $K=\mathbb F_2(\zeta^p,\lambda_0,\mu_0)$, and $1,\zeta,\ldots,\zeta^{p-1}$ is a basis over $K$.

In this basis, the equality $1+\lambda+\lambda^{-1}+\mu+\mu^{-1}=0$ is impossible. If both $a,b$ are nonzero modulo $p$, the coefficient of $1$ is exactly $1$. If exactly one is nonzero modulo $p$, its two contributions occur at distinct nonzero residues because $p$ is odd, and both coefficients are nonzero. At least one exponent must be nonzero modulo $p$ by definition of $k$. It follows that both orders have $p$-exponent at most $t_p$, for every $p\mid M$.

Every common root of the original polynomials thus remains a common root after simultaneous clipping, and conversely because the clipped odd indices divide the original ones. The powers of $2$ were preserved and every nonzero root of an odd-index Fibonacci polynomial has multiplicity two, so the monic gcd is unchanged with multiplicities. Reflection tiling is an injective linear map between the two nullspaces. Tile in both directions with alternate mirror reflections and zero separator lines. At a separator the adjacent reflected entries cancel, and at other positions the original recurrence applies. The starting block recovers the input. Since the two nullities are equal, injection gives surjection and uniqueness. The ordinary-prime consequence follows because a square grid of higher prime-power index then descends to the proper divisor $p$, while any zero row or column in an index-$p$ grid would give a proper divisor of $p$ by the zero-line periodicity lemma.

## Classification of even self-conjugate binary polynomials

An even polynomial $P\in\mathbb F_2[x]$ satisfies $P(x+1)=P(x)$ exactly when it belongs to $\mathbb F_2[x^4+x^2]$. This supplies the full corrected classification after the source's counterexample to Conjecture 2. It is the characteristic-two instance of a standard translation-invariant polynomial ring. [Klostermeyer, Conjecture 2 and Section 3](https://arxiv.org/html/2610.31475v3)

Let $y=x^2+x$. Every polynomial has a unique expression $A(y)+xB(y)$ by reduction of $x^2$ to $y+x$ and the distinct parities of their leading degrees. Translation by $1$ fixes $y$ and changes the expression by $B(y)$, so invariance forces $B=0$. Evenness is equivalent to $P'=0$. For $P=A(y)$, the derivative is $A'(y)$, so $A$ is a polynomial in $y^2=x^4+x^2$. The converse follows by substitution.
