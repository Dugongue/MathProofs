# Detecting transcendence by counting capacities

Fix a nonempty finite simple graph $F$ of order $v\ge 2$. Write $a_i=\alpha(F^{\boxtimes i})$, with $a_0=1$. The strong product has a distinguishing pair of words whenever they have distinct nonadjacent letters in some common position. Independence numbers are supermultiplicative by concatenation, so the Shannon capacity is

$$
\lambda=\Theta(F)=\sup_{i\ge1}a_i^{1/i}=\lim_{i\to\infty}a_i^{1/i}.
$$

The limit follows by repeating any fixed block and filling the remainder. We count values generated from $F$ and one vertex using disjoint union and strong product. Only the final order is bounded. All logarithms are natural.

## The growth dichotomy

Let $D_F(N)$ count distinct capacities in this family on at most $N$ vertices. Put $u=\log N$.

**Theorem 1.** If $\lambda$ is transcendental, then

$$
\log D_F(N)=\frac{u^2}{2\log v}-\frac{u\log u}{\log v}+O_v(u).
$$

If $\lambda$ is algebraic, write its primitive irreducible polynomial over the integers as $h$, of degree $d$ with positive leading coefficient $a$. List its complex roots as $\lambda_1,\ldots,\lambda_d$. Define

$$
\kappa=d+\frac{\log a+\sum_{j=1}^d\log\max(1,|\lambda_j|/v)}{\log v}.
$$

Then

$$
D_F(N)=\Theta_F(N^\kappa),
$$

where the right side denotes two-sided bounds by constant multiples. In particular a single finite graph has transcendental capacity exactly when its generated family has no polynomial bound on the number of capacities.

**Reduction to polynomials.** Distributing the product over disjoint unions gives precisely the graphs $P(F)$ for nonzero $P\in\mathbb Z_{\ge0}[X]$, with the constant one denoting one vertex. The order is $P(v)$ and the capacity is $P(\lambda)$. Indeed, in the $n$th power, writing $P(X)^n=\sum_i c_iX^i$, the independence number is $\sum_i c_i a_i$. This is at most $P(\lambda)^n$. For any $0<t<\lambda$ there exists $b_t>0$ such that $a_i\ge b_t t^i$ for all $i$, by convergence of the roots. Thus the lower bound is $b_tP(t)^n$, proving equality on taking roots and sending $t$ to $\lambda$.

### Transcendental case

Every polynomial gives a distinct value. Its degree is at most $L=\lfloor\log_v N\rfloor$. For $\beta=u/N$ the number, including the zero polynomial, is bounded by

$$
e^{\beta N}\prod_{i=0}^L (1-e^{-\beta v^i})^{-1}.
$$

Indeed sum $e^{\beta(N-P(v))}$ over all nonnegative coefficient vectors. For $i\le J=\lfloor\log_v(1/\beta)\rfloor$ the log of the corresponding factor is $\log(1/\beta)-i\log v+O(1)$, by $x/2\le1-e^{-x}\le x$ for $0<x\le1$. The remaining logs have bounded sum since $\beta v^{J+1}>1$ and the arguments grow geometrically. Summation gives

$$
\log D_F(N)\le\frac{(\log(1/\beta))^2}{2\log v}+O_v(u).
$$

For the lower bound allow independent digits $0\le c_i\le N v^{-i}/(L+1)$ for $0\le i\le L$. Their total cost is at most $N$. The log of the number including zero is at least

$$
\sum_{i=0}^L\max(0,\log(N/(L+1))-i\log v).
$$

The same arithmetic progression sum gives the stated two terms, and omitting zero has negligible effect.

### Algebraic case

Use the rational basis $1,\lambda,\ldots,\lambda^{d-1}$ of $\mathbb Q(\lambda)$ and let $u_i\in\mathbb Q^d$ represent $\lambda^i$. Extend the coordinate space to $\mathbb R^d$. For $L\ge d-1$ the lattice

$$
\Lambda_L=\sum_{i=0}^L\mathbb Z u_i
$$

contains $\mathbb Z^d$ with index $a^{L-d+1}$. For each $i\ge d$ adjoining $u_i$ increases the index by $a$. The shifted polynomial $X^{i-d}h$ gives the required relation with leading coefficient $a$. Conversely, every integral polynomial vanishing at $\lambda$ is divisible by $h$ over the integers by Gauss's lemma, so its leading coefficient is divisible by $a$.

For the upper bound take $L=\lfloor\log_v N\rfloor$. For each conjugate,

$$
|P(\lambda_j)|\le N\max(1,|\lambda_j|/v)^L .
$$

The map to real embeddings and real and imaginary parts of one embedding from each nonreal conjugate pair is an invertible real linear map, by the Vandermonde determinant. In these coordinates the bounds give a box, with a nonreal pair contributing two real side lengths. In each coset of $\mathbb Z^d$ surround the points by disjoint unit cubes in the original coordinates. Their images enlarge each box side by at most a fixed constant. Multiplying the resulting volume bound by the number of cosets gives

