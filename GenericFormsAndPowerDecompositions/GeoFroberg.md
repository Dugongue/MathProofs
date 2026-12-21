# A uniform interval for Fröberg's conjecture, including unequal degrees

Let $R$ be the polynomial ring in $n\ge5$ variables over an infinite field of arbitrary characteristic. Set $N_j=\binom{j+n-1}{n-1}$ for $j\ge0$ and zero otherwise.

**Theorem.** For a general list of forms of prescribed degrees $d_i\ge d\ge1$, generating an ideal $I$, we have
$$
        \dim (R/I)_t=\max\bigg(0,N_t-\sum_i N_{t-d_i}\bigg),
        \qquad 0\le t\le\lfloor 7d/6\rfloor .
$$
In particular Fröberg's entire predicted Hilbert series holds if the right side reaches zero in this interval. For example **$7^{n-1}$ or more generators of the least degree suffice**, with any number of further generators in arbitrary higher degrees. Indeed for $e=\lfloor d/6\rfloor$, every ratio $(d+e+i)/(e+i)$, $1\le i<n$, is at most seven. In the asserted interval no term involving two different generators occurs in the alternating prediction, and once the quotient vanishes it stays zero.

The proof combines infinitesimal linear algebra on rank loci with a product bound for two subspaces of the same codimension. The proportion $1/6$ does not depend on the number of variables or on the generating degrees. Compare [Fröberg and Lundqvist's survey](https://inmabb.criba.edu.ar/revuma/pdf/v59n2/v59n2a10.pdf), [Boij, Dannetun and Lundqvist on generic forms](https://arxiv.org/abs/2605.03872) and [Vojdanovski on four variables](https://hexagonmath.org/pdf/2612.00504v3). The proof does not use the four-variable theorem.

## From products to generic equations

We use the following bound. If $D\ge6e$, $e\ge1$, $U\subset R_e$ and $V\subset R_D$ have the same codimension $k$, then
$$
           \operatorname{codim}_{R_{D+e}}(UV)
                    \le \frac{k}{N_e}N_{D+e}.                 \tag{1}
$$
Here $UV$ is the linear span of products. This also holds trivially at $e=0$.

Extend scalars to an algebraically closed field. Fix $t$ and omit generators of degree above $t$. Assume at least one generator remains. For $\lambda\in\mathbb P(R_t^*)$ consider the bilinear pairings $(a,b)\mapsto\lambda(ab)$ on $R_{e_i}\times R_{d_i}$ with $e_i=t-d_i$. Stratify by their ranks $k_i$. At a point of a stratum take the two kernels $U_i,V_i$. Every tangent direction to the affine cone of the stratum vanishes on $U_iV_i$ by differentiating the minors of size $k_i+1$ at an invertible $k_i$ block. Equivalently the lower right block in bases adapted to the kernels must be zero to first order. This bounds dimensions even for singular strata. Here $d_i\ge6e_i$. By (1) the projective stratum has dimension at most
$$
              h N_t-1,\qquad h=\min_i k_i/N_{e_i}\in(0,1].
$$
Requiring $\lambda$ to annihilate the multiples of all given generators imposes $\sum k_i$ independent linear conditions on the generator parameters. Thus the incidence dimension minus the parameter dimension is at most
$$
                 h\left(N_t-\sum_i N_{e_i}\right)-1.
$$
If the parenthesis is nonpositive there is no projective annihilator over a general tuple. Otherwise the general projective annihilator has dimension at most the parenthesis minus one, since there are finitely many strata. The opposite bound follows from counting available products. Intersecting the finitely many open conditions gives the theorem.

## Reduction to monomial sets

Take row echelon bases for any monomial order. The leading monomials of products include the entire sumset of the two leading exponent sets, so it suffices to prove (1) for monomial subspaces. Put
$$
 T=D+e,\quad m=n-1,\quad q=k/N_e,\quad \lambda=N_e/N_D.
$$
Choose the good sets $A,B$ in the nonnegative integer simplices of degrees $e,D$ respectively, missing $k$ points each. Assume $0<q<1$, as the end cases are immediate. We must show that at most a fraction $q$ of the degree $T$ simplex is missed by $A+B$.

## When $e\le20n$

Draw a random probability vector uniformly on the simplex of dimension $n-1$, then draw $T$ independent labels conditionally with these probabilities. The count vector is uniform on the integer simplex by the monomial integral formula, and this holds for each subcollection of draws. Let $X,Y$ be the counts of two disjoint groups of $e$ draws each. Then
$$
       \Pr(X\notin A,Y\notin A)\le q^2+\frac{e}{e+n}q(1-q).
$$
Indeed the operator $f\mapsto\mathbb E[f(Y)\mid X]$ is symmetric. It preserves polynomials of degree at most $j$ and acts on the degree $j$ quotient by
$$
            \frac{e(e-1)\cdots(e-j+1)}
                 {(n+e)(n+e+1)\cdots(n+e+j-1)}.
$$
The conditional probability vector has density proportional to $\prod p_i^{X_i}$. The conditional expectation of a product of falling factorials of counts of orders $a_i$ summing to $j$ equals the displayed fraction times the product of rising factorials of $1+X_i$ of orders $a_i$, by integration. These polynomials span all functions through degree $e$ since the order-$e$ products of falling factorials are scaled indicators. Taking orthogonal differences of the filtration gives the bound by applying the largest nonconstant eigenvalue to the centered indicator.

If the full count is missed, either both groups fail or the complement of at least one group fails membership in $B$. The missed fraction is thus bounded by
$$
             q^2+\frac{e}{e+n}q(1-q)+2\lambda q.
$$
One fixed element of $A$ already supplies $N_D-k$ sums. Hence we may assume $1-q>(N_D-N_e)/N_T$. It suffices to show
$$
             2\lambda N_T/N_D\le (1-\lambda)n/(e+n).          \tag{2}
$$
Each factor $(e+i)(D+e+i)/(D+i)^2$ of $\lambda N_T/N_D$ is less than one, and for $i\le e$ at most $(2/7)(7/6)=1/3$. If $e\ge n$, the left side of (2) is at most $2/81$ and the right side at least $(1-1/81)/21$. For $2\le e<n$ the corresponding bounds are $2/9$ and $(1-1/9)/2$. For $e=1$ the first four factors have product at most
$$
              (7/6)^4(2/7)(3/8)(4/9)(5/10)<1/9,
$$
which also suffices.

## A growth bound

Let $l\ge e$. The proportion in degree $l$ of count vectors having no coordinatewise subvector in $A$ is at most
$$
           q\,\frac{1-N_{l-e}/N_l}{1-1/N_e}.                \tag{3}
$$
By Macaulay's Hilbert function theorem applied to the ideal generated by the monomials of $A$, it suffices to use the $k$ lexicographically smallest standard monomials at degree $e$, taking the first variable as largest. These consist of full layers of first exponent $j$ starting at zero, then at most one partial layer and then empty layers. Let $w_j$ denote their proportions within layers, so $w_j$ decreases weakly and $w_e=0$. The proportion still standard in layer $j$ of degree $l$ is at most $w_j$ for $0\le j<e$. Indeed choose a uniform submultiset of size $e-j$ from the remaining $l-j$ labels of a uniform vector on this layer. Its counts are uniform by the same probability construction, and for a standard monomial every such divisor retaining the first exponent must be standard. Layers $j\ge e$ are empty of standard monomials. The ratio of layer sizes
$$
       \binom{l-j+n-2}{n-2}\bigg/\binom{e-j+n-2}{n-2}
$$
is increasing in $j$. Its average weighted by the degree-$e$ layer sizes times $w_j$ on $0\le j<e$ is therefore at most its average weighted by those layer sizes alone, by pairing terms in the covariance. The latter is $(N_l-N_{l-e})/(N_e-1)$. This proves (3).

## When $e>20n$

Partition the possible entries of a count vector $v$ of degree $T$ into the singleton zero and the dyadic intervals $[L,2L)$ for positive powers of two including one. On each resulting box define a lower vector $b$ whose entries are zero on the singleton and $\lfloor L/2\rfloor$ on the intervals. Thus
$$
                        \lfloor v/4\rfloor\le b\le v/2
$$
coordinatewise. Where possible choose one $a\in A$ with $a\le b$ for the entire box. A missed vector in this box has $v-a$ outside $B$. This map has multiplicity at most $2^n$ over all boxes together. In fact a positive residual coordinate lies in $[L/2,2L)$, allowing only two powers of two, and a zero residual coordinate forces the singleton. Within a box the map is injective. This accounts for at most $2^n k$ missed vectors.

In every remaining box the vector $\lfloor v/4\rfloor$ has no subvector in $A$. Conditional on a fixed residue vector modulo four, for uniform $v$ this vector is uniform in degree
$$
                      l\ge (T-3n)/4\ge 137e/80.
$$
Apply (3) and average. Since $N_{l-e}/N_l\ge(1-e/l)^m\ge (57/137)^m$, the fraction missed in total is at most
$$
             q\left(2^n N_e/N_T+
                  \frac{1-(57/137)^m}{1-1/N_e}\right).
$$
Finally $1/N_e\le(1/20)^m$ and $2^n N_e/N_T\le 2(3/20)^m$. Their sum is less than $(57/137)^m$ for $m\ge4$. This proves (1) and finishes the argument.
