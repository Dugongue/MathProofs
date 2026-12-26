# Generic forms at the critical count in every characteristic

## Results

Let $R=k[x_1,\ldots,x_n]$ over an infinite field of arbitrary characteristic, with $n=m+1\ge 3$. Put $N_j=\binom{j+m}{m}$ for $j\ge 0$ and $N_j=0$ otherwise. Write $b=\lceil n/2\rceil$ and $h_0=b-1=\lfloor m/2\rfloor$. General means on a nonempty Zariski open subset of the indicated finite product of coefficient spaces.

**Theorem 1.** For any finite list of positive degrees $d_i\ge d$, the multiplication map for general forms
$$
 M_T: \bigoplus_i R_{T-d_i}\longrightarrow R_T,\qquad (g_i)\longmapsto\sum_i f_i g_i
$$
has maximal rank simultaneously for $0\le T\le 2d-b$.

**Theorem 2.** Suppose $d\ge h_0+4m^3$. For $2^m$ general forms of degree $d$, the first zero of the Hilbert function occurs at $2d-h_0$. For every $r\ge 2^m$ the entire Hilbert series of the quotient by $r$ general forms of degree $d$ is
$$
 \left[\frac{(1-z^d)^r}{(1-z)^n}\right]_+,
$$
where coefficients from the first nonpositive one onwards are replaced by zero.

For $n=3,4$ the second theorem holds for every $d\ge 2$. For $n=2$ the first theorem still holds by the proof below, while at the critical count two coprime binary forms give first zero $2d-1$ by the complete intersection formula. The threshold on $d$ is a convenient sufficient bound. Neither theorem requires $d$ to be smaller than the characteristic. The second result addresses the full series at and above the critical count, leaving the general conjecture for fewer forms open.

## Counting products by sorting labels

Let $\mathcal M_j$ be the degree $j$ monomials, identified with exponent vectors. Write addition for multiplication. Fix $T=2e+h$ with $e,h\ge 0$. For $A\subseteq\mathcal M_e$ put $S=A+A+\mathcal M_h$. We prove two estimates
$$
 |S|\ge (N_T/N_e)|A|\qquad(h\ge b),\tag{1}
$$
$$
 N_T-|S|\le 2^m(N_e-|A|)\qquad
 (h=h_0,\ e\ge 4m^3).\tag{2}
$$

Compress $A$ along a pair $i<j$ by fixing every other exponent and replacing each fiber by the same number of consecutive possibilities starting at exponent zero of $x_j$. This cannot increase $|S|$. Indeed, each nonempty triple of fibers of sizes $a,c,l$ contributing to a fixed output fiber gives at least $a+c+l-2$ distinct sums by following a strictly increasing path in the three ordered lists. After compression all these sums form initial intervals of the indicated lengths, hence the union has length their maximum. The third summand $\mathcal M_h$ is already compressed. Repeat until stable, which terminates since the total sum of the variable labels across all occurrences strictly decreases at each change.

Represent a monomial by its sorted list of labels, or equivalently by its $m$ cumulative counts $c_i$ of labels at most $i$. Degree $j$ corresponds bijectively to weakly increasing $m$-tuples in $[0,j]$ of integers. The compressed $A$ is an upset in these coordinates, since increasing all cuts weakly replaces individual sorted labels by weakly smaller labels. Write $D$ for its downset complement in degree $e$.

From a degree $T$ list discard the last $h$ labels and split the rest into odd and even positions. The even sublist has cuts
$$
 P(c)_i=\min(e,\lfloor c_i/2\rfloor),
$$
and the odd sublist has cuts at least as large. Thus $N_T-|S|\le |P^{-1}(D)|$. The two estimates will follow by bounding this preimage.

### The normalized estimate

For $h\ge\lceil(m+1)/2\rceil$, we couple a uniform weakly increasing tuple $c$ in $[0,T]$ with a uniform such tuple $u$ in $[0,e]$ so that $P(c)\ge u$ coordinatewise. A useful observation is that uniform weak tuples of fixed length on $[a,L]$ increase stochastically as $a$ increases. Adding $0,1,\ldots,s-1$ to the coordinates of a tuple of length $s$ gives a uniform $s$-subset of $[a,L+s-1]$. When the lower endpoint rises by one, replace the removed element if present by a uniform unused element of the new interval. Symmetry gives the uniform law and no order statistic decreases.

