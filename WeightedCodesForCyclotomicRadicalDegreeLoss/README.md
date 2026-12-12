# Weighted binary codes determine the first failures of maximal radical degree

**Conditional written result.** Assume [OpenAI's effective truncated Vojta inequality, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex). This refines [the simultaneous radical-degree calculation](../SimultaneousRadicalDegreesOverMaximalAbelianExtensions/) by varying the finite cyclotomic base with the exponent.

Take multiplicatively independent nonzero rational numbers $w_1,\ldots,w_r$. Use pairwise nonassociate irreducible nonunit rational Laurent polynomials $P_1,\ldots,P_k$ and numbers
$$
a_j(t)=c_j(w^{v_j})^t\prod_{i=1}^k P_i(w^t)^{A_{ij}},\qquad 1\le j\le s,
$$
where $c_j$ are nonzero rationals and the $v_j$ are integral vectors. Assume the integer matrix $A$ has an integer left inverse. Let $C$ be its column code modulo two. Weight position $i$ by
$$
\lambda_i=h([w^u]_{u\in\operatorname{supp} P_i}),
$$
using absolute logarithmic projective height. All weights are positive. Write $D_b$ for the minimum total weight of the union of supports of a $b$-dimensional subcode of $C$.

Let $L_m=\mathbb Q(\mu_m)$. For each $1\le b\le s$ let $m_b(t)$ be the least positive $m$ with
$$
[L_m(a_1(t)^{1/m},\ldots,a_s(t)^{1/m}):L_m]\le m^s/2^b.
$$
For all sufficiently large integer $t$ these minima exist and
$$
\log m_b(t)=D_b t+o_{\rm eff}(t).
$$
Thus the full list of exponential thresholds is the list of weighted generalized Hamming weights. The error is effective for every prescribed positive tolerance after division by $t$.

## Which relations can be lost?

Take a fixed finite set $S$ of primes containing two and all supports of the nonzero coefficients, the $c_j$ and the $w_i$. By [the exclusive prime estimate, §2](../SimplePrimeDivisorsAndEffectiveHadamardQuotients/), the primes outside $S$ of order one in $P_i(w^t)$ and order zero in every other factor have log product $\lambda_i t+o_{\rm eff}(t)$. Call these primes $U_i(t)$. The sets are disjoint and eventually nonempty.

If $\prod_j a_j(t)^{e_j}$ is an $m$th power in $L_m$, descent to the rationals modulo torsion in the linked radical calculation gives $Ae=0$ modulo $m/\gcd(m,2)$ by these primes. The left inverse gives the same for $e$. Hence for odd $m$ the degree is maximal by Kummer theory. For even $m$ all elements of the relation kernel modulo $m$ have the form $(m/2)x$ with $x\in\mathbb F_2^s$. Such a vector lies in the kernel precisely when
$$
\sqrt{\prod_j a_j(t)^{x_j}}\in L_m.
$$
Indeed the displayed square root raised to the $m$th power gives the required product, and any other root differs by an element of $\mu_m$. Use representatives zero and one for $x$. The test is a linear condition over the binary field since changing representatives adds squares. By the [Kummer pairing](https://websites.math.leidenuniv.nl/algebra/localfields.pdf#page=56), the degree loss factor is exactly two to the dimension of this kernel.

## Lower bound

Suppose the loss is at least $2^b$. Choose a $b$-dimensional subspace of the kernel and let $J$ be the support of its image under $A$ modulo two. For each $i\in J$ some tested rational product has odd valuation at every prime of $U_i(t)$. Each such prime ramifies in the quadratic field of the square root, since otherwise its valuation could not halve. It therefore divides $m$, since adjoining roots of unity is unramified outside the primes dividing their order, as seen from the separable reduction of $X^m-1$. Summing log products over the disjoint sets gives at least $D_b t-o_{\rm eff}(t)$ for $\log m$.

## Matching construction

Choose a subcode attaining $D_b$ with support $J$. Take $m$ equal to eight times the product of all odd primes in $S$ or occurring outside $S$ with positive order in some $P_i(w^t)$ for $i\in J$. Each corresponding binary input product has even orders away from this list and two, including at primes of factors occurring to even powers. Its square root therefore belongs to $L_m$. Indeed $L_m$ contains $i=\sqrt{-1}$ and $\sqrt2$, and for each listed odd prime $p$ it contains $\sqrt p$ by the quadratic Gauss sum. Explicitly $G=\sum_{a\bmod p}(\frac ap)\zeta_p^a$ satisfies $\bar G=(\frac{-1}p)G$ and $G\bar G=p$ by summing first over the nonzero second index at fixed ratio of indices. The required loss follows.

For each $i$ the total log product outside $S$ counted with multiplicity is at most $\lambda_i t+O(1)$. By the product formula it is the sum of log absolute values of $P_i(w^t)$ at infinity and $S$, bounded by the sum of log maxima of the participating monomials plus a fixed constant. This gives the matching upper bound. All weights are logs of positive rationals by rational projective coordinates, so the finite optimization is exact.

For instance take $w=2$, the factors $X-1,X+1,X+3$ and the columns $(1,1,0),(0,1,1)$. All weights are $\log 2$. Every nonzero codeword uses two positions and the whole code uses three. The first loss of a factor two occurs at $4^{t+o(1)}$, and the first loss of a factor four at $8^{t+o(1)}$.
