# Universal direct-sum law at the critical directional degree

Let $R=k[x,y]/(x,y)^h$ over any field. Suppose a rectangular matrix $H$ has the same nonzero Smith orders $d_1,\ldots,d_\rho$ on every projective direction over the algebraic closure, after substituting $x=\alpha t$, $y=\beta t$ modulo $t^h$. Assume the critical equality
$$
D=\sum_i d_i=h+2.
$$
Write $\operatorname{irank}$ for least free factorization size over $R$.

**Theorem.** For every positive integer $r$,
$$
\operatorname{irank}(H^{\oplus r})=
\begin{cases}
r\rho,&\operatorname{irank}H=\rho,\\
r\rho+\left\lceil r/(h+2)\right\rceil,&\operatorname{irank}H>\rho.
\end{cases}
$$

Thus all matrices with a rank jump at this critical degree have the same asymptotic excess $1/(h+2)$ per copy. The formula previously obtained for a [particular monomial matrix](../SmithRankCompletion/README.md) holds without any assumption on the matrix sizes, the individual orders, the lower-degree coefficients, or the field characteristic beyond the hypotheses above.

We use the [critical lifting theorem](../CriticalSmithLifting/README.md) to isolate a one-dimensional obstruction. The two main steps are a bound on how many independent scalar obstructions a low-rank rational matrix can carry and a construction realizing that bound by compatible Laurent columns.

## 1. Reduction and local coordinates

If $\operatorname{irank}H=\rho$, taking separate factorizations gives the answer by the directional lower bound. Suppose henceforth that $\operatorname{irank}H>\rho$.

Recall the relevant facts from the critical lifting theorem. In the two charts
$$
(x,y)=(t,tz),\qquad (x,y)=(wt,t)
$$
one can diagonalize the matrix modulo $t^h$ over the polynomial chart rings. The leading column space $U$ is the span of the active columns of the inverse left operation at $t=0$. The leading row space $V$ is defined dually. These are direct summands with homogeneous polynomial frames whose degrees, summed over both frames, total $D$. If all degrees are at most $h+1$, then the inner rank is $\rho$. Hence exactly one degree is $D$ and the others are zero. Transpose if necessary to put the exceptional degree on the column side.

By constant basis changes assume $V$ is the first $\rho$ coordinate directions. Write the matrix as $[P\ C]$ with $P$ the first $\rho$ columns. On both charts $P$ has the same nonzero Smith orders as $H$, and every column of $C$ is a combination of the core columns with coefficients divisible by $t$. This follows by restricting the active rows of the inverse right operation to the core. Their reduction there is invertible and their reduction on the extra columns is zero.

Split off the $\rho-1$ constant column directions of $U$ by a constant row operation. Subtracting their multiples from the last frame vector, write the remaining direction in the other rows as a homogeneous column $u(x,y)$ of degree $D$ with no common projective zero. Thus on the first chart the frame is those constant directions together with $u(1,z)$ in the remaining coordinates. On the second chart use $u(w,1)$. The same conventions apply blockwise to direct sums.

We use formal lifts over $k[[x,y]]$. The minimum fraction-field rank of such a lift equals the inner rank, by Section 1 of [the completion formula](../SmithRankCompletion/README.md). Indeed a factorization lifts, and the rational column space of a formal matrix intersects the ambient free module in a free module of its rational rank, by the two-variable divisibility and Nakayama argument there.

## 2. Measuring the obstruction of a column

Fix any formal lift of the core. In the first chart, saturate its span by allowing division by powers of $t$ within the ambient series module over $k[z][[t]]$. This gives a direct summand with leading frame $U$. To verify this, lift the diagonalizing operations on the core and divide each transformed column by its own $t^{d_i}$. Their leading columns form an identity block, so the divided columns after undoing the row operation generate a direct summand. The resulting summand is exactly the saturation, and the chart descriptions agree on the overlap by their definition. The same holds for a lift of the whole block core in $r$ copies, even if the corrections above the given precision mix copies.

For an extra column $c$ choose a lift. On each chart subtract a combination of lifted core columns, with coefficients divisible by $t$, making the difference divisible by $t^h$. In the quotient by the saturated core the leading coefficient at order $h$ is represented by a pair $B_0(z),B_\infty(w)$ of polynomial columns. On the overlap
$$
B_0(z)-z^h B_\infty(1/z)\in U .
$$
Here and below membership on the overlap means over $k[z,z^{-1}]$. The inclusion follows because the two differences agree in the quotient, which is free on the chart, even after dividing by $t^h$. In the rows complementary to the constant directions write the mismatch uniquely as
$$
f(z)u(1,z).
$$
Define $\omega(c)$ as the coefficient of $z^{-1}$ in $f(z)$. Changing the local representatives adds a polynomial plus $z^{h-D}=z^{-2}$ times a polynomial in $1/z$, which does not alter this coefficient. Changing the global lift of $c$ adds a compatible homogeneous pair. Changing the lifted core cannot change the result because the initial combinations were divisible by $t$. Thus $\omega$ is intrinsic to the given truncated data in these fixed frames and linear over $k$. For several copies one gets one scalar in each output copy, with no contribution across different copies from the initial data.