Proceed by induction on $m$, with empty tuples immediate. For $1\le j\le e$ the two first-coordinate tails are
$$
 \Pr(P(c)_1\ge j)=N_{T-2j}/N_T,\qquad
 \Pr(u_1\ge j)=N_{e-j}/N_e.
$$
The first is at least the second. Indeed for $v\ge1$ and $L=2v+h$ the one-step comparison
$$
 \frac{L(L-1)}{(L+m)(L+m-1)}\ge\frac{v}{v+m}
$$
reduces to $L(h-1)\ge v(m-1)$, and we multiply these inequalities for $v=e,e-1,\ldots,e-j+1$. Couple the first coordinates by the same uniform quantile. Given $P(c)_1=j\ge u_1=i$, first sample the actual $c_1$ with its conditional law. If $j=e$ the remaining projected entries all equal $e$. Otherwise the remaining cuts are uniform on $[c_1,T]$, hence dominate those on $[2j,T]$. After subtracting $2j$, induction applies in length $m-1$ with parameter $e-j$ and the same $h$. Adding $j$ after projection gives domination of uniform remaining cuts on $[j,e]$, which in turn dominate those on $[i,e]$. These finite couplings compose by conditioning on the shared tuple. This proves the assertion, including the case $e=0$, and yields $|P^{-1}(D)|/N_T\le |D|/N_e$.

### The complementary estimate

Take $h=h_0$ and $e$ as in (2). For $u\in D$ let $t$ be its number of terminal entries equal to $e$, and let $r_1,\ldots,r_s$ be the multiplicities of its distinct smaller entries. The fiber size is
$$
 w(u)=\binom{h+t}{t}\prod_{j=1}^s(r_j+1).
$$
Indeed each smaller value has two possible lifts in a sorted tuple, while $e$ has $h+1$. If $m=2,3$ then $h=1$ and every weight is at most $2^m$ by $r+1\le 2^r$. In these cases (2) holds for all $e$.

In general put $\rho=m^2/e\le 1/(4m)$ and $C=1/(1-\rho)$. Place weight $w(u)$ at each $u\in D$. Move mass in decreasing order of $t$, first processing all tuples with $t\ge 2$. Divide the entire mass at each such tuple equally among the $e$ recipients obtained by replacing one $e$ with a value $0\le y<e$ and sorting. Each recipient belongs to $D$ by downward closure.

For a recipient $v$ of a sender $u$ with $t$ terminal entries, there are at most $m$ possible senders, since one entry of $v$ has to revert to $e$. Moreover
$$
 \frac{w(u)}{w(v)}\le\frac{h+t}{t}\le m,
$$
since changing the multiplicity of $y$ from $r$ to $r+1$ contributes $(r+1)/(r+2)$ to this ratio. The same estimates apply to this rule even at $t=1$. Induction shows that each tuple with $t\ge1$ has mass at most $Cw(u)$ when its turn comes. Indeed at most $m\cdot Cm w(u)/e=\rho C w(u)$ arrives, and $1+\rho C=C$.

At $t=1$, if the entries smaller than $e$ already include a repetition, apply the same rule. Every recipient then has a repetition. Including this transfer, the mass on a tuple with no $e$ and a repetition is at most
$$
 Cw(v)\le \tfrac34 C\,2^m,
$$
as $(r+1)/2^r\le3/4$ for $r\ge2$. Tuples with no $e$ and no repetition have received nothing and have mass $2^m$.

Finally consider each remaining tuple with $t=1$ and all smaller entries distinct. Keep up to $2^m$ of its current mass and distribute any excess equally over the $m-1$ tuples obtained by replacing $e$ by one of the smaller entries and sorting. These recipients belong to $D$. Each has just one double entry and determines its unique sender by replacing one copy of the double entry by $e$. The sender had mass at most $C(h+1)2^{m-1}$. Thus the final mass at any recipient divided by $2^m$ is at most
$$
 \frac{3C}{4}+\frac{C(h+1)/2-1}{m-1}\le 1.
$$
Indeed this reduces to $C(3m+2h-1)\le4m$, which follows from $2h\le m$ and $C\le4m/(4m-1)$. Total mass is conserved, so (2) follows.

## From counting to rank

Work over an algebraic closure. For a nonzero linear functional $\lambda$ on $R_T$ let
$$
 K_j=\{a\in R_j: \lambda(aR_{T-j})=0\},\qquad
 k_j=N_j-\dim K_j.
