# A square-root exponent for four matrix slices

Over every algebraically closed field, for every sufficiently large $r$, an affine line in format $4\times r\times r$ meets the border rank at most $r$ and border cactus rank at most $r$ loci in the same finite set of at least
$$
                           \exp(\Omega(\sqrt r))
$$
points. In particular, any polynomial separating any other point on this line from either locus has at least this degree.

We refine [the moving-plane proof](../FewSliceEquations/FourSlices.md). The change is to give the moving line a larger Schubert codimension. This allows constant weights on the 64 other sources while forcing all the same dimensions at a spectral collision.

## 1. The altered intersection

Take $k$ a large multiple of 32, $u=k/2$, $w=k/32$ and $D=9w$. Let $b_i=u-1$ for $1\le i\le9$ and $b_i=u$ for $10\le i\le64$. In $U$ of dimension $2k$ choose general subspaces $F_i$ of dimension $k+b_i-w$ and $F$ of dimension $k+1-D$. Consider $k$-planes $P$ satisfying
$$
                   \dim(P\cap F_i)\ge b_i,\qquad
                   \dim(P\cap F)\ge1 .
$$
The total codimension is $\sum_i b_iw+D=k^2$.

Exactly as in [the characteristic-independent transversality argument](../FewSliceEquations/AllFields.md), the incidence with the specified subspaces of these intersections is smooth irreducible of the dimension of the parameter space of flags. Its differential to that space is invertible at a point. Indeed write $U=P\oplus Q$, split $P$ into two $u$-spaces and $Q$ into 32 spaces of dimension $w$. For each pair use the flag space given by the chosen part of $P$ plus all other parts of $Q$. For the first nine pairs in the first half of $P$, omit a common coordinate line from that part of $P$, using the same coordinate complement each time. Use for $F$ the omitted line plus all the $Q$ parts except those nine. The derivative conditions on $\operatorname{Hom}(P,Q)$ now delete the same nine missing row segments by the single condition from $F$. Thus every coordinate is constrained exactly once. As in the cited proof the general fiber is finite, nonempty and reduced, all intersections are exact, and the number of planes is the corresponding top Schubert product.

## 2. Counting the solutions

Use Schur polynomials in $k$ variables with the rules in [the 64-flag count](../OrbitAndSecantEquations/SchubertLines.md). Put $\lambda=(w^u)$ and $\rho=(D^u)$. The product of the first nine classes contains the rectangular class $(D^{u-1})$ by the highest weight summand. Multiplication by the line class $(D)$ then gives $\rho$ by Pieri's rule. Another nine ordinary classes give $\rho$ by the same highest weight rule. Thus our count is at least
$$
                         \int \big(\sigma_\rho \sigma_\lambda^{23}\big)^2.
$$
All terms in $s_\rho s_\lambda^{23}$ fit in the square, since $D+23w=k$. Both rectangles are self-complementary in their respective full-height strips. Consequently this integral is the sum of squares of the Schur expansion coefficients, by complement duality.

Here is the dimension estimate with the altered widths. For a rectangle $(b^u)$ Weyl's formula and the four-quarter Jensen bound of the cited count give
$$
 \log s_{(b^u)}(1^k)\ge
 \frac{k^2}{16}\left(\log(1+4b/k)+2\log(1+2b/k)
                                     +\log(1+4b/(3k))\right).
$$
For $b=w$ this is greater than $0.55 k^2/32$ as there. For $b=D$ it exceeds $0.12 k^2$, since the product inside the combined logarithm is
$(17/8)(25/16)^2(11/8)>7$ and $\log 7>1.92$.
Hence the logarithm of the product dimension exceeds $0.51 k^2$. Each summand without its multiplicity has log dimension at most $k^2/2$ by the same square bound. The number of shapes is at most $\binom{2k}k$, proving a count of at least $\exp(\Omega(k^2))$. All these are computations of integer Chow coefficients.

## 3. The lines are distinct

We verify that for general flags no two solutions have the same line in $F$. Fix distinct $P,P'$ with $\dim(P\cap P')=j\ge1$. Such ordered pairs vary in dimension $2k^2-j^2$, by choosing their common intersection and then two disjoint planes modulo it.

