# An input bound on the second separation

Use three positive masses in two or three dimensions, Newtonian gravity with constant one and collision-free motion for $0\le t\le1$. These units cost little. For original total mass $M$ and time $T>0$ use length $(MT^2)^{1/3}$, time $T$ and mass $M$. Work in the center-of-mass frame and restore the ballistic center at output. All physical quantities below are dimensionless in these units. The pair order is immaterial. Write $r$ for the smallest of the three distances, $d_2$ for the second smallest, $E$ for centered energy and $J$ for the norm of centered total angular momentum.

For the closest pair at time zero, define $V_0$ to be the velocity of the third body relative to the pair center. Ties can use any deterministic rule. Put
$$
 B=2+1/\min_i m_i+|E|+|V_0|+1/J.
$$
Here and below a polynomial bound means a fixed universal polynomial of the displayed parameter. No minimum separation of the binary over the evolution enters it.

**Theorem.** If $J>0$, then $1/d_2$ is bounded by a polynomial in $B$ throughout the interval. In particular an arbitrarily tight binary need not incur a correspondingly large cost in the [regularized algorithm](Atlas.md). This is a quantitative use of the classical angular momentum exclusion of triple collision. For background see [Sundman theorem revisited](https://www.sciencedirect.com/science/article/pii/S016727892400335X).

## Proof

In the centered frame and for $r\le1$, conservation of energy gives
$$
 |v_i|\le C/\sqrt r
$$
for a polynomial $C$ in $B$, since the positive potential sum is at most $1/r$. Choose a closest pair with relative position $q$, relative velocity $v$ and reduced mass $\mu$. Let $Y$ run from its center of mass to the third body, $R=|Y|$, $V=\dot Y$ and $\nu$ the outer reduced mass. The angular momentum vector is
$$
 \mu q\times v+\nu Y\times V.
$$
The first term has norm at most $2C\sqrt r$. Choose an inverse-polynomial $\delta\le1$ so small that for $r\le\delta$ this is at most $J/2$ and
$$
 R\ge J\sqrt r/(4C)\ge 4r.
$$
Indeed $|V|\le 2C/\sqrt r$ and $\nu\le1$. One may use $C=4B^2$ and $\delta=(32CB)^{-2}$. Thus both external separations are at least $3R/4$. The closest pair is unique and cannot change on a connected component of $r<\delta$.

Within such a component the external acceleration satisfies $|\ddot Y|\le C_0/R^2$ for an absolute $C_0$, by directly subtracting the acceleration of the pair center from that of the third body. The angular estimate implies $|Y\times V|\ge\lambda=1/(2B)$. Hence
$$
 R''\ge\lambda^2/R^3-C_0/R^2,\qquad
 W=(R')^2/2+\lambda^2/(2R^2)-C_0/R
$$
satisfies $W'\le0$ whenever $R'<0$.

At entry through $r=\delta$, $R\ge4\delta$ and $|V|\le2C/\sqrt\delta$. If the component contains time zero, $|V_0|\le B$ and $R(0)\ge\lambda/B$. Therefore both types of entry have polynomially bounded $W$ and inverse radius. At any interior left endpoint of an interval of strict decrease, $R'=0$ and $R''\le0$ by the right-hand derivative. Then $R\ge\lambda^2/C_0$, giving the same bounds. During decrease, use
$$
 W\ge \lambda^2/(4R^2)-C_0^2/\lambda^2
$$
to bound $1/R$. Increasing segments preserve the lower bound, and stationary points below $\lambda^2/C_0$ have positive second derivative and are approached through decrease unless at entry. Thus $1/R$ is uniformly polynomial. Outside the components $d_2\ge\delta$. This proves the claim.

## A version for zero angular momentum

For arbitrary angular momentum use instead
$$
 B_*=2+1/\min_i m_i+|E|+|V_0|+\max_{0\le t\le1}1/d_2(t).
$$
This is finite on every compact collision-free interval. An upper bound on this parameter suffices for the same algorithm. At nonzero angular momentum the theorem supplies one from initial data.

For either parameter choose an inverse-polynomial $\eta$ below one eighth of the guaranteed second separation and below $1/8$. During $r<2\eta$ both external forces and the outer acceleration are polynomially bounded. The outer velocity at entry is bounded by energy at $r=2\eta$ or by $|V_0|$. Integrating for at most one time unit bounds $|V|$ uniformly. Put $g=m_i+m_j$ and $h=|v|^2/2-g/r$. Then
$$
 E=\mu h+\nu |V|^2/2-\sum_{a=i,j}m_a m_k/|q_a-q_k|.
$$
This bounds $|h|$ by a polynomial even during a very close approach. These bounds are independent of the count of visits. One can first bound $h$ on $r<2\eta$ and then take a much smaller chart threshold without recomputing that bound.

## Bit-size consequences

For rational original inputs of total bit length $N$, the normalization uses only rational operations and one fixed-degree root. Nonzero centered angular momentum before normalization has a nonzero rational component of magnitude at least $2^{-O(N)}$. Hence $B\le2^{O(N)}$. A dyadic upper estimate within a constant factor can be found in polynomial bit time by approximating the summands to absolute error at most $1/16$ in normalized units, using $O(N+1)$ guard bits with a sufficiently large constant. Inverse distances initially are at most exponential by rational coordinate separation. The same bounds allow the closest pair to be chosen by exact comparison of squared distances.