More generally a pair of leading quotient representatives at order $n$, agreeing on the overlap in the quotient, comes from a global homogeneous column of degree $n$ if its mismatch can be removed by local frame multiples. A frame of degree $d$ permits removal of Laurent terms in
$$
k[z]+z^{n-d}k[1/z].
$$
Thus at $n=h$ the only constraint is vanishing of the scalar just defined. At every $n>h$ there is no constraint. After removal of the mismatch, the two polynomial representatives glue by homogenization.

Consequently some $c$ has $\omega(c)\ne0$. Otherwise one could successively correct all extra columns into the saturated core starting at order $h$, obtaining a lift of rank $\rho$. By constant combinations of the extra columns arrange that the first one has scalar one and the rest zero. For $r$ copies the first extra column of each copy therefore gives the obstruction matrix $I_r$.


## 3. The lower bound

Consider an arbitrary lift of $r$ copies, of rank $r\rho+q$. In the quotient by the saturated core the $r$ selected extra columns have rank at most $q$ over $k(z)((t))$, since the substitution is injective on formal series. Divide their quotient images by $t^h$ and take the leading coefficients. This cannot increase the rank by the minor criterion. The resulting matrix of quotient classes therefore has rank at most $q$ over $k(z)$.

For this lower bound we may extend the field to its algebraic closure. Choose two constant linear forms on the coordinates supporting $u$ so that their values $u_1,u_2$ on $u$ have no common projective zero. Indeed choose a nonzero first form on $u$ and avoid finitely many hyperplanes in choosing the second, one at each root of the first value. Use the same projection in every copy and kill the constant frame directions.

For any pair $B_0,B_\infty$ of representatives as in Section 2, take the determinant of the projected $u$ and the projected representative. The two expressions glue to a binary form of degree $D+h=2D-2$. This operation on each block gives an $r$ by $r$ matrix $F$ of such forms, of rational rank at most $q$ since the determinant acts linearly on the quotient class.

The scalar obstruction is a fixed linear functional on these binary forms. Indeed if the determinant is zero then on each chart the projected representative is a polynomial multiple of the projected $u$, since the two entries are relatively prime on that chart. The mismatch coefficient $f(z)$ is thus a polynomial plus $z^{-2}$ times a polynomial in $1/z$, giving zero obstruction. Linearity shows the functional is well defined on the image and it may be extended to all forms. Applied entrywise it gives $I_r$.

For completeness, applying any fixed scalar functional entrywise to a matrix of binary forms of degree $2D-2$ and rational rank at most $q$ gives rank at most $Dq$. Intersect its rational column space with the free polynomial module, and take a homogeneous free basis as in Section 1 of [critical Smith lifting](../CriticalSmithLifting/README.md). Each column is a homogeneous combination in this basis. Thus the matrix is a sum of at most $q$ outer products of polynomial columns and rows of respective degrees $j$ and $2D-2-j$. Terms with zero coefficient row can be discarded. On one such product the scalar matrix factors through the pairing of the two spaces of forms by multiplication followed by the functional. Its rank is bounded by
$$
\min\{j+1,2D-1-j\}\le D.
$$
This proves $r\le Dq$ and the lower bound.

## 4. Packing $D$ independent obstructions into one direction

For the upper bound lift the core block diagonally. Partition the copies into groups of size at most $D$. For each group we build one Laurent column in the quotient by the saturated core, on both charts, starting in order $-1$. All constructions in this section are over $k$.

Number the copies within the group from $0$ through $l-1$, $l\le D$. Prescribe the order-$(-1)$ representatives $G_0,G_\infty$ so their difference in copy $i$ is
$$
G_0(z)-z^{-1}G_\infty(1/z)=z^{-i-1}u(1,z).
$$
Use zeros in the constant directions and outside this group. Such polynomial representatives exist by splitting the displayed Laurent column into its nonnegative and negative powers. They agree in the leading quotient.

These initial representatives extend to a compatible Laurent column in the full formal quotient. To see this inductively, suppose the mismatch on the overlap vanishes modulo the saturated core through order $n-1$, with $n\ge0$ next. In the first chart, remove the lower-order core terms and take the mismatch coefficient at order $n$ in the leading quotient on the overlap. Lift it to an ordinary Laurent column. Every Laurent polynomial is a sum of a polynomial in $z$ and $z^n$ times a polynomial in $1/z$. Therefore choose corrections in the two ambient chart modules at order $n$ canceling this mismatch in the quotient. This works independently at every order, giving compatible formal series with at most a simple pole in $t$. Denote the resulting quotient direction by $G$.

For the selected extra column of copy $j$ in this group prescribe as its target quotient image
$$
x^{D-1-j}y^j\,G .
$$
This starts at order $D-2=h$. Its obstruction in copy $i$ is the coefficient of $z^{-1}$ in $z^{j-i-1}$, exactly $\delta_{ij}$. Thus it has the same obstruction vector as the original column. For unselected extras prescribe zero.

All these targets are attained by genuine global lifts of the original columns. Start with any lifts. The differences from the targets in the quotient vanish below $h$ and have zero obstruction there. Section 2 therefore gives homogeneous corrections at degree $h$ and then at every subsequent degree to remove the differences. The resulting series columns lie in $k[[x,y]]$ and retain the given truncations.

Over $k(z)((t))$ their images modulo the core span at most one direction per group. The lifted matrix has rank at most $r\rho+\lceil r/D\rceil$ there and therefore over the original fraction field as well, by injectivity of the substitution. The lower bound proves equality. $\square$