$$
Complementary ranks $k_j,k_{T-j}$ coincide by transposition and are positive because each monomial factors. Also $K_eR_h\subseteq K_{T-e}$ when $T=2e+h$. Row reduction in a monomial order gives a basis of $K_e$ with distinct leading monomials forming a set $A$. Every monomial in $A+A+\mathcal M_h$ leads a product in $K_e K_{T-e}$, where a product of spaces denotes the span of products. Distinct leading terms give independence. By (1) or (2) we obtain respectively
$$
 \operatorname{codim}_{R_T}(K_eK_{T-e})\le (N_T/N_e)k_e
 \quad\text{or}\quad
 \operatorname{codim}_{R_T}(K_eK_{T-e})\le 2^m k_e. \tag{3}
$$

Stratify $\mathbf P(R_T^*)$ by the finitely many simultaneous ranks $k_{e_i}$ for $e_i=T-d_i\ge0$, ignoring inactive indices. A tangent vector $\psi$ to the affine cone of any stratum at $\lambda$ annihilates $K_{e_i}K_{T-e_i}$ for each active $i$. Indeed choose bases for which the pairing has an invertible leading block and zero elsewhere. Border that block by a kernel row and column. Differentiating the vanishing bordered determinant gives the invertible determinant times the corresponding entry of $\psi$ in the pairing. This handles all pairs of kernel basis vectors, including the vacuous case of an empty kernel. Consequently the dimension of the projective stratum is at most each corresponding bound in (3) minus one.

Let $a=\sum_i N_{d_i}$ and $L=\sum_i N_{e_i}$, interpreting negative subscripts as zero. The incidence of tuples $f$ and projective functionals annihilating the image of $M_T$ has fibers over a stratum of dimension $a-\sum_i k_{e_i}$, with only active indices in the rank sum. If $L=0$ the assertion of Theorem 1 is immediate. Otherwise set $p=\min_i k_{e_i}/N_{e_i}$ over active indices. When $T\le 2d-b$ the first inequality of (3) applies to every active index, since $T-2e_i=2d_i-T\ge b$. Thus the incidence has dimension at most the maximum over strata of
$$
 a-1+p(N_T-L).
$$
For $L\ge N_T$ this is less than $a$, and a general tuple admits no such functional. For $L<N_T$ the projection to tuples is surjective and a general fiber has dimension at most $N_T-L-1$ by the fiber dimension theorem. That fiber is the projectivized annihilator of the image, so the map has rank $L$. This proves Theorem 1.

For Theorem 2 first take $r=2^m$ and $T=2d-h_0$, so $e=d-h_0$. The second inequality of (3) gives incidence dimension at most $a-1+2^m k_e-rk_e=a-1$. Thus the map is surjective. The same follows for all larger counts. With $r=2^m$ at the preceding degree, let $v=d-b$. We have
$$
 N_{2v+b}/N_v=\prod_{i=1}^m\frac{2v+b+i}{v+i}>2^m.
$$
Indeed replacing $b$ by $(m+1)/2$ only decreases the product weakly. Pair $i$ and $m+1-i$ around their midpoint $c=(m+1)/2$. The paired numerator at $b=c$ equals $4(v+c)^2-(i-c)^2$, while four times the paired denominator is $4(v+c)^2-4(i-c)^2$. The middle factor if present equals two and there is a strict pair for $m\ge2$. Theorem 1 therefore gives a nonzero quotient at the preceding degree. Once the quotient vanishes in a degree it vanishes in every higher degree. Since $2d-h_0<2d$, the formal coefficients up to this degree are exactly $N_T-rN_{T-d}$, and Theorem 1 and surjectivity give the claimed truncation.

All rank tests here are nonvanishing conditions on minors. A finite intersection of nonempty such opens is nonempty by irreducibility, and has rational points over every infinite ground field by polynomial nonvanishing.

## Relation to previous work

The rank incidence and the use of leading monomials in products of complementary kernels follow the approach of V. Vojdanovski, [Fröberg’s Conjecture in Four Variables](https://hexagonmath.org/2612.00504v3), Appendix A, and [Fröberg’s Conjecture in Large Degree](https://hexagonmath.org/2612.06320v1). The latter gives the arbitrary-characteristic interval through $2d-n+1$ and treats the critical count in large degree under a characteristic restriction by deforming a sign configuration. Here compression, alternating labels and the two different fiber estimates give the longer mixed-degree interval and eliminate the characteristic restriction at the critical count. The new sufficient degree bound for that count is larger than the earlier characteristic-zero bounds for $5\le n\le 8$.