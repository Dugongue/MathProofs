# Strict Alexander coefficient growth in powers of alternating three-braids

Write $A=\sigma_1$ and $B=\sigma_2^{-1}$ in the three-strand braid group. For a word $w$ on these letters let $p,q$ be the respective counts and $m=p+q$. Use the ordinary strand orientations.

**Theorem.** Suppose $|p-q|\le1$, there are at least two cyclic runs of each letter, and $w$ is not a cyclic shift of $ABAB$. Suppose the absolute Alexander coefficients of the closure of $w$ are weakly unimodal. Then the closure of $w^n$ satisfies Fox's trapezoidal condition for every $n\ge2$. For all these powers the coefficients rise strictly to the middle, with only the symmetry-forced central equality in odd degree. The weak unimodality test on the original word need only be performed once.

This includes knot families of unbounded genus. For example take $w=A^3 B^3 AB$ and any $n\ge2$ prime to three. The induced permutation is a three-cycle raised to a power prime to three. The calculation below gives the initial absolute coefficients $1,3,5,7,5,3,1$ and degree $8n-2$ for the powers.

For background see [Azarpendar, Juhász and Kálmán](https://arxiv.org/abs/2406.08662) and [Cimasoni, Ferretti, Harper, Kohli and Tahar](https://arxiv.org/abs/2612.39215). We retain two traces simultaneously and prove positivity of their divided difference. The argument concerns powers and leaves the unrestricted alternating knot problem open.

## Two traces

Set $t=u^2$ and take the determinant-one matrices
$$
 M_A=u^{-1}\begin{pmatrix}t&1\\0&1\end{pmatrix},\qquad
 M_B=u^{-1}\begin{pmatrix}t&0\\t&1\end{pmatrix}.
$$
Write $T=\operatorname{tr}M_w$, $Z=u^{p-q}+u^{q-p}$ and $D=u^2-1+u^{-2}$. Let $C_n$ be defined by $C_n(v+v^{-1})=v^n+v^{-n}$. The centered Alexander polynomial at $-t$, with the exterior coefficients positive, is
$$
 F_n=\frac{C_n(T)-C_n(Z)}{D}.
$$
Indeed in the classical reduced Burau formula $\det(I-\rho(\beta))/(1+s+s^2)$ at $s=-t$, the two generators used here have matrices $uM_A$ and $u^{-1}M_B$. Divide the numerator by $-u^{n(p-q)}$ and the denominator by $t$ to center and choose sign. Centering permits half-integer exponents in $t$. The extreme terms of the trace come only from the constant diagonal paths, and $|p-q|<m$, so the top $u$-degree of $F_n$ is $mn-2$ with coefficient one. The coefficients are the absolute ones by alternation of Alexander signs for alternating links. For the example, $u^8T$ has coefficients $1,2,3,5,5,5,3,2,1$ in $t$.

Put $X_j=u^j+u^{j-2}+\cdots+u^{-j}$ for $j\ge0$. Call a sum with nonnegative integer multiplicities of these characters positive, allowing zero. We use
$$
 X_i X_j=\sum_{k=|i-j|,\,|i-j|+2,\ldots,i+j} X_k,
$$
by direct multiplication. For a symmetric Laurent polynomial of fixed parity, the multiplicity of $X_j$ is the coefficient at $u^j$ minus that at $u^{j+2}$. Thus positivity is weak unimodality for nonnegative symmetric coefficients. By hypothesis $F_1$ is positive and contains $X_{m-2}$.

The trace $T$ is positive by the circular fence theorem of [*Chainlink Polytopes and Ehrhart-Equivalence*](https://arxiv.org/abs/2211.08382) and the [symmetry theorem](https://arxiv.org/abs/2112.00518). Indeed $u^mT$ counts binary labelings around the cyclic word by number of ones. Order the two states as $1,0$. A step contributes $t$ for arrival at one and $1$ for arrival at zero. An $A$ forbids $0\to1$ and a $B$ forbids $1\to0$. These are exactly ideals of the circular fence with the indicated run lengths. The exceptional compositions $(a,1,a,1)$ and rotations would force $2|a-1|\le1$, leaving just the excluded word. There is one constant labeling at each extreme and at least two ways to place a single one, at the changes from $B$ to $A$. Hence $T$ contains $X_m$ and at least one additional $X_{m-2}$.

## A path comparison

Write $S_{-1}=0$, $S_0=1$, $S_{i+1}(x)=xS_i(x)-S_{i-1}(x)$ and set $S_{-2}=0$ by separate convention. For all $i\ge0$ the character sum
$$
 R_i=S_i(T)-S_{i-2}(T)
$$
is positive and contains $S_i(X_m)$ in the sense of character multiplicities.

To see this, take vertices $j\ge0$. Each copy of $X_b$ in $T$ gives a separately colored edge from $j$ to every $k$ in the decomposition of $X_j X_b$. Use one distinguished color $X_m$. Forbid two consecutive edges of this color going from any $j$ to $j+m$ and back. Counts of walks from zero of length $i$ ending at $k$ with no forbidden pair give the multiplicity of $X_k$ in $S_i(T)$. Indeed appending one step multiplies by $T$ and forbidden endings subtract exactly the counts at length $i-2$. The upward first step of a forbidden pair cannot complete another such pair.

Now prepend $0\to m-2\to0$ in one additional color $X_{m-2}$ to any allowed walk of length $i-2$. This injects into the allowed walks of length $i$ with the same endpoint, missing all walks using only the distinguished color. This proves the comparison, including the immediate cases $i=0,1$.

For $m\ge4$, $S_2(X_m)$ contains all even labels from $2$ to $2m$. For $i\ge3$, $S_i(X_m)$ contains **every** label of parity $im$ from zero or one to $im$. At length three the walks through even second vertices $2,4,\ldots,2m-2$ allow all third endpoints in the corresponding product intervals, since the second step was not an upward jump by $m$. These intervals cover from zero or one through $3m-2$. Three upward jumps reach $3m$. Inductively every target $k\ge m$ follows by appending an upward jump from $k-m$. For $0\le k<m$ choose the preceding vertex $m-k$. A step down from there to $k$ cannot be forbidden unless $k=0$. For $k=0$ we need a walk to $m$ whose last step was not $0\to m$. Choose the vertex two steps before the end to be $2$, available at length $i-2$ by parity and the preceding cases. Then $2\to m\to0$ is allowed. This proves the assertion.

## Recovering strictness

The elementary generating function for the divided differences is
$$
 \sum_{n\ge1}\frac{C_n(T)-C_n(Z)}{T-Z}z^{n-1}
 =\frac{1-z^2}{(1-Tz+z^2)(1-Zz+z^2)}.
$$
This follows by subtracting the two series with numerator $2-xz$ and denominator $1-xz+z^2$. Consequently
$$
 F_n=F_1\sum_{i=0}^{n-1} R_i S_{n-1-i}(Z).
$$
Here $S_j(Z)$ is either $j+1$ or $X_j$ since $|p-q|\le1$. All summands are positive and have the same parity. In particular the final summand contains $X_{m-2} S_{n-1}(X_m)$.

For $n=2$ the product $X_{m-2}X_m$ covers all even labels from $2$ through $2m-2$. Moreover $R_1=T$ also contains $X_{m-2}$, so the product with the leading character of $F_1$ supplies $X_0$ too. For $n\ge3$, multiply the intervals proved above by $X_{m-2}$. The resulting intervals overlap or touch in steps of two, reach $mn-2$, and start at zero or one since the original interval contains $m-2$ or a neighbor. Thus every possible character occurs. The coefficient difference interpretation proves strictness.

The two uses of positivity are distinct. The circular fence theorem treats the trace before division by $D$, while the walk injection treats the simultaneous change of the two traces under powering. The proof does not justify division by $D$ for an arbitrary initial word, or positivity of $S_j(Z)$ for arbitrary imbalance.