For any one ordinary flag with prescribed dimension $b=b_i$, let $A=P\cap F_i$, $A'=P'\cap F_i$, both of dimension $b$ by exactness. Write $c=\dim(A\cap A')$. Since $A\cap P'=A\cap A'$, we have $c\ge j-k+b$. Choosing their common part and then the two subspaces gives dimension at most
$$
                   c(j-c)+2(b-c)(k-b).
$$
The condition of containing their sum has codimension $(2b-c)(k-b+w)$ on the flag space. Thus compared with the separate cost $2bw$ the saving is at most
$$
                   c(j-k+b+w-c).
$$
For $F$ the cost of containing a common line is at least $(k-1+D)-(j-1)=k+D-j$, allowing for the choice of line. Subtracting the flag parameter dimension, the resulting pair incidence therefore has dimension excess at most
$$
            -j^2-k+D+j+\sum_i c_i(j-k+b_i+w-c_i).
$$

If $j\le 3k/5$, each saving is bounded by $(j-15k/32)_+^2/4$ by completing the square. The sum is at most $j^2$ since $4(j-15k/32)_+\le j$ in this range. Thus the excess is negative.

If $j>3k/5$, put $a_i=j-k+b_i$. Then $a_i\ge w$ for large $k$. The saving is at most $a_i w$, since $c_i\ge a_i$ and the quadratic decreases on this interval. The sum is at most
$$
                    2k(j-k/2)-D.
$$
The excess is at most $-(k-j)^2-(k-j)<0$ since the planes are distinct. There are only finitely many integer choices in these estimates. This proves the assertion for general flags.

Consequently the moving scalar test $(H_1-tL_1)p=0$ on $P\cap F$ distinguishes all solutions for general linear forms $H_1,L_1$.

## 4. Forcing dimension by codimension

Use integer weight $1$ on $F$, weight $b=2$ on each $F_i$ (use $3$ in characteristic two), and weight $bc$ on $U$ for $200k\le c\le200k+2$ prime to the characteristic when necessary. Suppose subspaces on this star satisfy all inclusions and the weighted sum of their dimensions equals the prescribed sum.

The central dimension must equal $k$ since all source dimensions together, with weights, can change by less than $bc$. Write the chosen dimension at $F$ as $1+bv$ by reduction modulo $b$, where $v\ge0$ is an integer. At $F_i$ write it as $b_i+x_i$. Thus $\sum x_i=-v$.

For general flags the sum of the incidence costs must be at most $k^2$. Indeed requiring an intersection of dimension at least $z$ with a flag of dimension $k+b_i-w$ costs at least $z(z-b_i+w)$ by the incidence count, even when this expression is negative. For $F$ it costs at least $z(z-1+D)$. The dimension lists are finite, so all such inequalities hold simultaneously. Subtracting the prescribed total $k^2$ gives
$$
  0\ \ge\
    bv(1+D+bv) -(u+w)v
            + \sum_{i=1}^9 x_i(x_i-1)+\sum_{i=10}^{64}x_i^2 .
$$
The last sums are nonnegative for integers and $bD\ge18w>u+w$. Thus $v=0$. The last sums vanish and $\sum x_i=0$, forcing every $x_i=0$. This proves the required dimension recovery.

## 5. Four slices

Apply Sections 1 and 3–5 of [the moving-plane proof](../FewSliceEquations/FourSlices.md) with this star, the weights above and a common multiplier $l$ of order $k^2$ with sufficiently large constant, prime to the characteristic if positive. The copy counts are $l$ times the respective weights. All source weights are bounded and the central weight is $O(k)$, so the total ordinary space and the padded realization dimension $h$ are $O(lk^2)$. Thus $l^2>2h$ as needed for a spectral collision of full projection rank. The recovery argument gives a solution of this star by Section 4. The converse uses simultaneous graph charts for the finite solution set of Section 1. The last test is affine-linear as before and selects the distinct values of Section 3.

Both matrix side and threshold are now $O(k^4)$. Choose $k$ a multiple of 32 of order $r^{1/4}$ with a sufficiently small constant and pad to threshold $r$ as in the moving-plane proof. The $\exp(\Omega(k^2))$ distinct parameters give the asserted bound. $\square$
