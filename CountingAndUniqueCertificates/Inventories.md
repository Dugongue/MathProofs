# Row and column inventories beyond their constant term

Take two $n$ by $m$ arrays $A,C$ with entries in $\{0,1,2\}$ and distinct columns in each array. Each column has at least two nonzero entries and at least one entry one. For arbitrary maps $\sigma:[n]\to[n]$, $\tau:[m]\to[m]$ form one Laurent monomial with exponent blocks
$$
|\sigma^{-1}(a)|-1,\qquad |\tau^{-1}(b)|-1,\qquad
U_{aj}=\sum_{i\,\mid\,\sigma(i)=a} A_{ij}-C_{a,\tau(j)}.
$$
The sum $P$ over both maps factors by source rows and columns, with the row and column multiplicity shifts applied once outside the product. Use $D=2n+2m+4nm$ and mass bound $n^n m^m$. Its constant term counts row-column matches. We show that the energy, oscillator and homogeneous tensor measurements in [Measurements](Measurements.md) all have unique evaluation exactly under $\mathrm{PP}=\mathrm{UP}$. The counting upper bound is given there.

## Energy bins

For a simple graph $G$ with $v$ vertices and $e$ edges, take both arrays equal to the endpoint incidence matrix of $p$ copies of $G$ and a separate edge on two special points, with $p>e+3$ an odd prime. Independent simultaneous rotations of the copies within the source and within the target preserve the squared length of the exponent vector. Thus modulo $p$ each energy bin counts fixed pairs of maps, since all other orbits have size divisible by $p$.

Fixed row assignments color the ordinary vertex orbits and the special points by the two special targets. Each column maps to the special edge. Write $n_1=pk+z$, $n_2=n-n_1$ for color populations, where $z\in\{0,1,2\}$ counts first-color special points. Each residual column contributes squared length two for equal colors, zero otherwise. With $u$ monochromatic edges in the coloring of $G$ and total energy $E$, we have
$$
E+n-(m^2-m)= n_1^2+n_2^2+2pu+2[z\ne1].
$$
Modulo $p$ the right side is two for $z=1$, six otherwise. For $z=1$ it equals $2+2p(v+u)$ modulo $p^2$. Thus from each bin index one can read whether to keep it and the value of $u$ when kept. Sum the corresponding multiplicities modulo $p$ and divide by two for the orientations of the special edge. Recover the cut histogram by Chinese remaindering past $2^v$. This suffices by [the cut argument](Alignments.md).

## A factorial-weight reduction

Let $n=m=p+2$ for a sufficiently large prime $p$. Use two special target rows and $p$ ordinary ones. Two columns $c,d$ have special entries $(0,2),(2,0)$ and ordinary entries one. The other $p$ columns have special entries $(1,1)$ and ordinary entries one except for a consecutive cyclic pair changed to $0,2$, in all rotations. Every target column sums to $p+2$. Each source column will have one unique entry one in its own row, and one or two entries two in other rows, with remaining entries zero. Write $b=3$ or $5$ for its sum.

Both norm measurements give
$$
\sum_a c_a^2\prod_\ell (D+a_\ell)!
$$
by averaging their two signs and removing the known marker. In the homogeneous tensor case first multiply by the total degree factorial and divide the resulting unmarked sum by the extra homogenizing factorial. This is constant since the sum of exponents is the difference of the two array sums. The marker contribution is removed before this division.

Divide out $(D-1)!$ at each of the first two blocks' coordinates and $(D-2)!$ at every residual coordinate. These divisions are integral term by term. Work modulo $p$ after division. In the squared-coefficient expansion pairs of choices have identical exponents. Rotation of the ordinary target rows and the corresponding columns preserves equality and weights, so only fixed pairs matter. Each fixed choice maps rows to the two special rows and columns to $c,d$. On every source column the parity of the first special residual gives the color of its unique row containing a one. Thus all row images are determined, and then the residual also determines each column image. Equal-exponent fixed pairs are diagonal.

All ordinary target residuals are $-1$ on fixed choices. Divide out the resulting units $D-1$ there. We have $D\equiv24\bmod p$. If $k$ rows have first color the two nontrivial tag factors are the products of consecutive integers starting at $D$ of lengths $k$ and $p+2-k$. Their product modulo $p$ is $(-1)^k Q(k)$, where
$$
Q(k)=k(k-1)(k-2)\binom{k+23}{23}\binom{25-k}{23}
$$
uses polynomial binomials. Indeed for $3\le k<p$, Wilson's identity gives $k!(p+2-k)!\equiv(-1)^k k(k-1)(k-2)$. The outside cases on $[0,p+2]$ vanish on both sides. The same applies to the number of columns choosing $d$. The degree of $Q$ is 49.

