# A second way to control the conics

This gives an independent substitute for the short-interval minor argument in [Section 5 of the tail proof](Tail.md). It makes one additional exclusion of probability $O_d(1/H)$. The argument only needs the first three leading parts for irreducible conics. It also gives the bound of four points per interval for cubics after the exclusion. The estimates on lines and the passage from intervals to all heights remain as in the main proof.

## The exclusion

For a root $\alpha$ of the irreducible $A$ in Section 2 of that proof, use the same $\beta,\gamma$. Exclude $\gamma^2\in\mathbb Q$. For fixed $F_d,F_{d-1}$ this costs $O_d(1/H)$ over $F_{d-2}$. Indeed let $\alpha'$ be a different conjugate of $\alpha$. Rationality implies $\gamma(\alpha)=\pm\gamma(\alpha')$. Each sign imposes a nontrivial affine equation on the coefficients of $J$ because evaluation at $\alpha,\alpha'$ gives independent linear functionals on polynomials of degree at most $d-2\ge1$, and both derivatives $A'(\alpha),A'(\alpha')$ are nonzero. Fixing all but a coefficient with nonzero multiplier gives at most one choice. Sum over roots and charts.

Consequently for every rational number $r$ of multiplicative height $T$,

$$
 |\gamma^2-r|\ge H^{-C_d}T^{-d}.
$$

Indeed the difference is nonzero, of degree at most $d$ and absolute multiplicative height $\ll H^{O_d(1)}T$. Use the reciprocal height inequality at the given real embedding.

## An area invariant

Suppose that five distinct integral points on a geometrically irreducible conic satisfy the same expansion through $\gamma$ with $B\le |y|\le B^{1+\epsilon}$ and $B\ge H^{K_d}$. Put

$$
 Z=\left(y/B,\ B(x-\alpha y-\beta)\right).
$$

The linear part of this affine change has determinant $-1$. Each transformed point has coordinates $O(H^{C_d} B^\epsilon)$, and

$$
 Z_1 Z_2=\gamma+O(H^{C_d}/B).
$$

Use affine coordinates $\lambda=(\lambda_1,\lambda_2)$ based at the first point with basis vectors pointing to the second and third points. No three are collinear by Bézout. The signed determinant $D$ of this frame in the $Z$ plane is a nonzero integer up to sign by preservation of area. The five $\lambda$ pairs are rational with common denominator $|D|$. By Cramer's rule their numerators and $|D|$ are $O(H^{C_d}B^{2\epsilon})$. The entries here depend on $B$, so controlling their heights is essential.

Write $Z=Z_0+L\lambda$. Let $P(\lambda)=Z_1Z_2-\gamma$. For any quadratic $P$ write $D_2(P)$ for the determinant of the symmetric matrix of its quadratic part and $D_3(P)$ for that of its ternary homogenization, using half the cross coefficients off the diagonal. Affine change of coordinates gives

$$
 D_2(P)=-D^2/4,\qquad D_3(P)=\gamma D^2/4,
 \qquad \gamma^2=-\frac{D^2}{4}\frac{D_3(P)^2}{D_2(P)^3}.
$$

The last quotient of determinants is unchanged under any nonzero scalar multiplication of $P$.

## Recovering a small rational number

Multiply the five degree-at-most-two evaluation rows in $\lambda$ by $D^2$. The resulting integral $5\times6$ matrix has entries $O(H^{C_d}B^{4\epsilon})$ and rank five by Bézout. Its signed maximal minors give a nonzero integral kernel vector, viewed as a quadratic $Q$ with coefficients $O(H^{C_d}B^{20\epsilon})$. All subsequent $C_d$ may increase by fixed amounts depending only on $d$.

The product of this matrix with the coefficient vector of $P$ has entries $O(H^{C_d}B^{4\epsilon-1})$. Choose a nonzero maximal minor, and choose $\rho$ so that $P-\rho Q$ has zero coefficient in the omitted column. Invert the five-column submatrix using cofactors and the fact that its determinant has absolute value at least one. This gives

$$
 \|P-\rho Q\|_\infty\ll H^{C_d} B^{20\epsilon-1}.
$$

The coefficients of $P$ are $O(H^{C_d}B^{2\epsilon})$. Inserting $\rho Q$ instead of $P$ in $D_2,D_3$ therefore gives errors bounded by $O(H^{C_d}B^{22\epsilon-1})$ and $O(H^{C_d}B^{24\epsilon-1})$ respectively. Choose $\epsilon=1/(1000d)$ and then $K_d$ sufficiently large. Since $|D_2(P)|\ge1/4$, we have $|D_2(\rho Q)|\ge1/8$.

It follows that the rational number

$$
 r=-\frac{D^2}4\frac{D_3(Q)^2}{D_2(Q)^3}
$$

satisfies

$$
 \operatorname{ht}(r)\ll H^{C_d}B^{124\epsilon},
 \qquad |\gamma^2-r|\ll H^{C_d}B^{38\epsilon-1}.
$$

For the height use the sixth-degree expressions in the coefficients of $Q$ and the bound for $D^2$, clearing fixed denominators. For the error use $\rho Q$, the determinant estimates and the bounded derivative of $z^{-3}$ on the segment between the two negative quadratic determinants. Both ternary determinants are $O(H^{C_d}B^{6\epsilon})$.

The lower bound from the exclusion would imply $B^{1-(38+124d)\epsilon}\ll H^{C_d}$. The exponent is positive and $K_d$ can be fixed large enough to contradict this. Hence five such points cannot occur. This proof requires no bound on the height of the exceptional conic. $\square$
