# Exact polynomial optimization by one channel edge

A fixed pair of channels differing in one edge can represent a whole polynomial optimization problem. The variables enter through a common auxiliary channel. At rational arguments the representation is exact with a finite, explicitly specified auxiliary. Unrestricted auxiliaries cannot produce a larger improvement than the polynomial maximum.

All graphs are finite, simple and nonempty. Write $+$ for disjoint union, juxtaposition for strong product, $\vee$ for complete join, $E_m$ for an edgeless graph and $K_m$ for a complete graph. Write $\alpha$ for independence number and $\Theta$ for Shannon capacity. A coefficient $aG$ means a sum of $a$ copies.

**Theorem.** Let $F$ be a rational polynomial on $[0,1]^d$ with values in $[0,1]$. One may also use a finite expression in the coordinates and rational constants using addition, subtraction, multiplication, minimum and maximum, with the same range condition. Fix a positive integer $s$. There are graphs $Y^-,Y^+$, the latter obtained by adding one edge to the former, such that

$$
\boxed{\displaystyle
\sup_W\big(\Theta(W+Y^-)-\Theta(W+Y^+)\big)
=\max_{t\in[0,1]^d} F(t).}
\tag{1}
$$

For every rational vector $t$ in the cube there is an explicitly specified finite graph $W_t$ realizing the difference $F(t)$ exactly. The same pair works for the entire cube. For every auxiliary $A$ with at most $s$ vertices and every $j\ge1$ the two channels have identical collections of maximum codes in $A(Y^\pm)^j$ and identical capacities in both $A(Y^\pm)^j$ and $A+(Y^\pm)^j$.

In particular the existence of a common auxiliary giving an additive improvement strictly above a rational threshold is equivalent to strict feasibility of the corresponding polynomial inequality on the cube. The construction gives no polynomial bound on graph size.

## Spectral input

