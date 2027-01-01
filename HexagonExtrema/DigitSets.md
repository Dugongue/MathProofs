# Growth and extrema for arbitrary digit sets

[Problems 9.4 and 9.5 of *Growth Exponents of Bounded ℓ-ary Partition Functions*, Hexagon 2612.07617v2](https://hexagonmath.org/pdf/2612.07617v2#page=49) concern general digit sets and exact recurrences. We give a finite criterion for existence of the exponent, geometric criteria for monotonicity and linear maximal growth, and sufficient conditions for recurrences of both extrema.

Fix an integer base $\ell\ge2$ and a finite digit set $D\subset\mathbb Z_{\ge0}$ containing zero. Let $b(n)$ count representations using digits in $D$, identifying expansions differing only by extra high zeros. Set $b(n)=0$ for negative arguments. Existence means that $\log b(n)/\log n$ has a finite limit over all integers tending to infinity, taking $\log 0=-\infty$. This leaves aside limits restricted to the support when infinitely many integers are missing.

## 1. A finite test for existence

Write $K=\max D$, $P(z)=\sum_{d\in D} z^d$, $y=|D|/\ell$. Choose $J\ge1$ with $2^J>K$. Consider the following condition.

$$
\text{For every }1\le t<\ell^J,\ \ell\nmid t,\quad
P(\exp(2\pi i t/\ell^j))=0\quad\text{for some }1\le j\le J. \tag{1}
$$

We combine the mask zero condition from the Kenyon and Protasov criteria in tile theory, discussed by [Lai, Lau and Rao](https://arxiv.org/abs/1110.6398), with the carry comparison of Section 6 of the Hexagon paper. We need no tiling or cardinality hypothesis.

**Theorem 1.** The exponent exists exactly when the support is cofinite and (1) holds. In that case $b(n)\asymp n^{\log_\ell y}$ for large $n$. With cofinite support but failure of (1), the lower and upper exponents lie strictly on opposite sides of $\log_\ell y$.

Cofiniteness also has a finite description. For $L=\max(1,\lceil K/(\ell-1)\rceil)$ use carries in $[0,L]$ and matrices

$$
(A_e)_{st}=\mathbf 1_{\{e+\ell t-s\in D\}},\qquad 0\le e<\ell.
$$

The relation $s+d=e+\ell t$ preserves the carry bound. Starting at the singleton $\{0\}$, on reading $e$ replace each subset by the union of its possible successors. Reading from low to high, acceptance means the final subset contains zero. In this finite graph cofinite support means no cycle reachable from the start can lead to a vertex with a nonzero digit edge ending in rejection. Indeed arbitrarily long rejected ordinary expansions ending with a nonzero digit are equivalent to such a cycle by repetition of a vertex.

### Exact residue counts

Let $T_m(u)$ count length $m$ digit strings whose value is $u$ modulo $\ell^m$. These count paths with arbitrary final carry. With $\zeta=\exp(2\pi i/\ell^m)$, independence of uniform digits gives

$$
\sum_{u=0}^{\ell^m-1}\frac{T_m(u)}{|D|^m}\zeta^{tu}
=\prod_{j=1}^m\frac{P(\exp(2\pi i t/\ell^j))}{|D|}. \tag{2}
$$

When $\ell\nmid t$, some prime $p\mid\ell$ has $v_p(t)<v_p(\ell)$. The order of the root in factor $j$ is divisible by $p^j$, so its cyclotomic degree is at least $p^{j-1}(p-1)\ge2^{j-1}$. Hence no factor with $j>J$ can vanish.

Under (1), for $m\ge J$ all frequencies not divisible by $\ell^{m-J+1}$ vanish. Divide the frequency by the largest power of $\ell$ dividing it and use (1) on the resulting integer modulo $\ell^J$. Fourier inversion gives periodicity of $T_m$ modulo $\ell^{J-1}$. Summing over each such class now yields

$$
T_m(u)=y^{m-J+1}T_{J-1}(u\bmod\ell^{J-1}). \tag{3}
$$

Here $T_0(0)=1$. Cofinite support forces all low residues to occur, since higher digits cannot change them.

Choose $q_0\ge1$ so all integers at least $q_0-L$ are representable. For large $n$ take $m$ maximal with $n\ge q_0\ell^m$ and write $n=q\ell^m+u$, $0\le u<\ell^m$. Then $q_0\le q<\ell q_0$. Each path to carry $s$ has $b(q-s)$ completions, bounded above and below by positive constants. Thus (3) proves the two-sided estimate.

### A uniform obstruction

If (1) fails, fix a witnessing $t$. The product (2) converges to a nonzero number since no factor vanishes and their deviations from one are $O_{D,t}(\ell^{-j})$. An independent initial carry with any law on $[0,L]$ multiplies the transform by the expectation of $\zeta^{ts}$, tending uniformly to one. Fix a block length $m$ with $0<t<\ell^m$ and absolute Fourier coefficient at least $\delta>0$ for all such laws.

The sum of absolute differences of the residue probabilities from uniform is at least $\delta$, by comparison with the zero Fourier coefficient of the uniform law at $t$. The positive and negative differences have equal total. Thus some probability is at least $(1+\delta/2)/\ell^m$ and another at most $(1-\delta/2)/\ell^m$. Given any low prefix of positive count, use its conditional final carry law as initial law. Appending a block can multiply its count by at least $(1+\delta/2)y^m$ or by at most $(1-\delta/2)y^m$. Under cofiniteness no prefix has zero count. Iterating either choice and completing with fixed high quotient $q_0$ proves the strict gaps.

For $D=[0,k]$ with $k\ge\ell-1$, this recovers the divisibility criterion. When $\ell\mid k+1$ the first factor in (1) suffices. Otherwise no factor vanishes for $t=1$.

## 2. Geometric criteria

The following criteria quantify over convex sets of fixed dimension defined by the digit matrices alone. They are not claimed to be finite tests in general.

**Monotonicity.** Nondecrease is equivalent to existence of a closed convex cone containing the first unit vector $e_0$, invariant under all $A_e$, and contained in $x_0\ge x_1$. Indeed $x(n)=(b(n-s))_{s=0}^L$ satisfies $x(0)=e_0$ and $x(\ell n+e)=A_e x(n)$ by removing the low digit. Thus the cone suffices, and conversely the closed conical hull of this orbit works. For nonincrease use the reversed half-space with starting vectors $A_e e_0$ for $1\le e<\ell$, so that only positive indices are tested.

Nondecrease forces (1). Indeed it implies full support. The count summed below $\ell^m$ lies between $|D|^{m-H}$ and $|D|^m$ for fixed $H$ with $\ell^H>L$ and $m\ge H$, by using arbitrary low digits or dropping the size constraint. Bounding $b(\ell^m)$ below by the preceding average and above by the sum below $\ell^{m+1}$ divided by $(\ell-1)\ell^m$ gives a single exponent. Conversely (1) alone is insufficient even with full support. In base two take $D=\{0,1,2,3,4,6,8,10\}$. The counts in opposite classes modulo four match, giving $P(i)=0$ and hence (1). But $b(4)=4$ and $b(5)=3$ by the units digit recurrence.

**Linear maximal growth.** Restrict the matrices to the states reachable from zero by some path. On the resulting nonnegative orthant ask for a continuous convex positively homogeneous function $f$ strictly positive away from zero such that

$$
\max_{0\le e<\ell} f(A_e x)=\ell f(x)\qquad(x\ge0). \tag{4}
$$

**Theorem 2.** Such a function exists exactly when $\max_{0\le n<N}b(n)\asymp N$. The latter is also equivalent to upper exponent one. At $|D|=\ell^2$ these are equivalent to (1), even without cofinite support. At $|D|>\ell^2$ the maximum grows superlinearly.

Here is a proof of this extremal norm criterion. Use $\|\cdot\|_\infty$ and let $s_m$ be the largest entry of any product of length $m$. From each state one can return to zero by repeatedly choosing digit zero in $D$, emitting ordinary digits of the current carry. By reachability and the zero loop at zero there is one length $H$ for which any state can reach any other by a suitable word. Write $l_m$ for the maximum below $\ell^m$. It is the largest $(0,0)$ entry of a length $m$ product. Bridging entries by paths gives

$$
l_m\le s_m,\quad s_m\le l_{m+2H},\qquad
s_m s_n\le s_{m+n+H}.
$$

The maximal operator norm of a length $m$ product lies between $s_m$ and $b_*s_m$ for the number $b_*$ of states. Submultiplicativity gives a common limiting $m$-th root $\sigma\ge1$ by Fekete's lemma. The infimum formula for the norms and repeated bridging give

$$
\sigma^m/b_*\le s_m\le\sigma^{m+H}.
$$

Indeed $s_{qm+(q-1)H}\ge s_m^q$. Hence $l_m\asymp\sigma^m$ and the maximum below $N$ is comparable to $N^{\log_\ell\sigma}$. This gives the upper exponent by taking maximizing indices tending to infinity when $\sigma>1$. For $\sigma=1$ the upper exponent is zero if $D$ contains a positive digit, and $D=\{0\}$ never has linear maximal growth.

Define $f(x)$ to be the limsup over $m$ of

$$
\sigma^{-m}\max_{|w|=m}\|A_w x\|_\infty
$$

where $A_w$ is the ordered product. These functions are convex, homogeneous and uniformly Lipschitz by the preceding bounds. Their limsup has the same properties. For $x\ge0$, append a bridge to the column of a largest coordinate of $x$ from the column of an entry realizing $s_m$. This gives a lower bound $\sigma^{-m-H}s_m\|x\|_\infty$ at length $m+H$, hence strict positivity away from zero. Separating the last letter and commuting a finite maximum with limsup proves (4) with $\sigma$ in place of $\ell$. Conversely (4) forces $\sigma=\ell$ by iteration on the all-ones vector and comparison of $f$ with the norm on the compact positive part of the unit sphere.

Finally $\max_u T_m(u)$ lies between $l_m$ and $b_*s_m$ and is at least the average $y^m$. This proves the superlinear assertion. At $y=\ell$, (3) gives the upper bound if (1) holds. Otherwise the large-probability block choice in Section 1 still iterates, since it preserves positive count. It forces $\sigma>\ell$, proving the critical-cardinality assertion.

## 3. Exact recurrences for window extrema

Here is a sufficient condition for Problem 9.5 that uses only one-step inequalities on cones. It allows different choices of the maximizing and minimizing digit in different coordinate orders. It does not require that any one word maximize every coordinate in the original representation.

Suppose the states at window zero form a finite set $V_0$ of column vectors (one per leading digit), and $V_{m+1}=\bigcup_e A_e V_m$, as for windows $[\ell^m,\ell^{m+1})$ in a linear representation. Use a finite group of coordinate permutations preserving $V_0$ and permuting the digit maps by conjugation. Let $\pi$ choose one representative per orbit in a chamber $C$, with all states covered by its translates. Write $v\preceq w$ when $w-v$ belongs to a fixed convex cone $K_0$.

Assume the following.

* On $C$ there are linear maps $B_-,B_+$ taking $C$ to itself and preserving $K_0$. For every $v\in C$ the list of normalized children $\pi(A_e v)$ contains $B_-v,B_+v$ and all its entries lie between them for $\preceq$.
* The normalized initial states have a least and greatest element $v_-,v_+$ for this order.
* The least and greatest output values on the orbit of $v\in C$ are linear forms $f_-(v),f_+(v)$ nonnegative on $K_0$.

Then the window minimum and maximum are respectively

$$
f_-(B_-^m v_-),\qquad f_+(B_+^m v_+).
$$

Indeed each state set is group-invariant, and conjugation ensures that its normalized children are obtained by taking the normalized children of its representatives. Order preservation propagates the two bounds, and each bound occurs by the child hypothesis. Taking the output on each orbit proves the formulas. Cayley–Hamilton gives recurrences of order at most the state dimension. With polyhedral chambers and cones, fixed output row and fixed linear choices of normalized children on a finite polyhedral subdivision, the inequalities reduce to linear inequalities on the generators of the pieces. Equalities specifying a winning child on a piece can be checked there in the same way.

For example take binary windows and start at $(1,1)$ for the leading one. For integers $p\ge q\ge1$ use the two updates

$$
(x,y)\longmapsto (x,px+qy),\qquad
(x,y)\longmapsto (py+qx,y)
$$

with output the first coordinate. These give regular sequences, since the two coordinate sequences have a module of subsequences under binary decimation generated inside their integer span and the indicator of zero (choose zero values at index zero). The extra indicator accounts for the initial digit. Sort in descending order, writing $X\ge Y\ge0$. The swap permutes the updates by conjugation. In coordinatewise order the largest and smallest sorted children are

$$
(pX+qY,X),\qquad (pY+qX,Y),
$$

since $(p-q)(X-Y)\ge0$. The largest output obeys $u_{m+2}=p u_{m+1}+q u_m$ with $u_0=1,u_1=p+q$, and the smallest is identically one. This includes the two adjacent Stern values at $p=q=1$ up to the choice of which child is read first.
