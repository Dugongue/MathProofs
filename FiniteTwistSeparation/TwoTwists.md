# Sharp observation counts for two twists

In the two-twist case the polynomial bound of [Finite separation of powers](SeparatedPowers.md) can be replaced by a sharp linear bound. We distinguish between support size and total multiset size. The observation times are completely arbitrary.

Use the independent functions and permutation actions of Section 1 there, with two twists satisfying its condition (1). These are the action and separated-powers conditions from the anonymous project *gln*, [Power sums and Vandermonde](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/EisensteinSums/PowerSumsVandermonde.lean). Suppose at distinct times $j\in J$ we have
$$
 \Phi(v_j)=\xi_1^j\psi_1+\xi_2^j\psi_2.
$$
We seek two fixed finite coefficient vectors $a,b$ with
$$
 v_j=T_1^j a+T_2^j b\quad(j\in J).
 \tag{1}
$$

**Theorem.** For any positive integer $s$ the following uniform bounds are best possible.

* For arbitrary complex coefficients with $|\operatorname{supp}v_j|\le s$, any $2s+2$ observations suffice for (1).
* For nonnegative integer coefficients with $\sum_x v_j(x)\le s$, any $s+2$ observations suffice for (1) with nonnegative integer coefficients in $a,b$.

All observed times are included in (1), and the two coefficient vectors are unique. Even in the second statement the individual amplitudes $\psi_i$ are determined by the vectors only at points where the observation matrix has rank two.

## 1. A common difference

It suffices initially to consider finite $J$ with at least two elements. Set $j_0=\min J$ and let $g$ be the greatest common divisor of all the differences $j-j_0$. Put
$$
 H=\{(j-j_0)/g:j\in J\},\quad
 z_k=T_2^{-gk}v_{j_0+gk},\quad
 T=(T_1T_2^{-1})^g.
$$
Then $0\in H$, $\gcd H=1$, and every orbit of $T$ is infinite by separation. Formula (1) is equivalent to
$$
 z_k=T^k u+w\quad(k\in H)
 \tag{2}
$$
with $u=T_1^{j_0}a,w=T_2^{j_0}b$.

On every point where at least one $\phi_x$ is nonzero both $\xi_i$ are nonzero, since $T_i$ are surjections. There we may normalize by $\xi_2^{gk}$. It follows that
$$
 (T^l-1)(z_k-z_0)=(T^k-1)(z_l-z_0)
 \qquad(k,l\in H).
$$
Indeed after applying $\Phi$ the identity is the two-term geometric identity on these points, and elsewhere both sides vanish. Injectivity gives the assertion.

Let $Q_j(t)=1+t+\cdots+t^{j-1}$ for $j>0$ and $Q_0=0$. Cancel $T-1$ in the last identity, which is possible on finite vectors because the orbits are infinite. The polynomials $Q_k$ for $k\in H$ generate the unit ideal over $\mathbb Z[t]$. The subtraction $Q_a-t^{a-b}Q_b=Q_{a-b}$ for $a\ge b$ implements the Euclidean algorithm on the indices. Taking a corresponding linear combination of the identities gives a finite vector $f$ with
$$
 z_k-z_0=Q_k(T)f\qquad(k\in H).
 \tag{3}
$$
For integral data $f$ is integral.

Now (2) holds if and only if the sum of the entries of $f$ on every $T$-orbit vanishes. In fact on each orbit identify $T$ with the shift of $\mathbb Z$. The condition is equivalent by finite partial summation to $f=(T-1)u$ for a finite vector $u$, integral when $f$ is integral. Then $w=z_0-u$ gives (2). Conversely (2) gives exactly that $f$ by the same polynomial combination. The two vectors are unique because $T^k-1$ is injective for any $k>0$.

## 2. Support and mass

Let $b_0=\max H$, so $b_0\ge |J|-1$. If $f$ has nonzero sum on one orbit, then $Q_{b_0}(T)f$ on that orbit has nonzero sum on **every** residue class modulo $b_0$. Indeed each original coefficient contributes once to every such class. Thus
$$
 b_0\le|\operatorname{supp}(z_{b_0}-z_0)|\le 2s
$$
under the first hypothesis. This proves the first bound by contradiction.

Under the second hypothesis the absolute orbit sum of $f$, if nonzero, is at least one. Then the absolute orbit sum of $z_{b_0}-z_0$ is at least $b_0$ but at most $s$ by nonnegativity and the mass bound. This proves existence of **integral** vectors in (2) as soon as $|J|\ge s+2$.

It remains to exclude negative entries of $u,w$. For a positive integer $l$ write $u_l^-$ for the finite set of entries of $u$ at most $-l$, and $w_l^+$ for those of $w$ at least $l$. Nonnegativity of the observations gives
$$
 \bigcup_{k\in H} T^k u_l^-\subseteq w_l^+.
$$
If $u_l^-$ is nonempty, the union has at least $|u_l^-|+|H|-1$ points. On one occupied orbit use $|A+H|\ge |A|+|H|-1$ for finite nonempty subsets of the integers, by taking the translate of $A$ by $\min H$ and then adding the larger translates of $\max A$. Keep the original points on the other orbits. The analogous argument gives $|\bigcup_{k\in H}T^{-k}w_l^-|\le|u_l^+|$, with the same lower bound when $w_l^-$ is nonempty.

Summing over $l$, the total mass of $u+w$ is therefore at least $|H|-1$ if either vector has any negative entry. Since $u+w=z_0$ this is impossible for $|J|\ge s+2$. Thus the vectors are nonnegative.

For infinite $J$ apply the finite result first to a subset of the required size, then enlarge it by each further exponent. Uniqueness on the original subset preserves the same solution.

## 3. Sharpness

Use $\phi_n(z)=z^n$ for $n\in\mathbb Z$ on $\mathbb C^\times\setminus\{1\}$, with $T_1$ translation by one and $T_2$ identity, so $\xi_1=z$ and $\xi_2=1$. For the first assertion use the $2s+1$ consecutive times $0,\ldots,2s$ and
$$
 \Phi(v_j)=\frac{z^s-z^j}{1-z}.
$$
Each Laurent polynomial has at most $s$ terms. For the second assertion use times $0,\ldots,s$ and $(1-z^j)/(1-z)$, with nonnegative integer coefficients and mass at most $s$. In both cases $v_1-v_0$ is the single basis vector at zero. Its orbit sum is one, contradicting (2). This proves optimality.

## 4. A smaller exponent with more twists

The proof of [the general bound](SeparatedPowers.md) also yields the following improvement for its notation $r,m,s$. In its formula (4), replace the exponent $m!$ on $2s+1$ by $(r-1)(m-1)$.

Indeed any permutation in the determinant expansion uses a translation
$$
 \prod_{i,l} T_i^{b_l c_{il}},
$$
where $c$ is a zero-one array of size $r$ by $m$, with row sums $m_i$ and column sums one. A product of at most $s$ ratios of such translations therefore uses a signed array with entries between $-s$ and $s$ and zero row and column sums. Its first $r-1$ rows and $m-1$ columns at their intersection determine all remaining entries. This gives at most $(2s+1)^{(r-1)(m-1)}$ possible products in the path estimate, as claimed.

These arguments are informal.