Use [Zuiddam's graph spectrum duality](https://arxiv.org/abs/1807.00169). The compact spectrum $\Delta$ consists of normalized nonnegative graph invariants additive on disjoint sums, multiplicative on strong products and monotone under maps preserving distinct nonadjacent pairs. Every graph evaluation lies between one and its order. Its minimum is $\Theta$, attained at a pointwise minimal point. Indeed one can minimize a positive summable weighted sum of the evaluations divided by graph orders on the compact lower set of any point. Denote the set of minimal points by $\mathcal M$.

We use two facts, recording the proofs so that no assertion about joins on the entire spectrum is needed.

* **Logarithmic interpolation.** Given finitely many points $\rho_j$ and probability weights $b_j$, a point $\rho$ exists with $\log\rho(T)\le\sum b_j\log\rho_j(T)$ simultaneously for all graphs $T$.
* **Minimal joins.** For every $\psi\in\mathcal M$, $\psi(G\vee H)=\max(\psi(G),\psi(H))$.

For the first fact use type classes, sets of words with the same letter counts. For each $T$ take the maximum of $\prod_j\rho_j(T^n[C])^{b_j}$ over type classes $C$, where brackets mean induced subgraph. This maximum $a_n(T)$ is supermultiplicative by concatenation. Its root limit is normalized, monotone by pushing types through maps, and at most the required geometric mean. For disjoint sums one has $a_n(T+U)=\max_k\binom nk a_k(T)a_{n-k}(U)$, with $a_0=1$, by splitting the placements of the two alphabets. The root limit adds by the binomial theorem, using the largest term with limiting weights for the lower bound. A joint type in a product lies in the product of the marginal types, giving submultiplicativity. Conversely take the product of maximizing marginal types. A largest joint type has reciprocal polynomial density because there are polynomially many joint types. Independent permutations of the two marginal words' positions act transitively by automorphisms on the product of the marginal type graphs. Polynomially many translates of the largest joint type cover that product, by random translation and the union bound over exponentially many vertices. Assigning vertices to covering translates and discarding edges across classes bounds each $\rho_j$ of the product by the same polynomial times its value on the joint type. Taking weighted products and root limits proves multiplicativity.

For minimal joins, first note that $\psi(T)=\sup_X\Theta(TX)/\psi(X)$ for $\psi\in\mathcal M$. For a neighborhood on which $\phi(T)>\psi(T)-\epsilon$, every outside point exceeds $\psi$ on some graph. Compactness gives finitely many graphs $D_i$ and $\gamma>1$ with $\phi(D_i)>\gamma\psi(D_i)$ for some $i$ at each outside point. Take
$$
X=E_{bM}+\sum_i\lfloor M/\psi(D_i)^q\rfloor D_i^q .
$$
Choose $b$ so large that the number of terms is at most $b\epsilon$, then $q$ with $\gamma^q>2b|V(T)|$, then $M$ large enough to lose at most half of each multiplier to rounding. Thus $\psi(X)\le(1+\epsilon)bM$, every point evaluates $X$ at least $bM$, and outside points above $bM|V(T)|$. This gives the lower bound on the supremum as $\epsilon\downarrow0$. The upper bound follows by duality.

Now expand each word in a code of $(G\vee H)^n X^n$ to a block inside $G^n H^n X^n$, leaving the unused letter at each joined position free. Distinct blocks are disjoint and anticomplete because a distinguishing coordinate lies either in $X^n$ or on a common side of the join. A word with $a$ positions from $G$ contributes a copy of $H^aG^{n-a}$. Applying $\psi$ to the union of blocks bounds the code size by $\psi(X)^n\max(\psi(G),\psi(H))^n$. Take roots, limits and then the preceding supremum. This proves the upper bound for the join, and the induced subgraphs give the reverse.

## A finite box of graph coordinates

Let $k=d+1$, $c=1/(10k)$ and $\delta=c/(100k)$. We construct graphs $G_i,H_i=\overline{G_i}$ of the same order $B$, for $1\le i\le k$, and points $\rho_0,\ldots,\rho_k$. Write

$$
x_i(\phi)=\log_B\phi(G_i),\qquad y_i(\phi)=\log_B\phi(H_i).
$$

We require

$$
0\le x_i,y_i\le1,\quad x_i+y_i\ge1,\quad
x_i(\rho_i)\le\delta,\quad y_i(\rho_j)\le\delta\quad(j\ne i).
\tag{2}
$$

Choose an integer $P$ large and $k$ different primes $p_i$ between $P$ and $2^k P$, using Bertrand's postulate successively. Put $r=P^2-1$ and take as common vertex set all $r$-subsets of an $n$-set. Thus $B=\binom nr$. Join distinct sets in $G_i$ when their intersection size is congruent to $r$ modulo $p_i$.

For $i\ge1$ use the fractional Haemers point over $\mathbb F_{p_i}$ and for $\rho_0$ use that over the rationals. These are spectral points bounded above by fitting matrix rank, by [Bukh and Cox](https://arxiv.org/abs/1802.00476) and the graph spectrum theorem. For intersection size $t$, the polynomial $1-(t-r)^{p_i-1}$ fits $G_i$ in its own field, giving ones on the diagonal and zeros on distinct nonadjacent pairs. The corresponding polynomial for $p_j$ fits $H_i$ when $j\ne i$, since $p_jp_i>r$. Over the rationals a fitting polynomial for $H_i$ is $\prod_{l=1}^{\lfloor r/p_i\rfloor}(t-r+lp_i)/(lp_i)$. A degree $a$ polynomial in intersection size has rank at most $\sum_{j=0}^a\binom nj$ by multilinear expansion in one subset's incidence variables. Choose $P$ so that $2^k P/r<\delta/2$, then $n$ large enough that all these rank bounds are at most $B^\delta$. The diagonal code in $G_iH_i$ gives the remaining inequality in (2).

For any target $\tau\in[1-5c/2,1-c/2]^k$, logarithmic interpolation with weight $1-\tau_i+2\delta$ on $\rho_i$ and the remainder on $\rho_0$ gives a point with

$$
x_i\le\tau_i,\qquad y_i\le1-\tau_i+3\delta .
\tag{3}
$$

Indeed the total of the positive-index weights is less than one. The upper bound for $x_i$ follows from $1-(1-\tau_i+2\delta)(1-\delta)\le\tau_i$, and the bound for $y_i$ follows by separating weight $i$ from the rest.

## Forcing an exact target, with a quantitative gap

For $\tau\in[1-2c,1-c]^k$ define on the full spectrum

$$
C_\tau=\sum_i y_i +2\sum_i (x_i-\tau_i)_+ .
$$

The lower bound $C_\tau\ge L=\sum_i(1-\tau_i)$ follows from (2). In fact, putting $h=\max_i|x_i(\phi)-\tau_i|$, we have

$$
C_\tau(\phi)\ge\min_\Delta C_\tau+ch/8.
\tag{4}
$$

For $h>0$ choose an index attaining it, and let $u\in\{-1,1\}$ be the sign of that deviation. Shift just that target to $\tau_i-uc/2$ and take the point from (3). Interpolate it with $\phi$, giving the shifted point weight $\lambda=h/(h+c/2)$. At the chosen index the interpolated $x_i$ is at most $\tau_i$. All other positive-part penalties are at most $1-\lambda$ times their old values. When $u=1$ the vanishing chosen penalty saves a further $2(1-\lambda)h=\lambda c$ compared with that same bound. The shifted point's sum of $y_i$ is at most $L+uc/2+3k\delta$. Hence the new objective is at most
$$
(1-\lambda)C_\tau(\phi)+\lambda(L-c/2+3k\delta).
$$
This is less than the old objective by at least $\lambda c/4\ge hc/8$, proving (4). Every minimizer therefore has exactly the specified coordinates. Because the objective is pointwise nondecreasing in the graph evaluations, the minimum is attained at a minimal spectral point.

When $z_i=B^{\tau_i}=p_i'/q_i'$ are positive rationals, make the graph
$$
T_z=\left(\prod_i H_i\right)
\prod_i\left(q_i'G_i\vee E_{p_i'}\right)^2 .
$$

On minimal points, $\log_B\psi(T_z)$ equals $C_\tau$ plus a constant independent of $\psi$. Thus (4) and $e^v\ge1+v$ yield

$$
\psi(T_z)\ge\Theta(T_z)+(c\log B/8)h.
\tag{5}
$$

The logarithm without a base is natural. This turns exact graph coordinates into a capacity minimization with a known penalty for deviations.

## Implementing the objective

Ensure $n$ above is large enough to choose an integer $m$ with $[m,m+1]\subset[B^{1-2c},B^{1-c}]$. Put $b_i=\phi(G_i)$, $t_i=\min(1,\max(0,b_i-m))$ for $i\le d$, and $v=\min(1,\max(0,b_k-m))$. Choose a positive integer $D$ such that $P_0=DF$ has an expression using integer constants and the allowed operations. Such an expression follows recursively by clearing denominators with positive common multiples at each addition, subtraction, minimum or maximum, and multiplying denominators at products. Use the function

$$
p=\max(0,\ vP_0(t)-|Dv-1|).
$$

Since $0\le F\le1$, we have $0\le p\le F(t)$, with equality at $v=1/D$. Also $p=0$ when $b_k\le m$.

On minimal points this expression is a graph difference $\phi(U)-\phi(V)$. Indeed graph differences are closed under integer arithmetic and products by expansion. For maxima use
$$
\max(\phi(R)-\phi(S),\phi(T)-\phi(Z))
=\phi((R+Z)\vee(T+S))-\phi(S+Z).
$$
Negation gives minima. Constants can be written as differences of nonempty edgeless graphs. Build
$$
J^-=(U+E_2)\vee(V+E_2),\qquad
J^+=(U+K_2)\vee(V+E_2).
$$
Exactly one added edge makes the change. On minimal points the loss is $p$, by $0\le p\le1$.

Choose a minimal point $\psi_0$ below $\rho_k$, so $\psi_0(G_k)\le B^\delta<m$. Put
$$
Y^\pm=E_N\vee(G_k^l+J^\pm).
$$
Choose positive integers $l,N$ so that
$$
s\lceil B^{l\delta}+|V(J^-)|\rceil<N,\qquad
m^l>(s+1)N .
$$
This is possible by the strict separation of the bases. The loss on minimal points remains exactly $p$. Indeed wherever it is positive, $b_k>m$ and the outer edgeless graph has smaller value than the other side of the join.

For every $W$ a minimal point attaining $\Theta(W+Y^+)$ gives
$$
\Theta(W+Y^-)-\Theta(W+Y^+)\le p\le\max F.
$$
Here $p$ is evaluated at that same point.

For rational coordinates $t\in[0,1]^d$ set $z_i=m+t_i$ and $z_k=m+1/D$. The functions evaluating $Y^\pm$ on minimal points are fixed expressions $L^\pm(x)$ in the variables $B^{x_i}$ using addition, multiplication and maximum. They have a common finite Lipschitz bound $R$ in the maximum norm on $[0,1]^k$. One may take a bound by assigning each input $B^{x_i}$ upper bound $B$ and Lipschitz constant $B\log B$, adding bounds at sums, taking maxima at maxima and using the product rule for bounds at products. Choose an integer $a>8R/(c\log B)$ and let $W_t=aT_z$. By (5) no point with $h>0$ can minimize either additive test over the minimal spectrum. At a minimizing point of $T_z$ all coordinates are exact and the same for both tests. Consequently
$$
\Theta(W_t+Y^-)-\Theta(W_t+Y^+)=L^-(\tau)-L^+(\tau)=F(t).
$$
Density and continuity give (1). In particular the auxiliary prescription requires no capacity values as input.

## Bounded tests see no change

At $\psi_0$ the two channels have value $N$. Anywhere on the minimal spectrum where they differ their values exceed $(s+1)N$. Since $1\le\psi(A)\le s$, such points cannot minimize either $\psi(A)\psi(Y^\pm)^j$ or $\psi(A)+\psi(Y^\pm)^j$. This proves the two capacity assertions.

For the exact code assertion write either channel as $E_N\vee D_0$ and take $u=\lceil\psi_0(D_0)\rceil$, so $su<N$. In any code choose one independent uniform $E_N$ letter in each position, retaining words that agree wherever they use that part. Turn those positions into blanks. A retained word with $b$ nonblank positions receives weight $N^{-b}$, giving expected contribution $N^{-j}$. All-blank survivors have independent distinct $A$ symbols, and there are at most $\alpha(A)-1$ of them when any nonblank word survives, since its $A$ symbol must distinguish it from all of them.

For each fixed $A$ symbol the surviving nonblank words distinguish one another where both use $D_0$. Expand their blanks freely to $E_u$ letters. This gives a code in $(E_u\vee D_0)^j$ of size $\sum u^{j-b}$, bounded by $u^j$ using $\psi_0$. Hence the entire nonblank weight over all symbols is at most $su/N<1$. The total is at most $\alpha(A)$ and strictly smaller whenever any nonblank word survives. Every word survives with positive probability. Taking expectations proves that all maximum codes lie in the common $AE_N^j$, and all its maximum codes remain optimal. This completes the proof.
