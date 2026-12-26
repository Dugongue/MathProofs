# Rational Shannon capacities with matching projective and Haemers certificates

**Theorem.** For every positive integer $b$ there is an explicit threshold $R_b$ such that every rational $r\ge R_b$ of reduced denominator $b$ occurs as
$$
\Theta(G)=\vartheta(G)=\xi_f(\overline G)=\inf_{k\ \mathrm{field}}\mathcal H_f(G;k)=r.
$$
Here $\Theta$ denotes Shannon capacity, $\vartheta$ the Lovász number, $\xi_f$ projective rank, and $\mathcal H_f$ the fractional Haemers bound. The two fractional bounds have finite witnesses, with the field witness over the rationals. For $b>1$ the Shannon capacity itself is never attained at finite length. The graph can be made connected of diameter two.

In particular the disjoint union of the Kneser graph $K(7,2)$ and its complement has all four values equal to $19/2$. This example has 42 vertices. We also give witnesses for all odd prime-power denominators using only sign vectors in a construction from Paley matrices.

The method uses complementary graph pairing, as in [Mergen's work on antiflag graphs](https://www.gokhanmergen.com/agentic-information-theory/papers/shannon-union-antiflag.html), with an additional condition ensuring that the capacity upper bound has an orthogonal certificate. The threshold below is an existence bound. We do not optimize its size.

## 1. A certificate and a pairing

Suppose a finite graph $Y$ has a representation by rank-$l$ orthogonal projections $P_y$ on $\mathbb C^n$ with $P_yP_z=0$ on distinct nonadjacent pairs. This gives $\xi_f(\overline Y)\le n/l$. Factoring each projection through its image gives a block fitting matrix of rank at most $n$ with diagonal $I_l$ and zero blocks on the indicated pairs, hence $\mathcal H_f(Y;\mathbb C)\le n/l$. If the projections have rational real and imaginary parts then realification doubles both dimensions and gives a rational fitting certificate. More generally we will give a rational witness separately by restriction of scalars.

The real inner product space of Hermitian matrices with inner product $\operatorname{tr}(AB)$ gives a Lovász certificate by the unit vectors $P_y/\sqrt l$ and handle $I/\sqrt n$. Each squared overlap is $l/n$, so $\vartheta(Y)\le n/l$. Tensor powers of the certificate bound every strong-power independent set by $(n/l)^j$ at length $j$, by Bessel's inequality. Likewise a fitting matrix over any field bounds the capacity by its rank divided by block length, by tensor powers and restriction to independent sets.

Let $P$ be a graph on $pt$ vertices with an independent set of size $p$, a positive integer. Put $D=\overline P$. Suppose the following hold.

* $P$ has an orthogonal certificate of ratio $p$.
* There is a distribution on independent $p$-sets in $P$ with rational probabilities covering each vertex with probability $1/t$.
* $p\ge t$.

Clear denominators to obtain a multiset of $a$ independent sets covering each vertex $l$ times, where $a/l=t$. Use coordinates indexed by these sets. At vertex $v$ project onto coordinates of the sets containing $v$. These rank-$l$ projections give a certificate of ratio $t$ for $D$, since adjacent vertices in $P$ never share a coordinate. In disjoint unions use separate ambient spaces after equalizing ranks by repetition. Thus $P+D$ has a certificate of ratio $p+t$.

For the lower bound pair one use of $P$ with one use of $D$ by the diagonal code, giving $pt$ messages. All unpaired uses of $P$ allow $p$ messages. In $j$ uses of the disjoint union, different component patterns distinguish all words across them. Therefore
$$
\alpha((P+D)^{\boxtimes j})\ge
\sum_{i\le j/2}\binom ji p^{j-i}t^i .
$$
For $i\le j/2$ each summand dominates its reflected term at $j-i$ since $p\ge t$. The sum is at least $(p+t)^j/2$. This proves equality of all the stated parameters at $p+t$, with the field certificate over any field supporting a fitting certificate of ratio $p$ for $P$.

Disjoint sums of graphs with matching capacities and certificates still have equality at the sum. The upper bound is the direct sum construction. For the lower bound one may use the same component-pattern argument. For the particular graphs just constructed, independence at length $i$ is at least half the capacity to power $i$, including $i=0$. Thus for a fixed finite list of such graphs the multinomial sum loses at most a factor of two per graph, independent of the power. Isolated vertices can be included.

## 2. Denominator two and its powers

Take $P=K(7,2)$, the disjointness graph on pairs of seven labels. The seven stars of pairs through a common label are independent sets of size six. Their uniform distribution covers each pair with probability $2/7$. The seven-context construction of [Lisonek, Badziag, Portillo and Cabello](https://arxiv.org/abs/1308.6012) gives 21 complex rays in dimension six indexed by the pairs so that each star is an orthogonal basis. See also Lemma 6.6 of [Quantum Perfect Matchings](https://arxiv.org/abs/2502.05136). This is precisely the certificate for $P$ since intersecting distinct pairs are its nonedges. The construction gives $p=6,t=7/2$. Hence $P+D$ has capacity $19/2$.

A rational fitting witness can be obtained without assuming a rational realization of those particular rays. The equations for a rank-six fitting matrix are polynomial equations over $\mathbb Q$ in its rectangular rank factors. They have a complex solution, hence a solution over the algebraic closure of the rationals by the Nullstellensatz. The finitely many entries lie in a number field. Replace each scalar by its multiplication matrix on this field as a rational vector space. The diagonal ones become identity blocks and both factor width and block length scale by the degree, giving the required ratio over the rationals.

For any $j\ge1$ use $P^{\boxtimes j}$ in place of $P$ and take its complement for the second component. Tensor the projections and take independent products of stars. This gives $p=6^j$, $t=(7/2)^j$, with reduced denominator $2^j$ in the resulting sum and a rational fitting witness by the same argument.


## 3. Odd denominators

Fix any odd integer $b>1$. By Dirichlet's theorem choose the least prime $s\equiv-1\pmod{4b}$ and put $d=s+1$. We use the Paley construction of a sign Hadamard matrix of order $d$. For completeness let $\chi$ be the quadratic character of $\mathbb F_s$, extended by zero, and let $C_{ij}=\chi(i-j)$. Since $s\equiv3\pmod4$, the matrix $C$ is skew-symmetric and has row sums zero. Its row Gram matrix is $sI-J$, with $J$ the all-ones matrix. Indeed the diagonal is $s-1$, and for $i\ne j$ the substitution $u=(i-x)/(j-x)$ maps $x\ne j$ bijectively onto $u\ne1$, giving character sum $-1$. Thus appending an initial column of ones to $C-I$ and an initial row of ones gives a Hadamard matrix.

Use the $M=2^{d-1}$ sign rays in real dimension $d$, identifying negatives. Form a graph on them by joining distinct nonorthogonal rays. The rank-one orthogonal projections give a certificate of ratio $d$ with rational matrices. The rows of the Hadamard matrix give an independent set of size $d$. Randomly translating it by coordinate sign changes gives a rational distribution covering each ray with probability $d/M$, by transitivity.

Here $t=M/d$ may exceed $d$. Take $h=\lceil M/d^2\rceil$ disjoint copies of this graph as $P$. Choosing an independent set in each copy gives $p=hd\ge t$, and the inclusion probability stays $1/t$. The certificate uses the orthogonal sum of the $h$ spaces. Section 1 now gives
$$
\Theta(P+\overline P)=hd+\frac{2^{d-1}}d.
$$
The reduced denominator is the odd part $b'$ of $d$, divisible by $b$. Taking $b'/b$ disjoint copies produces a capacity of reduced denominator exactly $b$ with the same certificate properties.

## 4. Filling the residues

For each prime power $u$ exactly dividing the requested denominator $b$, denote by $c_u$ the capacity constructed for that prime power. Its reduced denominator is $u$. The residues of the sums
$$
\sum_{u\parallel b} n_uc_u,\qquad 0\le n_u<u,
$$
where the indices are the maximal prime powers in $b$, run through every multiple of $1/b$ modulo one. Indeed after multiplication by $b$ the coefficient of $n_u$ is a unit modulo $u$, while all other coefficients vanish modulo $u$. The Chinese remainder theorem gives the assertion.

One can thus take
$$
R_b=2+\sum_{u\parallel b}(u-1)c_u.
$$
Choose the residue and supply the remaining nonnegative integer by isolated vertices. This gives the required graph, and the two units of slack ensure at least two isolated vertices. For a connected graph add a universal vertex. It may reuse the projection or fitting factors of any old vertex since no new nonedges are imposed. The original graph is induced, so capacity remains unchanged, and the new diameter is two. For $b=2$, the single 42-vertex example and padding already cover all half-integers at least $19/2$.

Finally if $b>1$, no positive integral power of $r$ is an integer. The independence number of every finite strong power is therefore strictly less than the corresponding capacity power. $\square$
