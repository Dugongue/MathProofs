# Positive approximation from the distribution of matchings

## Statement

Let $r\ge2$ be fixed. A simple $r$-uniform hypergraph on $rn$ points has a variable for each edge. Let $P$ be a nonzero polynomial with nonnegative coefficients supported on matchings missing at most $b$ points, where $b=o(n)$. Coefficients need not be equal. Normalize them by $P(\mathbf 1)$ to obtain a random matching $M$.

Suppose there are fixed $0<\alpha,\rho,\lambda<1$ such that, for every partition $\mathcal B$ of the points into parts of size at most $\alpha rn$,
$$
\Pr\{X_{\mathcal B}(M)<\rho n\}\le e^{-\lambda n}. \tag{1}
$$
Here $X_{\mathcal B}$ counts edges meeting more than one part. The partition can have any number of parts. In particular (1) makes no assumption that all balanced bipartitions are crossed.

**Theorem.** There are constants $c,C>0$ depending only on $r,\alpha,\rho,\lambda$ such that the following holds for all sufficiently large $n$ and $0<h\le1$. A fan-in-two arithmetic circuit of size $s$ with addition, multiplication and nonnegative real constants computes $F$. Suppose
$$
K^{-1}P(x)\le F(x)\le KP(x)
\quad\text{for every } x\in\mathcal D_h^{E},\qquad K\ge1,
$$
where
$$
\mathcal D_h=\{1\}\cup\{\exp((2j-r)h/r):0\le j\le r\}.
$$
Then
$$
\boxed{\quad\log K\ge cnh^2\quad\text{or}\quad
\log(s+1)\ge cnh-C\log(n+1).\quad} \tag{2}
$$
For graphs the grid is exactly $\{e^{-h},1,e^h\}$. The circuit need not be homogeneous, multilinear or degree bounded. Size includes inputs. The statement concerns one deterministic circuit satisfying the comparison simultaneously at all the indicated points.

The proof separates two uses of the input range. Random signs detect vertex defects at scale $h^2$. Once those defects are small, suppressing edges between parts detects product structure at scale $h$.

## 1. Measuring defects without a degree bound

For an exponent vector $a$ write $u_v(a)=\sum_{e\ni v}a_e$ and
$$
D(a)=\sum_v|u_v(a)-1|.
$$
Sample a monomial of $F$ proportionally to its coefficient at the all-ones input. Let $\sigma_v$ be independent fair signs and put $z=h/r$. At $x_e=\exp(z\sum_{v\in e}\sigma_v)$ multiply the comparison by $\exp(-z\sum_v\sigma_v)$ and average. The contribution of a monomial becomes
$$
\prod_v\cosh(z(u_v(a)-1)).
$$
For each nonnegative integer $j$, $\cosh(jz)\ge\cosh(z)^j$ by the addition formula. A target matching contributes at most $\cosh(z)^b$. Using $F(\mathbf1)\ge P(\mathbf1)/K$ and Jensen's inequality gives
$$
\mathbb E_F D\le b+\frac{2\log K}{\log\cosh(z)}
\le b+ 6r^2 h^{-2}\log K. \tag{3}
$$
The last bound follows from $\cosh z\ge1+z^2/2$ and $\log(1+t)\ge t/(1+t)$ for $0\le z\le1$. Positivity is essential here. A monomial of very high degree incurs a penalty even if it uses few distinct variables.

## 2. A decomposition into small independent factors

Fix $\beta=\alpha/4$. Consider the sum of homogeneous components of $F$ of integer degrees in $[n/2,2n]$. This sum is a sum of at most
$$
T\le ((s+1)(n+1))^{C_0}
$$
products, each with at most $J=\lceil 6/\beta\rceil+1$ homogeneous factors of degrees at most $\beta n$. Here $C_0$ depends only on $\beta$. We take $n$ large enough that $\beta n>2$.

To prove this, keep the components through degree $2n$ at each gate. Products use convolution and sums act componentwise. The resulting homogeneous circuit has size $S=O((s+1)(n+1)^2)$. For an output of degree greater than $\beta n$ descend through sum gates by distributing over both children. At a product descend through a child of larger degree with a consistent tie rule, saving the sibling in the multiplier. Stop at the first gate of degree at most $\beta n$. Its degree exceeds $\beta n/2$. Group paths of descent ending at the same gate. This writes the output as a sum of at most $S$ products of one such gate and its accumulated context. The contexts are homogeneous monotone polynomials.

