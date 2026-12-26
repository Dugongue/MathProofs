# Rank-one tree behaviors with homogeneous answers of varying degrees

Let $R=k[x_1,\ldots,x_d]/(x_1,\ldots,x_d)^h$, with $k$ any field and $d,h\ge1$. Suppose each observed answer of a sorted multilinear tree system is zero or homogeneous, with the degree allowed to vary arbitrarily between observed terms. Assume every Hankel matrix has inner rank at most one over $R$.

**Theorem 1.** There is a single free realization in which every sort has rank at most $\lfloor(h+1)/2\rfloor$. The sharper bound at a nonzero sort $s$ is
$$
\min\{r_s+1,\ h-r_s-s_s\},
$$
where $r_s,s_s$ are minimum orders of the term and context factors in any rank-one factorization at that sort. The result also applies to prescribed transition bonds when the same hypotheses hold in the expanded signature.

**Theorem 2.** With one sort and just one constant, the bound improves to $\lfloor(h+2)/3\rfloor$ for any number of operations of arbitrary positive arity and any number of observations. It is sharp for $d\ge2$, even with a unary operation and a single observation. In particular the extremal bound applies to arbitrary finite alphabets of word transitions starting from one initial state.

The operation labels need no prescribed degree shifts. We recover shifts from the answers, then group terms by successive least common multiples of denominators. The number of distinct denominators, rather than the number of terms, controls the state rank.

## 1. Setup and normalized rows

A ground term uses operations of a fixed finite sorted signature, with constants counted as nullary operations. An observed context has one unfilled child or root of the indicated sort and a scalar observation at the outside. The Hankel matrix $H_s$ pairs terms and contexts by substitution. A free realization uses finite free $R$-modules as states, multilinear operations and linear observations reproducing all the answers.

Inner rank at most one means every finite submatrix factors through $R$. This gives one factorization of the entire matrix. Each finite row list is faithfully detected on finitely many columns by intersecting coordinate kernels on its finite-dimensional $k$-span over all scalar multiples by $R$. Thus the $R$-span of the list has $k$-dimension at most $\dim_k R$. This uniform bound gives finite generating row and column lists. Factor their finite intersection matrix and extend the factors by the same linear combinations. If $H_s$ is zero use the zero state. Any observed term passing through such a sort has zero answer by the definition of a context. Operations involving such a sort may be set to zero and ignored in what follows.

Work in the ordinary polynomial ring $S=k[x_1,\ldots,x_d]$ and its fraction field. We identify nonzero homogeneous answers with their unique representatives below degree $h$. Fix a nonzero sort and temporarily suppress its index. Write
$$
H(t,c)=u_t v_c,\qquad
r=\min_t\operatorname{ord}u_t,\quad s=\min_c\operatorname{ord}v_c,\quad
a=r+s,\quad L=h-a.
$$
Here order is least nonzero total degree, infinite at zero. Products of order sum below $h$ have precisely that order. Choose a term $t_0$ and context $c_0$ attaining the minima. Write $U,V$ for the respective leading homogeneous factors. The answer $H(t_0,c_0)$ is $UV$ by homogeneity and is nonzero.

Call a term visible if $H(t,c_0)\ne0$. This is equivalent to having some nonzero observation in context. For a visible term set
$$
\alpha_t=H(t,c_0)/(UV),\qquad w(t)=\deg\alpha_t=\operatorname{ord}u_t-r.
$$
Thus $0\le w(t)<L$, and $\alpha_t$ is the leading form of $u_t$ divided by $U$. In particular its reduced denominator divides $U$. The ratio at $t_0$ is one. For any context $c$, $H(t,c)$ is zero if $H(t_0,c)=0$. Otherwise it is
$$
\alpha_t H(t_0,c)
$$
when the displayed degree is less than $h$, and zero when that degree reaches $h$. Indeed the product of leading forms gives the entire answer whenever nonzero. This rule concerns actual terms and contexts, so no multiplication of arbitrary fractions in the truncated ring is needed.

## 2. Local degree shifts

For an operation $f$ with child sorts $s_1,\ldots,s_b$ and output $p$, insert the chosen minimum terms in every position. If the result is invisible, set the operation to zero. It can never yield a visible term, by replacing the minimum terms one at a time using the context rule. Otherwise denote the resulting normalized ratio by $c_f$ and its degree by $e_f$. This includes constants.

For visible children the resulting term is visible exactly when
$$
e_f+\sum_j w(t_j)<L_p.
$$
In that case its ratio is $c_f\prod_j\alpha_{t_j}$ and its weight is the displayed sum. This follows by the same successive replacements with the minimum output context. In addition
$$
a_p+e_f\ge a_{s_j}
$$
for each input, since the initial nonzero observed value is also an answer at that input sort. Hence $e_f+L_{s_j}\ge L_p$.

It is useful to continue the product and sum rules formally for every term avoiding zero operations, even at high degrees. Such a term is visible exactly when its formal weight is below its own cap $L_p$. Indeed a child reaching its cap forces the parent to reach its cap by the last inequality, and all formal degrees are nonnegative.