$$
D_F(N)\le C_F\, a^L N^d \prod_j\max(1,|\lambda_j|/v)^L.
$$

For the lower bound use $L=\lfloor\log_v N\rfloor-C$ with a fixed sufficiently large positive integer $C$. Let $k$ be the number of conjugates of modulus greater than $v$. Take the following $d$ column indices, with an empty range omitted,

$$
S=\{0,\ldots,d-k-1\}\ \cup\ \{L-k+1,\ldots,L\}.
$$

Write $H$ for the sum of absolute coefficients of $h$. For $0\le i\le L$ put

$$
w_i=4H+\mathbf 1_{\{i\in S\}}\frac{N}{2d v^i}.
$$

Then $\sum_i w_i v^i\le N$, since $4H\sum_i v^i\le N/2$ by choosing $C$ large. Consider the convex set

$$
Z=\left\{\sum_{i=0}^L x_i u_i \ \middle|\ w_i/4\le x_i\le3w_i/4\right\}.
$$

Every point of $\Lambda_L\cap Z$ is realized by admissible integer digits. Indeed let $x$ be such a real lift and $y$ an integral lift. Their difference as a polynomial is $hR$ for a real polynomial $R$ of degree at most $L-d$, since the vectors of coefficients of $X^j h$ are independent and span the real kernel by dimension. Round the coefficients of $R$ to nearest integers and add the resulting multiple of $h$ to $y$, using the sign $x-y=hR$. The new lift differs from $x$ coordinatewise by at most $H/2$. This puts all digits in $[0,w_i]$.

Each coset of $\mathbb Z^d$ contributes at least $2^{-d}\operatorname{vol}(Z)$ lattice points of $Z$. In fact, shrink $Z$ by one half about its center. Rounding any point of the smaller set to the coset changes each of the first $d$ coordinates by at most $1/2$ in the original basis. The corresponding first $d$ digit intervals have enough margin since $w_i/8\ge1/2$. Thus unit cubes about the coset points in $Z$ cover the smaller set.

It remains to bound the volume. Vary just the $d$ selected digits, fixing the others at the centers of their intervals. The volume is at least

$$
\left|\det(u_i)_{i\in S}\right|\prod_{i\in S}(w_i/2).
$$

In the matrix of all complex embeddings the selected columns are $(\lambda_j^i)_j$. Its determinant differs from the determinant above by a fixed nonzero factor. Expand along the last $k$ columns. The term selecting exactly the $k$ large conjugates has size a fixed positive constant times

$$
\prod_{|\lambda_j|>v} |\lambda_j|^{L-k+1},
$$

because both remaining determinants are Vandermonde determinants. Every other term is exponentially smaller in $L$, since replacing any selected large conjugate by an omitted one costs a fixed ratio strictly below one. When $k=0$ the determinant is already constant. Consequently

$$
\operatorname{vol}(Z)\ge c_F N^d\prod_j\max(1,|\lambda_j|/v)^L.
$$

Here the factors $v^{-i}$ in the selected widths cancel the corresponding powers of $v$ up to fixed constants. Counting all cosets and using the lift argument gives the matching lower bound. This proves Theorem 1.

## Fixing the order and independence number

Fix $0<\rho<1$ and put $r=\lfloor\rho N\rfloor$. Allow a final step adding universal vertices, adjacent also to each other. Count capacities of the resulting connected diameter-two graphs of order exactly $N$ with independence number $r$. Call this number $D_{F,\rho}(N)$. The final step preserves every independence number of a strong power. Replace universal letters by any one original letter, since no distinguishing position ever uses a universal letter. The resulting words are still pairwise distinguished.

**Theorem 2.** The transcendental estimate of Theorem 1 is unchanged for $D_{F,\rho}$. In the algebraic case it is $\Theta_{F,\rho}(N^\kappa)$ unless the minimal polynomial $h(X)=\sum_j h_jX^j$ annihilates the whole sequence,

$$
\sum_j h_j a_{i+j}=0\quad\text{for every }i\ge0.
$$

In that exceptional case $D_{F,\rho}(N)=\Theta_{F,\rho}(N^{\kappa-1})$.

**Proof.** Define $A(P)=\sum_i [X^i]P\,a_i$ on integer polynomials. For nonnegative coefficients this is precisely $\alpha(P(F))$. Choose $M=\lfloor\epsilon N\rfloor$ with $\epsilon>0$ small enough that $M\le r$ and $M+r<N$ for large $N$. For every $P(v)\le M$ with nonnegative coefficients, replace $P$ by $P+r-A(P)$. This gives the right independence number with room for universal padding. For transcendental $\lambda$ distinct zero-constant polynomials remain distinct after this change. Restricting to $P=XQ$ costs only the constant factor $v$ in the budget. Replacing $N$ by a fixed positive fraction in the logarithmic estimate changes only the $O_v(u)$ error, with the constant now also depending on $\rho$.

