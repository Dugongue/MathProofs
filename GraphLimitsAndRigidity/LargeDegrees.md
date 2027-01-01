# Hadamard powers at large degree and large girth

For a finite simple graph $G$, let $\mathrm{CE}(G)$ be the infimum of $s\ge0$ such that all entrywise powers $p>s$ preserve positive semidefiniteness on entrywise nonnegative positive semidefinite matrices supported on the diagonal and edges. Write $F_o(D)$ and $F_g(D)$ for the limits, as $h\to\infty$, of the suprema of $\mathrm{CE}(G)$ over graphs of maximum degree at most $D$ and respectively odd girth or ordinary girth at least $h$.

We answer the first question of [Yiheng Fang, §7](https://hexagonmath.org/pdf/2701.00076v1) and prove equality in the second for every sufficiently large fixed $D$. Our argument uses Fang's tree estimates and two-layer examples. The main changes are a quadratic majorant touching at both edge weights, a shift of the layer eigenvalue to the positivity boundary, and a uniform estimate on the derivative of the powered matrix.

**Theorem.** Put $L=\log D$, $B=4\log 2$, using natural logarithms. For all sufficiently large integers $D$,

$$
F_g(D)=F_o(D)=p_D+O(D^{-1}),\qquad
\lim_{D\to\infty}\left(\frac{B}{2-F_o(D)}-L+\log L\right)=\log B-1.
$$

The equality between the two limits is exact. The scalar prescription below defines $p_D$. Its error is smaller than every fixed inverse power of $L$.

## 1. A two-point extremum

Work uniformly at $p=2-\eta$, where

$$
\eta=\frac B{L-\log L+C},\qquad -10\le C\le40 .
$$

Write $p_-,p_+$ for the endpoints in increasing order. For $0<R<1$ set

$$
k=\frac{DR}{1+R},\quad d=\frac D{1+R},\quad
a=\frac1{2\sqrt{DR}},\quad b=Ra.
$$

Then $ka=db$ and $ka^2+db^2=1/4$. Maximize

$$
M=M_D(p)=\max_{0<R<1}(ka^p-db^p)
=D^{\eta/2}2^{-p}\max_{0<R<1}\frac{R^{\eta/2}-R^{p/2}}{1+R}.
$$

The logarithmic derivative of the last quotient with respect to $\log R$ vanishes precisely at

$$
\frac\eta2=\frac R{1+R}+\frac{(p-1)R^{p-1}}{1-R^{p-1}}.
$$

The right side increases from zero to infinity, so this specifies the unique maximum. In particular $R\sim\eta/4$ (substitute $R=u\eta$ for fixed $u>0$ and use monotonicity). Implicit differentiation gives $dR/dp=O(1)$ since the partial derivative in $R$ is bounded below and $R^{p-1}|\log R|=o(1)$.

At this optimizer put

$$
c=\frac{p(a^{p-1}-b^{p-1})}{2(a+b)},\qquad
t=\frac{p(a^{p-1}b+ab^{p-1})}{a+b},\qquad
\delta=(p-1)b^p+cb^2.
$$

**Scalar bound.** For every $w\ge0$,

$$
|w^p-tw|\le cw^2+\delta,\qquad c/4+D\delta=M.
$$

Indeed $f(w)=w^p-tw-cw^2$ and $j(w)=tw-w^p-cw^2$ have stationary points at $a$ and $b$, respectively. With $c,t$ held fixed, differentiate $kf(a)+dj(b)+c/4=ka^p-db^p$ in $R$ at the optimizer. This gives $f(a)=j(b)=\delta>0$. The latter is the maximum of the strictly concave $j$. Since $f'$ is strictly concave, starts negative and tends to minus infinity, $a$ must be the unique interior maximum of $f$. Its value exceeds $f(0)$. This proves both assertions.

Directly from these formulas,

$$
c=4+O(1/L),\qquad t\sim 4\sqrt B/\sqrt{DL},\qquad
\delta\sim B/(2DL).
$$

Indeed $a^{-\eta}=4(1+O(1/L))$, $b^{-\eta}\to4$ and $b^2\sim B/(16DL)$. Expanding the exact objective gives

$$
\begin{aligned}
\log M&=\tfrac\eta2(L+\log R)-p\log2+\log(1-R^{p-1})-\log(1+R)\\
&=\frac B{2L}(\log B-1-C)+o(1/L).
\end{aligned}
$$

Here $\log R=\log(B/4)-\log L+o(1)$ and the last two terms together are $-2R+o(1/L)$. Differentiating at fixed maximizing $R$ gives $(\log M)'=-L/2+O(\log L)$ by stationarity. Also $t'=O(Lt)$ by $R'=O(1)$ and the displayed positive formula for $t$. Thus

$$
M_D(p_D)+t(p_D)=1
$$

has a unique root in this window for large $D$, with derivative of the left side asymptotic to $-L/2$ throughout. In particular its parameter $C$ tends to $\log B-1$.

## 2. Tree bounds and row estimates

After removing zero diagonal rows, a positive diagonal congruence normalizes the matrix to $I+W$, with $W$ zero on the diagonal and $0\le w_{ij}\le1$. Congruence commutes with taking powers if the same power is taken on the scaling factors. Discard zero edges. We may assume positive definiteness by first shrinking $W$ by a factor tending to one.

For odd girth greater than $2H+1$ use [Fang, Lemma 2.1](https://hexagonmath.org/pdf/2701.00076v1#page=2). On oriented edges there are $r_{ij},u_{ij}>0$ such that, with $s_i=\sum_j r_{ij}<1$, $m_i=\max_j r_{ij}$ and $A_{ij}=r_{ij}u_{ij}$,

$$
1-s_i+r_{ij}\le u_{ij}\le\min(1,1-s_i+r_{ij}+1/H),\qquad
w_{ij}^2\le r_{ji}u_{ij}\le r_{ji},\qquad
w_{ij}^2\le\sqrt{A_{ij}A_{ji}}.
$$

If $m_i>1/2$ then $u_{ij}\le3\sqrt{1-m_i}$ off the maximizing edge. Take empty maxima as zero. We use $H\ge D$. Call a row active when $1/4\le s_i\le3/4$ and $m_i\le1/100$.

Here is the row principle. For diagonal entries $d_i$ and symmetric off-diagonal entries $v_{ij}$ choose directed budgets $b_{ij}\ge0$ with $|v_{ij}|\le\sqrt{b_{ij}b_{ji}}$. The matrix dominates the diagonal with entries $d_i-\sum_j b_{ij}$ by the weighted square inequality on each edge.

Put $q=p/2$, $M_0=1-10^{-6}$. In inactive rows give the edge with $r_{ij}=m_i>M_0$ budget $m_i^q$ and call this orientation exceptional. Use $(1+\epsilon)A_{ij}^q$ elsewhere, with a sufficiently small **fixed** $\epsilon>0$. The inactive row sums are at most one, with a fixed positive gap when $m_i\le M_0$. We include the estimates because the gap will be used again.

* If $m_i=1-v>M_0$, all nonexceptional budgets together sum to at most $30v^{1.35}$ by concavity, $q\ge0.9$, $D^{1-q}\to4$, and the off-maximum bound on $u$. This is less than $0.3v$, whereas $m_i^q\le1-qv$.
* Otherwise split $s=x+y$ according as $r>1/L$ or $r\le1/L$. Before multiplying by $1+\epsilon$, the row sum is bounded by
$$
L^{1-q}x(1-s+\min(x,M_0)+1/H)^q+
D^{1-q}[y(1-s+1/L+1/H)]^q .
$$
Its uniform limit as a function of $x,y$ is $x(1-s+\min(x,M_0))+4y(1-s)$. This is bounded by $4y(1-y)+(1-5y)x$. For $y<1/5$ the latter is at most $(1-y)^2$, with the limiting expression itself just $M_0$ at $(1,0)$. For $y\ge1/5$ equality to one requires $(0,1/2)$. Inactivity puts us in the compact region $s\le1/4$ or $s\ge3/4$ or $x\ge1/100$, excluding that point. This proves the fixed gap for suitably small $\epsilon$.

## 3. Upper estimate with the linear term retained

Let $T$ be diagonal with $\sqrt t$ on active vertices and zero elsewhere. Apply the row principle to $(I+W)^{\circ p}-T(I+W)T$. Keep the inactive budgets above. At active rows take $b_{ij}=\delta+\gamma(r_{ij})A_{ij}$, where for a sufficiently large absolute constant $K$,

$$
\gamma(r)=
\begin{cases}
c & r\le KL/D,\\
c-1/L & KL/D<r\le D^{-1/2},\\
5/2 & r>D^{-1/2}.
\end{cases}
$$

In such a row $A_{ij}\ge r_{ij}/4$ and $\sum_j A_{ij}\le1/4+1/H+\sum_j r_{ij}^2$. The first range contributes at most $KL/D$ to the square sum. In the middle range $cr^2\le r/(4L)$, and in the last $cr^2\le(c-5/2)r/4$. Thus $\sum b_{ij}\le M+O(L/D)$.

Between active rows, if both coefficients equal $c$, Cauchy–Schwarz gives $\sqrt{b_{ij}b_{ji}}\ge\delta+c\sqrt{A_{ij}A_{ji}}$, covering both signs by Section 1. Write $w=w_{ij}$. If a coefficient was reduced, a negative difference requires $w\le t^{1/(p-1)}\le t$, so its magnitude is at most $t^2$. The budget product has square root at least $\sqrt{(KL/(2D))\delta}\gg t^2$. For the positive side orient so $r_{ij}$ is larger. Interpolating the two tree bounds gives

$$
w^p\le\sqrt{A_{ij}A_{ji}}
\left(\frac{r_{ji}}{A_{ij}A_{ji}}\right)^{1-q}
\le\sqrt{A_{ij}A_{ji}}(16/r_{ij})^{1-q}.
$$

In the last range the factor is at most $(16\sqrt D)^{1-q}\to2$. In the middle it is at most $(16D/(KL))^{1-q}\le c-1/L$. Indeed its logarithm is $\log4+\frac{B}{2}(\log(16/K)-C)/(L-\log L+C)$, so a fixed large $K$ works uniformly.

At an active end, $(1+\epsilon)b_{ij}\ge A_{ij}^q$. In the last range $A_{ij}^{q-1}\le(4\sqrt D)^{1-q}\to2$. In the first two ranges use $(DL^2)^{1-q}\to4$ for $A_{ij}\ge1/(DL^2)$, and $A_{ij}^q=o(\delta)$ below it. Thus a nonexceptional inactive end supplies the required factor by $w^{2p}\le(A_{ij}A_{ji})^q$. For an exceptional inactive end $j$, use $w^{2p}\le r_{ij}^{2q}\le(1/100)^{2q-1}r_{ij}$, while $b_{ij}\ge r_{ij}/2$ and $b_{ji}>0.99$. Two inactive ends are immediate.

Consequently $M+t\le1-K_1L/D$ suffices for positivity with an absolute $K_1$. Powers above the window are covered by [Fang, Proposition 3.1](https://hexagonmath.org/pdf/2701.00076v1#page=3). This proves $F_o(D)\le p_D+O(1/D)$.

## 4. Lifts and the lower estimate

By [Bordenave and Collins, Theorem 2](https://arxiv.org/pdf/1801.00876#page=5), a fixed finite weighted undirected multigraph admits covers of arbitrarily large girth on which the adjacency restricted to the orthogonal complement of fiber constants has norm at most the norm on the universal covering forest plus any prescribed positive tolerance. Use an independent uniform permutation for each edge and its inverse for the reverse, taking both orientations for each loop. The coefficient matrices are weighted matrix units and their adjoints. The free-group operator decomposes into copies of covering trees since a reduced path reads a reduced word.

Here the spectral event has probability tending to one, while excluding cycles of lengths below any fixed $h$ has probability bounded away from zero. Indeed, count unoriented simple cycles including loops and double edges in the permutation lift of size $N$. There are finitely many projected patterns of length below $h$, cyclically nonbacktracking, taken up to rotations and reversal with directed edge labels. For each pattern of length $\ell$, injectively assigning fiber labels at each base vertex gives asymptotically $N^\ell$ choices divided by the pattern symmetry order. The permutation constraints have probability $\prod_e 1/(N)_{m_e}\sim N^{-\ell}$, using falling factorials and edge multiplicities. Reducedness and distinct lifted vertices make these constraints consistent. In each fixed factorial moment, vertex-disjoint tuples give the corresponding power of the limiting mean. Any overlap of distinct cycles has more edges than vertices in the overlapping component, giving $O(N^{-1})$ in total by the same counting. Inconsistent constraints contribute zero. The Poisson limit follows by factorial moments.

Round the optimizer $k$ to a nearest integer of the same parity as $D$, and set $d=D-k$. On two vertices put $k$ parallel edges of weight $a'$ between them and $d/2$ loops of weight $b'$ at each, where

$$
a'=\frac1D+\sqrt{\frac d{kD}}\sqrt{1/4-2/D},\qquad
b'=-\frac1D+\sqrt{\frac k{dD}}\sqrt{1/4-2/D}.
$$

Both are positive for large $D$. Then $ka'-db'=1$ and $k(a')^2+d(b')^2=1/4-1/D$. The least base eigenvalue is $-1$. The tree adjacency has norm at most $2\sqrt{1/4-1/D}<1$ by orienting away from roots and applying Cauchy–Schwarz to the parent and child factors of the edge sum. Hence the covers can be chosen simple with $I+W\succeq0$. Opposite signs on the two fibers yield a negative powered eigenvalue if $k(a')^p-d(b')^p>1$.

This difference is $M+t+O(L/D)$. First use centered weights $a_0,b_0$ from Section 1 at the rounded ratio $k/d$. Both counts and both weights have changed by relative $O(L/D)$, giving objective $M+O(L/D)$. The common rescaling by $\sqrt{1-8/D}$ costs $O(1/D)$. Taylor expansion in the shifts $\pm1/D$ has remainder $O(1/D)$ since both weights stay comparable to their centered values and their powers $p-2$ are bounded. The linear increment before rescaling is

$$
\frac pD(ka_0^{p-1}+db_0^{p-1})=t(1+O(L/D)),
$$

by Section 1, and the rescaling changes it by relative $O(1/D)$. Thus $M+t\ge1+K_2L/D$ gives examples for every girth for some fixed $K_2$. The slope estimate gives $p_D-O(1/D)\le F_g(D)\le F_o(D)\le p_D+O(1/D)$ and the asserted logarithmic limit.

## 5. A uniform derivative estimate

Fix a sufficiently large $D$. Merely approximating the least eigenvalue by lifts would leave open the possibility that negative eigenvalues tend to zero. Write

$$
h_i=1-\max_j w_{ij},\qquad P(s)=I+W^{\circ s}.
$$

There is an absolute $\rho>0$ such that throughout the window, for odd girth greater than $2D+1$,

$$
P(p)+L^{-1}P'(p)\succeq \rho\,\mathrm{diag}(h_i).
\tag{1}
$$

Derivatives at zero entries are zero. For an edge of weight $w$ which is not a maximum at either end,

$$
w\le 2\sqrt{h_i h_j}.
\tag{2}
$$

Indeed choose maximizing neighbors $i',j'$ distinct from the opposite endpoints. Triangle-freeness gives four distinct vertices with no chords $ij'$ or $ji'$. In the Gram representation subtract the projection onto $i'$ from $i$ and onto $j'$ from $j$. The residual inner product is $w+w_{ii'}w_{jj'}w_{i'j'}\ge w$, and the squared norms are at most $2h_i,2h_j$. For $w\le1/2$ the bound holds also if it is a maximum at one or both ends, by omitting those projections since then $1\le 2h$ there.

Put $g(w)=w^p(1+\log w/L)$. Discard for now the edges $w<D^{-2}$. By (2) their total absolute contribution on vectors $z$ is bounded by

$$
2D\sup_{0<w<D^{-2}} w^{p-1}|1+\log w/L|\ \sum_i h_i z_i^2
=o(1)\sum_i h_i z_i^2.
$$

For retained edges $|g(w)|\le w^p$. On the positive side with $x=-\log w/L\in[0,1]$, the ratio to $w^2$ is $e^{\eta Lx}(1-x)$, whose maximum tends to $e^{B-1}/B<5/2$. On the negative side $|g(w)|\le D^{-p}$.

Choose $0<\lambda<1/10$ with $(1-\lambda)(1+\epsilon)>1$. At active ends take

$$
b_{ij}=D^{-3/2}+
\begin{cases}
4(1-\lambda)A_{ij} & r_{ij}\le1/L,\\
(5/2) A_{ij} & r_{ij}>1/L.
\end{cases}
$$

The sum is at most $1-\lambda+o(1)$ by Section 3's square-sum estimate, using $r^2\le r/100$ in the large range. These budgets handle active pairs since both coefficients are at least $5/2$ and $D^{-p}\le D^{-3/2}$. At an active end $(1+\epsilon)b_{ij}\ge A_{ij}^q$ by the cutoff proof in Section 3 (now $(4L)^{1-q}\to1$).

Leave nonexceptional inactive orientations unchanged. When just one orientation of a retained edge is exceptional, reduce its budget to $(1-\lambda)m_i^q$. The factor $1+\epsilon$ at an inactive opposite end suffices. At an active opposite end the exceptional estimate in Section 3 still works since $(1/100)^{2q-1}<0.1$. When both are exceptional use $|g(w)|$ at each end. Discarded edges have zero budget. Thus all retained edges satisfy the row principle.

An inactive row with an exceptional orientation has residual budget at least a fixed positive constant if that edge is discarded or exceptional only at this end, by Section 2. For a doubly exceptional edge the residual is at least

$$
1-w^p-0.3(1-m_i)\ge0.6(1-w^p)\ge0.6 h_i,
$$

since $w^2\le m_i$ gives $1-w^p\ge q(1-m_i)$ with $q\ge0.9$. All other rows have a fixed gap. Absorbing the discarded tail proves (1). The estimate passes to semidefinite inputs by continuity.

## 6. Exact agreement at each sufficiently large degree

Fix $s>F_g(D)$ inside the window. For odd girth tending to infinity we claim uniformly that, for each $\tau>0$, eventually

$$
P(s)\succeq-\tau\,\mathrm{diag}(h_i).
\tag{3}
$$

First obtain an ordinary error $-o(1)I$. When odd girth exceeds $2H+1$, the norm on the universal covering forest is at most $1+1/(H-1)$. Indeed every tree ball of radius $H$ has norm at most one by the matching projection of [Fang, Lemma 2.1](https://hexagonmath.org/pdf/2701.00076v1#page=2). Explicitly, project a vector to its fiber norms in the base ball and apply Cauchy–Schwarz over each lifted matching. The base ball is bipartite and $I+W$ is positive semidefinite. Root each tree and delete the edges crossing one residue of depth modulo $H$. Each remaining component fits in such a ball. Averaging over residues retains $(H-1)/H$ of the adjacency form.

By Section 4 take a lift of ordinary girth so large that every graph obeying that degree and girth bound has critical exponent below $s$, with new adjacency norm at most $1+2/(H-1)$. The old eigenvalues are at least $-1$. Dividing lifted edge weights by $1+2/(H-1)$ therefore gives an admissible input. Power it and restrict to fiber constants. This gives $P(s)\succeq-[ (1+2/(H-1))^s-1]I$, uniformly including for induced subgraphs.

For the relative version, vertices with $h_i=0$ form isolated unit pairs in the positive support by the triangle-free row square bound, and may be set aside. For $0<\theta<1/4$ the vertices $h_i<\theta$ occur in disjoint maximizing pairs since $\sum_j w_{ij}^2\le1$. Keep those pairs and the induced subgraph on $h_i\ge\theta$, dropping other edges incident to the pairs. Each dropped edge satisfies (2), using the one-projection variant when a light edge maximizes at the other endpoint (its weight is at most $\sqrt{2\theta}$, so take $\theta<1/8$). Hence

$$
w^s/\sqrt{h_i h_j}\le 2^s\theta^{(s-1)/2}.
$$

The resulting error relative to $\mathrm{diag}(h_i)$ is at most $D$ times this bound. Each retained pair gives a positive semidefinite block. On the remaining subgraph the ordinary error costs at most $o(1)/\theta$ in relative units. Choosing $\theta$ first and then $H$ proves (3).

If $F_g(D)<F_o(D)$, choose $F_g(D)<s<s'<F_o(D)$ within the window, possible by Section 4 and the upper estimate. Integrate (1) with integrating factor $e^{Lp}$ from $s$ to any $p\in[s',p_+]$. By (3),

$$
P(p)\succeq
[\rho(1-e^{-L(p-s)})-\tau e^{-L(p-s)}]\,\mathrm{diag}(h_i).
$$

For sufficiently small fixed $\tau$ this is positive semidefinite simultaneously on that interval once the odd girth is large enough. Fang's upper bound covers all remaining powers above $p_+$. This contradicts $s'<F_o(D)$ and proves equality.

The argument does not specify a degree threshold for the large-degree result. See [the small-degree proof](SmallDegrees.md) for a separate range.
