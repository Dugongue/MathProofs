# Mixed generating degrees and successive Lefschetz maps

Let $R=k[x_1,\ldots,x_n]$, where $n=m+1\ge2$ and $k$ is any infinite field. Write $N_j=\binom{j+m}{m}$ for $j\ge0$ and zero otherwise. Let $d=\min_i d_i\ge1$ and $A=R/(f_1,\ldots,f_r)$ for general forms of degrees $d_i$.

## A mixed-degree cutoff

For $d\le T\le2d-1$ call an index active when $d_i\le T$ and set
$$
 e_i=T-d_i,\qquad h_i=2d_i-T.
$$
For active indices use the scalar test
$$
 e_i(m+1-2h_i)\le h_i(h_i-1). \tag{1}
$$
Define the weight $w_i(T)$ to be zero for an inactive index, $N_{e_i}/N_T$ for an active index passing (1), and $2^{-m}$ for an active index failing (1). Let $\tau$ be the first $T$ in the indicated interval at which a generator of degree $d$ fails (1). If no failure occurs, set $\tau=2d-1$.

**Theorem.** For every degree list the map
$$
 M_T: \bigoplus_i R_{T-d_i}\longrightarrow R_T,\qquad
 (a_i)\longmapsto\sum_i a_i f_i
$$
has maximal rank for $0\le T<\tau$. At any $d\le T\le2d-1$ it is surjective if $\sum_i w_i(T)\ge1$. In particular, if
$$
 \sum_i w_i(\tau)\ge1, \tag{2}
$$
then
$$
 H_A(z)=\left[\frac{\prod_i(1-z^{d_i})}{(1-z)^n}\right]_+,
$$
where the first nonpositive coefficient and every later coefficient are set to zero.

**Proof.** Work over an algebraic closure. For $0\ne\lambda\in R_T^*$ let $K_j$ be the left kernel of the pairing $(a,b)\mapsto\lambda(ab)$ on $R_j\times R_{T-j}$, and let $k_i$ be its rank at $j=e_i$. For each active index the [downset bound and its scalar-test case](AllDegrees.md), applied to the [compressed leading monomials](Proof.md) of $K_{e_i}$, give
$$
 \operatorname{codim}_{R_T}(K_{e_i} K_{d_i})\le k_i/w_i(T).
$$
Indeed when (1) fails, $N_T/N_{e_i}<2^m$ by strict increase of the ratio to its limit at fixed $h_i$. The tangent calculation by bordered minors bounds the dimension of each simultaneous projective rank stratum by $C-1$, where $C=\min_i k_i/w_i(T)$ over active indices. Its incidence with tuples admitting that annihilator therefore has dimension at most
$$
 a-1+C-\sum_i k_i
 \ \le\ a-1+C\left(1-\sum_i w_i(T)\right),
 \qquad a=\sum_i N_{d_i},
$$
with ranks summed only over active indices. This proves the surjectivity assertion by projection.

If all active indices pass (1), then $C\le N_T$. When the weights sum to less than one, the preceding bound gives general projective annihilator dimension at most $N_T-\sum_i N_{e_i}-1$ by the fiber dimension theorem, hence injectivity. For $T<\tau$ every active index passes. Indeed increasing $d_i$ decreases $e_i$ and increases $h_i$, so a failure would also occur at the smallest degree since failure requires a positive factor $m+1-2h_i$. The case $T<d$ is automatic. The finitely many rank assertions hold simultaneously by openness and remain valid over any infinite field.

Under (2) the quotient vanishes from $\tau$ on. Each weight is at most $N_{T-d_i}/N_T$, and through $\tau<2d$ the formal coefficients are exactly $N_T-\sum_i N_{T-d_i}$. This proves the formula. $\square$

For example, take fifteen sextics and two septics in five variables. At $T=9$ all active indices pass (1), as they do for smaller $T$, and the quotient dimension is $715-15\cdot35-2\cdot15=160$. At $\tau=10$ the weight sum is $15/16+70/1001>1$, giving the first zero and the full series. The example uses fewer than sixteen generators of least degree.

## Hyperplanes and flags

**Corollary.** Let $n\ge3$ and fix a nonzero linear form $\ell$. Apply the preceding cutoff and weights in $n-1$ variables, with the same degrees. Multiplication $A_{T-1}\xrightarrow{\ell} A_T$ has maximal rank for every $1\le T<\tau$ and in every degree if (2) holds in those variables.

For equal degrees $d\ge1$ and $r\ge 2^{n-2}$ this maximal rank conclusion holds in every degree. In fact it holds successively along any fixed ordered basis of linear forms, for a general tuple of generators chosen after fixing the basis. In particular, if $r\ge\max(n,2^{n-2})$ then the general quotient is Artinian and has the weak Lefschetz property at each step along the flag.

**Proof.** Restrict the generators modulo $\ell$. Their images are general, since restriction in each degree is a surjective linear map. If the restricted multiplication map by the tuple is onto at $T$, then $(A/\ell A)_T=0$, giving surjectivity of multiplication by $\ell$. If the restricted map is injective, any equality $\ell g=\sum_i a_i f_i$ in degree $T$ forces every $a_i$ to vanish modulo $\ell$. Dividing by $\ell$ gives $g\in(f_1,\ldots,f_r)$, proving injectivity. Once the restricted quotient vanishes it stays zero. This proves the first assertion.

In the equal-degree case [the all-degree theorem](AllDegrees.md) gives maximal rank of the restricted multiplication map up to its first surjection, since the threshold there is $2^{n-2}$. At every further restriction to at least two variables the required count only decreases. The final one-variable ring modulo the restricted forms is $k[x]/(x^d)$, in which multiplication by $x$ has maximal rank throughout. All the required nonempty opens meet since the flag is finite. When $r\ge n$ the general quotient is Artinian by specialization of the first $n$ forms to pure powers of distinct variables and openness of surjectivity in degree $n(d-1)+1$. $\square$

The hyperplane implication is classical. See Migliore, Miró-Roig and Nagel, [On the Weak Lefschetz Property for Powers of Linear Forms](https://arxiv.org/abs/1008.2149), and the unequal-degree argument in [Fröberg’s Conjecture in Large Degree](https://hexagonmath.org/2612.06320v1). Here the count $2^{n-2}$ works in every degree and every characteristic. The flag assertion concerns successive quotient rings. It does not assert maximal rank for higher powers of one linear form.