For algebraic $\lambda$ first suppose the annihilation condition fails. There is a fixed integral polynomial $B$ vanishing at $\lambda$ with $A(B)=b>0$, obtained by taking a signed shift of $h$. Write $B=B_+-B_-$ with both parts nonnegative. Choose one polynomial per capacity up to order $M$. At least $D_F(M)/b$ representatives have $A(P)$ in a common residue class modulo $b$. Let $s$ be the largest $A(P)$ among them, put $J=\lceil M/b\rceil$, and for each of them set $j=(s-A(P))/b$. Replace it by

$$
P+jB_++(J-j)B_-.
$$

The capacities have all increased by the same amount, and each independence number has become $s+JA(B_-)$. The order is $O_F(M+1)$. Taking $\epsilon$ sufficiently small lets us fill the remaining independence deficit with a common number of isolated vertices and pad to $N$ with at least one universal vertex. This proves the full-order bound.

Finally suppose annihilation holds. Equal capacities imply equal $A$-values since integral differences are divisible by $h$. Graphs of independence $r$ cannot have two distinct capacities differing by an integer, since a constant polynomial of value $j$ has $A$-value $j$. Adding each of $0,\ldots,N$ isolated vertices to the original polynomials before universal padding thus gives $(N+1)D_{F,\rho}(N)$ distinct capacities at order at most $2N$. Conversely, among representatives of $D_F(M)$ values there are at most $M+1$ different independence numbers. Pick a largest group and fill with isolated and universal vertices as before. Theorem 1 gives the two required bounds. $\square$

The condition of Theorem 2 fixes the one-use number. It need not fix the collection of maximum independent sets.

## Several generators

Let $F_1,\ldots,F_s$ be a fixed nonempty list of graphs of orders $v_i\ge2$ with capacities $\lambda_i$. Assume

$$
\Theta\left(\mathop{\boxtimes}_{i=1}^s F_i^{\boxtimes e_i}\right)
=\prod_i\lambda_i^{e_i}\qquad(e_i\ge0).
$$

No similar hypothesis on disjoint unions is needed. Denote by $D(N)$ the number of distinct capacities generated from the list and one vertex using disjoint union and strong product, at order at most $N$.

**Theorem 3.** If $t$ is the transcendence degree of $\mathbb Q(\lambda_1,\ldots,\lambda_s)$ over $\mathbb Q$, then

$$
\log D(N)=\Theta_{F_1,\ldots,F_s}\big((\log N)^{t+1}\big).
$$

**Proof.** Capacities of nonnegative polynomials in the graphs are their evaluations at the $\lambda_i$. For an upper bound expand every power into monomials and apply the hypothesis. For the reverse bound use the fact that for any fixed finite disjoint union of graphs $B_j$ and $0<t_j<\Theta(B_j)$, there are $0<c_j\le1$ with $\alpha(B_j^{\boxtimes m})\ge c_j t_j^m$ for every $m\ge0$. For each component pattern concatenate the codes for the different components. Summing over patterns gives at least $(\prod_j c_j)(\sum_j t_j)^n$ words. Taking roots and letting the $t_j$ increase to the capacities proves the lower bound.

For the counting lower bound choose $t$ algebraically independent generators from the list. Take all monomials in them of degree at most $\lfloor c\log N\rfloor$ for a sufficiently small positive $c$. Each has order at most $N^{1/4}$. There are $\Theta((\log N)^t)$ monomials, including the constant. Give each an arbitrary integer coefficient between zero and $\lfloor\sqrt N\rfloor$. The total order is at most $N$ for large $N$ and all evaluations are distinct. Discard the all-zero choice.

For the upper bound the full field is a finite extension of the rational function field in these $t$ generators, since the other finitely many generators are algebraic over it. Choose a basis starting with one. All multiplication matrices for the $\lambda_i$ have entries in the rational function field. Multiply them by a single common nonzero integer polynomial $Q$ in the $t$ variables to make every entry an integer polynomial. The degree of an admissible polynomial in the graphs is at most $L=\lfloor\log_2 N\rfloor$, and its coefficient sum at most $N$. Thus, after multiplying its evaluated field element by $Q^L$, all basis coordinates are integer polynomials of degree $O(L)$ and coefficient absolute sum at most $NC^L$ for a fixed $C$. Indeed each monomial uses a product of at most $L$ cleared matrices and enough further factors $Q$ to reach $L$. Entrywise coefficient absolute sums are submultiplicative under polynomial multiplication and the matrix dimension is fixed.

There are $O((1+L)^t)$ integer coefficients to specify, each of size $N^{O(1)}$. This proves the matching upper bound. $\square$

These growth tests leave the existence of a transcendental example open. They express the arithmetic question in terms of numbers of graph capacities. The [smoothing argument](Smoothing.md) gives a different criterion using independence numbers of one enlarged graph.