For a source column with mass $u$ on first-color rows define, with its sum $b$ understood,
$$
T_0(u)=\frac{(24+u)!(22+b-u)!}{(22!)^2},\quad T_1(u)=T_0(b-u),\qquad F_b(u)=T_0(u)-T_1(u).
$$
These are the two normalized special residual factors multiplied together, for column choices $c,d$ respectively, as follows by cancelling the factorials before reduction. Put
$$
\Phi(x,y)=\sum_{\text{row colorings}} x^{\#\text{first color}}\prod_j(T_0(u_j)+yT_1(u_j)).
$$
Thus the normalized answer gives $Q(x\partial_x)Q(y\partial_y)\Phi$ at $(-1,-1)$ modulo $p$. Independent source components multiply their polynomials.

## Removing the derivatives

Use a component with two core rows and columns carrying $(1,2)$ and $(2,1)$ there. Add $j$ leaves with their own rows and columns carrying one on the new row and two on the first core row. Call its polynomial $S_j$. Conditional on first core color $i=0,1$, a leaf contributes
$$
L_i=\sum_{\alpha=0}^1 x^\alpha(T_0(\alpha+2i)+yT_1(\alpha+2i))\quad (b=3).
$$
Writing $a,b'$ for the two core contributions, $S_j=aL_0^j+b'L_1^j$. Thus
$$
S_0S_2-S_1^2=ab'(L_1-L_0)^2.
$$

At the evaluation point put $A=T_0(0)=T_0(1)$, $B=T_0(2)$, $C=T_0(3)$ for sum three. Then $A<B<C$ by factorial ratios, $L_0=L_1=B-C$, and the two partial derivatives of $L_1-L_0$ are $C+B-2A$ and $B-C$. The two core contributions both equal $F_3(0)^2+F_3(1)^2>0$ by summing the other core bit. Thus the 49th power of the displayed difference vanishes to order 98 with nonzero coefficient of bidegree $(49,49)$ in the local expansion. Each summand in the binomial expansion uses 49 blocks of size six, since $S_0S_2$ and $S_1^2$ have the same size. Take the corresponding linear combination of 50 queries. The operator above uses at most 49 derivatives in each variable, with nonzero highest coefficient at $(-1,-1)$. Only the mixed derivative of order $(49,49)$ on the inserted factor survives. Divide by this fixed nonzero scalar. Fill any sufficiently large remaining size to $p+2$ with $S_0,S_1$ of sizes two and three, dividing out their nonzero values. All fixed rational constants here are independent of the instance, and only finitely many primes must be excluded.

## The polynomial left after cancellation

Use the same core and one such leaf for each vertex of an input graph. For every edge add a new row and column with one on that row and two at each endpoint. Summing the new row's color at $(-1,-1)$ gives $F_5(u)-F_5(u+1)$ where $u=0,2,4$. The equal-color value $P_0$ is the same at both ends by antisymmetry. The different-color value is $P_1$. Both are nonzero with distinct absolute values. Indeed for $b=5$ write $a=T_0(0)=T_0(3)$, $b_1=T_0(1)=T_0(2)$, $d=T_0(4)$, $e=T_0(5)$. Then $P_0=a-b_1-(e-d)$, $P_1=-2(a-b_1)$, with $b_1/a=25/27$, $d/a=28/24$, $e/d=29/23$, giving $e-d>3(a-b_1)>0$.

Global complementation leaves each coloring weight unchanged since it negates every column difference and contributes one further minus sign per row. Fix the first core bit to zero and multiply by two. The other core bit sums to the known core factor. The leaf unary weights for colors zero and one are $F_3(0)$ and $-F_3(1)$, both nonzero. Add $r$ new edge columns with private rows from each vertex to the first core point, and use $s$ copies with private rows for each original edge. These columns remain distinct. Divide out core and all equal-color edge factors. With $z=P_1/P_0$ the result is
$$
\sum_{k,j} N_{kj} F_3(0)^{v-k}(-F_3(1))^k (z^r)^k(z^s)^j,
$$
where $N_{kj}$ counts colorings with first-color population $k$ and cut size $j$. The powers are distinct since $0<|z|<1$. Use $r=0,\ldots,v$ and $s=0,\ldots,|E|$.

For clarity, for each pair $r,s$ recover the **integer** value of the unpadded graph component at $(-1,-1)$ by Chinese remaindering before dividing by edge and core factors and interpolating over the rationals. Its bit length is linear in the component size up to a fixed constant by the fixed factorial formulas. Choose primes large enough to fit the component and the 49 blocks with room for padding. Polynomially many polynomial-size primes suffice by the prime number theorem. Bivariate interpolation recovers the cut histogram, completing both norm lower bounds.