## 3. A finite chain of denominators

At each nonzero sort let $D_i$ for $0\le i<L$ be the least common multiple in $S$ of the reduced denominators of all visible ratios of weight at most $i$. Choose representatives up to scalars once and for all. These are homogeneous polynomials dividing $U$. Even for infinitely many terms the least common multiple exists since only bounded powers of the finitely many irreducible factors of $U$ can occur. The chain is increasing by divisibility and therefore has at most $\min\{r+1,L\}$ distinct members. For each distinct member $D$ let $i(D)$ be its first index. Give the sort a free basis with one vector $b_D$ for each distinct member.

For a nonzero operation $f$ on an input tuple $b_{D_1},\ldots,b_{D_b}$ set
$$
j=e_f+\sum_l i(D_l).
$$
If $j\ge L_p$, take zero. Otherwise let $D'$ be the member at index $j$ on the output chain, and use the transition
$$
(b_{D_1},\ldots,b_{D_b})\longmapsto
\frac{c_f D'}{\prod_l D_l}\, b_{D'}. \tag{1}
$$
The coefficient is a polynomial. To prove this fix an irreducible polynomial $\pi$ and denote its valuation by $\nu$. Among terms of weight at most $i(D_l)$ the minimum $\nu(\alpha)$ equals $-\nu(D_l)$. This uses the presence of the reference ratio one. Choose a term attaining the minimum independently at every child. Their joint term is visible and has weight at most $j$, so its ratio has valuation at least $-\nu(D')$. The product rule proves nonnegative valuation in (1) for this $\pi$. This works for every irreducible, proving the assertion by unique factorization. The empty tuple uses the same argument for a constant. Reduce these polynomials in $R$ and extend multilinearly.

For a bare observation $o$ on the sort write $P=H(t_0,o)$. If it is zero, use zero. Otherwise the coefficient at $b_D$ is zero when $\deg P+i(D)\ge h$, and $P/D$ in the other case. This quotient is a polynomial, since $P\alpha_t$ is polynomial for every term of weight at most $i(D)$ in that case.

To verify evaluation, first work with the polynomial arrays before reducing them. A term avoiding zero operations and never encountering a zero transition has state
$$
D\alpha_t\, b_D,\qquad i(D)\le w(t),
$$
where both the ratio and weight now use the formal product and sum rules. Induction follows by cancellation in (1) and $i(D')\le j$. Any term encountering a zero transition is invisible by the cap criterion and the inequality for first indices. Thus a visible term has the indicated state, and a nonzero observation prescribed by the behavior is reproduced exactly. If the corresponding observed degree reaches $h$, a nonzero observation coefficient still gives zero after reduction. For an invisible term with a surviving formal state, $w(t)\ge L$ and every nonzero $P$ has degree at least $a$, so once again the observation vanishes modulo the truncation. This proves the realization claim.

The chain bound and $r+s+L=h$ give $2\min\{r+1,L\}\le h+1$. Internal bonds are handled by introducing a separate sort at each edge of a prescribed transition layout, oriented toward the output, with fresh operations at its local vertices. Complete observed terms expand and contract uniquely. Applying the construction to this signature under the stated assumptions proves Theorem 1.

## 4. A second bound from a single constant

Suppose now there is just one sort and one constant. If the behavior is nonzero, the chosen minimum term has weight zero. Every subterm then has weight zero by nonnegativity, so the constant itself can be chosen as $t_0$. For any visible term $t$, take the observed tree obtained by applying $c_0$ to $t$ and leave a hole at one occurrence of this constant inside $t$. Call the resulting context $c$. We have
$$
H(t,c_0)=H(t_0,c).
$$
Consequently $\alpha_t$ is also the leading form of $v_c$ divided by $V$. Its reduced denominator divides both $U$ and $V$. Every chain member now divides their greatest common divisor. The rank bound improves to $\min\{r+1,s+1,L\}$, which is at most $\lfloor(h+2)/3\rfloor$.

For sharpness put $N=\lfloor(h+2)/3\rfloor$, $r=N-1$ and $s=h-N-r\ge N-1$. Use one unary letter, with answer at depth $j$ given by
$$
a_j=x_1^{r+s-j}x_2^{2j}\quad(0\le j<N),\qquad a_j=0\quad(j\ge N).
$$
The Hankel matrix factors as the product of the lists $x_1^{r-i}x_2^{2i}$ and $x_1^{s-j}x_2^{2j}$ for indices below $N$, extended by zeros, since index sums at least $N$ give total degree at least $h$ or a zero factor. A free state of rank $b<N$ would give a monic recurrence of order $b$ by Cayley–Hamilton. This would express $a_b$ in the ideal of the preceding terms, impossible by its strictly smaller $x_1$ exponent and its degree below $h$. A zero state is ruled out by $a_0\ne0$. This proves Theorem 2. $\square$

For the unary problem without the homogeneity assumption see [rank-one Hankel extrema on truncated normal cones](../NormalConeHankelExtrema/README.md). The denominator chain here accommodates branching and distinct sorts while assuming homogeneity separately for each answer.