For clarity, all contexts can be computed together with $O(S)$ additional gates. Give the output context one. Process gates in reverse topological order, passing the context to both children of a sum and passing it times the sibling to the chosen child of a product. Sum incoming contributions and stop propagation at the indicated gates. This is a polynomial identity even if a subcircuit occurs in many places. Repeat on the context factor alone whenever its degree still exceeds $\beta n$. Each round removes more than $\beta n/2$ degree from a total of at most $2n$, and along any branch the circuit size grows by at most a constant factor per round. This proves the bounds, including the sum over degrees. Zero terms are omitted.

Within a product, coefficient sampling is equivalent to independently sampling each factor and adding the exponent vectors. This remains true when different tuples yield the same monomial.

## 3. From small defects to a partition

Put $\gamma=\min(\rho,\lambda)/2$. Choose $\delta>0$ so small that
$$
\delta<1/4,\qquad (2J+1)\delta<\gamma/4,\qquad
r\beta+\delta<\alpha r.
$$
Call a sample good when $D\le\delta n$. Put $\varepsilon=1/(10(J+1))$. If $\log K<cnh^2$ for sufficiently small $c>0$, (3), $b=o(n)$ and Markov's inequality give bad probability at most $\varepsilon/10$. Every good monomial occurs in the degree range above, since $|r\deg a-rn|\le D(a)$. By averaging, products with conditional bad probability at most $\varepsilon$ carry at least half the mass of $F$. Indeed excluded degrees have mass at most $\varepsilon/10$, and products exceeding the conditional bound have mass at most $1/10$.

Fix one such product with $j\le J$ factors. Take two independent tuples $A,B$ of factor draws. With probability at least $1-(j+1)\varepsilon$, the tuple $A$ and every tuple replacing just $A_i$ by $B_i$ are good. This follows from the union bound because each replacement has the original law. Fix a good reference tuple $A$ for which the conditional probability over $B$ is at least $9/10$. On that event the triangle inequality gives
$$
\|u(B_i)-u(A_i)\|_1\le 2\delta n
$$
for every $i$, since the other factors cancel.

Assign every point of positive incidence to any one factor reading it, and leave only uncovered points as singletons. Each factor receives at most $r\beta n$ points. Now at most $\delta n$ reference incidences are outside their assigned parts, by charging $k-1$ at incidence $k\ge1$. Use this partition $\mathcal B$.

Thus with probability at least $9/10$ the independently drawn product monomial $B$ has at most $(2J+1)\delta n$ incidences outside their factor parts. Every crossing edge consumes one such incidence, counted with multiplicity. This proves that one fixed partition captures most of this product's mass.

## 4. Suppression on the same grid

Give crossing edges weight $e^{-h}$ and all others weight one. By (1),
$$
P(x)/P(\mathbf1)\le e^{-h\rho n}+e^{-\lambda n}
\le 2e^{-2\gamma hn}.
$$
If the chosen product has mass fraction $w$ in $F$, then
$$
(9/10)w e^{-\gamma hn/4}\le F(x)/F(\mathbf1)
\le 2K^2 e^{-2\gamma hn}.
$$
Choose $c\le\gamma/8$ in addition to the restriction from (3). Since $h\le1$, each such product has mass at most $3e^{-\gamma hn}$. Their combined mass is at least $1/2$, so $T\ge e^{\gamma hn}/6$. The bound in Section 2 gives (2), decreasing $c$ if necessary. This completes the proof.

## Relation to exact lower bounds

The balanced product expansion is in the tradition of Jerrum and Snir, *Some exact complexity results for straight-line computations over semirings*, JACM 29 (1982). In an exact monotone computation a forbidden monomial cannot occur. Approximation on positive weights permits all monomials. The sign average and one-factor replacements above supply a quantitative substitute. [The corner test](Corners.md) gives a separate cancellation alternative for signed circuits. Division and input-dependent choices of circuits are outside this model.
