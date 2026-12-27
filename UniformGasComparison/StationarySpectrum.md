# The first frequency shell of a weak stationary modulation

This informal argument concerns the periodic case of [Periodic intensity](PeriodicIntensity.md) with $v-\alpha u$ constant. In mean-density-one units write

$$
\kappa^2=\frac{3}{\pi\alpha},\qquad
d=1-\langle u\rangle,\qquad
\lambda^2=\min_{q\in\Gamma^*\setminus\{0\}} |q|^2/\kappa^2.
$$

The minimum is over the entire reciprocal lattice in cycles per length, including frequencies with zero coefficient. Our result uses only the following three constraints and $\langle u^3\rangle=1$ for smooth positive periodic $u$,

$$
-\Delta u=\frac{4\pi^2\kappa^2}{3}(u^3-1),\qquad
\langle u^4\rangle+2\langle u\rangle\le3,\qquad
\langle\nabla u\otimes\nabla u\rangle
=\tfrac13\langle|\nabla u|^2\rangle I.
$$

In particular $\kappa$ may vary. Smoothness follows by elliptic bootstrapping in the application. Row periodicity is unnecessary.

**Theorem.** For any sequence of nonconstant solutions of these constraints with $d\to0$,

$$
\limsup\frac{\lambda^2-1}{d}\le-\frac{47}{120}. \tag{1}
$$

In fact along any subsequence with $\lambda^2\ge1-3d/5$ the quotient converges to $-47/120$. Up to rotations the rescaled reciprocal lattices $\Gamma^*/\kappa$ then converge to the body-centered cubic lattice with shortest length one. The leading wave has four opposite pairs on tetrahedral axes, with equal amplitudes and phase sum $\pi$ modulo $2\pi$ when representatives sum to zero.

Thus for sufficiently small $d$, $\lambda^2\ge 1-d/3$ forces constancy and hence $C_{\rm LO}=U$ in the application. This gives a threshold at the linearized frequency and a first detuning estimate. The [low mode tests](LowModes.md) apply away from the small-contrast regime. We do not prove existence of the exceptional branch, or exclude stronger downward detuning.

## Reduction to a finite shell

Restrict to a sequence with $\lambda^2\ge1-3d/5$. Suppress sequence indices. Put $w=u-1$, $\varepsilon=\sqrt d$, $s=|q|^2/\kappa^2$. With $L$ the Fourier multiplier $s-1$,

$$
Lw=B:=w^2+w^3/3,\qquad
\langle w\rangle=-d,\qquad
2\langle w^3\rangle+\langle w^4\rangle\le0. \tag{2}
$$

The last identity uses $\langle(u-1)^3(u+1)\rangle=\langle u^4\rangle+2\langle u\rangle-3$. We have $\sum |w_q|^2\le 2d$ by $\langle u^2\rangle\le1$, and

$$
\sum s|w_q|^2=(\langle u^4\rangle-\langle u\rangle)/3\le d.
$$

All spatial norms below use cell average. In rescaled frequency space, unit balls contain a uniformly bounded number of frequencies by separation. Thus $\sum(1+s)^{-5/3}$ is bounded, by dyadic shells. Hölder on the coefficients followed by Hausdorff–Young gives $\|w\|_5\le c\varepsilon$ (use the coefficient norm in $\ell^{5/4}$). Therefore $\|B\|_{5/3}=O(d)$ and $\|B_q\|_{\ell^{5/2}}=O(d)$. Away from every fixed neighborhood of $s=1$, the $\ell^{5/3}$ norm of $1/(s-1)$ is bounded. Hence the sum of absolute coefficients of $w$ there is $O(d)$. The sum of their squared moduli times $1+s$ is also $O(d^2)$ by Hölder with exponents $5/4,5$ applied to $|B_q|^2$ and $(1+s)/(s-1)^2$.

Pass to a subsequence on which all rescaled vectors in a fixed ball of radius two converge as a finite list. The modes approaching length one form the shell $S$, identified by their limiting vectors. Write $w=\varepsilon Y+\varepsilon^2 Z$, with $Y$ supported on $S$ and $Z$ supported off it. The preceding bounds give uniform absolute summability of both coefficient lists and bounded rescaled gradient norms. Take the limits of the shell coefficients to form a real trigonometric polynomial $y$. Equations (2), including $\langle B\rangle=d$, and isotropy give

$$
\langle y^2\rangle=1,\qquad \sum_{p\in S}|y_p|^2p\otimes p=I/3. \tag{3}
$$

These limiting vectors span three dimensions. To justify a common lattice indexing, take three independent ones and their approximants as bases of sublattices. Their indices in the full lattices are bounded, since the covolumes of the latter are bounded below by the volumes of disjoint packing balls of radius $\lambda/2$. Passing to another subsequence fixes the index and the subgroup of fractional coordinates modulo one, since denominators divide the index. Thus all frequencies can be indexed on a common abstract lattice with varying basis matrices converging to an invertible matrix. The limit lattice has minimum one, and $S$ is its entire shortest shell. Products and averages of the limiting polynomials use these fixed additive relations.

On each fixed off-shell index the coefficient of $Z$ converges to that of

$$
z=L_0^{-1}(y^2)_{S^c},
$$

where $L_0$ uses the limiting squared lengths minus one. This follows from (2) divided by $d$, and in particular $z_0=-1$. Also $(y^2)_S=0$. Indeed

$$
\sum_{q\ne0}(s-1)|w_q|^2
=d^2+\langle w^3\rangle+\langle w^4\rangle/3
\le d^2-\langle w^4\rangle/6.
$$

The negative terms have total magnitude at most $(3d/5)\sum_{q\ne0}|w_q|^2=O(d^2)$. At each shell index $|(s-1)w_q|/d\le c\sqrt{|s-1|}\to0$, proving the claim by (2).

## A fourth-moment obstruction

Put $X=\langle y^4\rangle$ and
$$
H=\sum_{|p|>1}\frac{|(y^2)_p|^2}{|p|^2-1}.
$$
The preceding upper estimate and convergence of the shell give $H\le1+3/5-X/6$ by retaining finitely many positive terms. The total noncentral mass of $|(y^2)_p|^2$ is $X-1$, and its moment with weight $|p|^2-1$ is $1+X/3$. Indeed $y$ has unit rescaled frequency, so integration by parts against $y^3$ gives $\sum |p|^2|(y^2)_p|^2=4X/3$. Cauchy–Schwarz gives

$$
\frac{(X-1)^2}{1+X/3}\le H\le \frac85-X/6,
\qquad X<5/2. \tag{4}
$$

If every zero-sum quartet among the active shell vectors were two opposite pairs, then $X=3-3\sum |y_p|^4\ge5/2$, since (3) applied along $p$ gives $2|y_p|^2\le1/3$. Consequently a nonpaired quartet exists.

## Lattice geometry

Write the quartet as $p_1+\cdots+p_4=0$. Repeated vectors are impossible by equality in the triangle inequality. The three vectors $a=p_1+p_2$, $b=p_1+p_3$, $c=p_1+p_4$ are mutually orthogonal by unit length and the sum relation. Their squared lengths $A,B_*,C_*$ are at least one and sum to four. The lattice generated by the quartet consists of the rectangular lattice generated by $a,b,c$ and its translate by $(a+b+c)/2$. Its covolume is $\sqrt{AB_*C_*}/2\le(4/3)^{3/2}/2$. A proper superlattice would have covolume below $\pi/6$, impossible by packing. Thus the only shortest vectors are the eight half-diagonals and any axes of length one.

By the off-diagonal entries of (3) all four opposite half-diagonal pairs have equal weight. Indeed the three signed sums given by the products of two coordinate signs vanish, determining equality of the four weights. If $P$ is their combined mass, an axis of squared length $A$ contributes $1/3-PA/4$ in its own direction, necessarily zero if $A>1$. Hence all lengths above one agree, and every axis of length one has positive weight. Every shell coefficient is therefore nonzero. For each shell index this implies $s-1=O(d)$ by the preceding quadratic estimate. In particular (2) gives $(Y^2)_S=O(\varepsilon)$.

Exactly one unit axis is impossible. A half-diagonal frequency has just one unordered representation as a sum of two frequencies in $S$, the appropriate signed unit axis and the half-diagonal with that sign reversed. This contradicts $(y^2)_S=0$. We treat the two remaining cases.

## Shell detuning and two unit axes

Along a further subsequence let $\ell_p=\lim(s-1)/d$ on the shell. We will use

$$
\sum_{p\in S}\ell_p |y_p|^2=2(H-1)+X/3. \tag{5}
$$

To see this multiply the shell equation in (2) by $Y$ and average, dividing by $\varepsilon^3$. The term $\langle Y^3\rangle/\varepsilon$ tends to zero as justified below. The other terms tend to $2\langle y^2z\rangle+X/3$ by finite coefficient convergence and uniform summability. Here $\langle y^2z\rangle=H-1$.

If there are no unit axes there are no shell triples and $\langle Y^3\rangle=0$. With two unit axes, the squared lengths are $1,1,2$. Use coordinates relative to $a,b,c$. By translations choose the coefficients $A_1,A_2$ of the first two axes real positive. Denote the four coefficients at $(\pm1,\pm1,1)/2$ by $h_1,h_2,h_3,h_4$ in sign order $++,+-,-+,--$. The four half-diagonal equations $(Y^2)_S=O(\varepsilon)$ imply

$$
A_1h_3+A_2h_2,\quad A_1h_2+A_2h_3,\quad
A_1h_4+A_2h_1,\quad A_1h_1+A_2h_4
=O(\varepsilon)
$$

where the bound holds for each expression. Hence $h_2+h_3,h_1+h_4,A_1-A_2=O(\varepsilon)$, using the nonzero limiting moduli. The two axis equations give $R_1,R_2=O(\varepsilon)$ for

$$
R_1=\Re(h_1\overline h_3+h_2\overline h_4),\qquad
R_2=\Re(h_1\overline h_2+h_3\overline h_4).
$$

Then $R_1+R_2=\Re((h_1+h_4)\overline{(h_2+h_3)})=O(\varepsilon^2)$. All triples involve an axis, so $\langle Y^3\rangle$ is a fixed multiple of $A_1R_1+A_2R_2=O(\varepsilon^2)$. This proves (5) in both cases.

In the two-axis limit (3) gives $P=2/3$ and all twelve coefficients have modulus $1/\sqrt{12}$. The relations give $h_4=-h_1$, $h_3=-h_2$ and $\Re(h_1\overline h_2)=0$ in the limit. A translation in the third coordinate makes $h_1$ positive, so the half-diagonal coefficients are proportional to $(1,\pm i,\mp i,-1)$. Squaring gives the following masses for $|(y^2)_p|^2$ grouped by squared length,

$$
\begin{array}{c|rrrrr}
|p|^2&0&1&2&3&4\\ \hline
\text{mass}&1&0&0&2/3&1/12
\end{array}
$$

For instance these entries can be checked by summing the products of coefficients over ordered pairs of the twelve vectors with each given vector sum, then squaring the modulus and summing within each length. Thus $X=7/4$ and $H=13/36$. Equation (5) gives $-25/36$ on its right, below $-3/5$, impossible.

## Four tetrahedral directions

In the remaining case $A=B_*=C_*=4/3$. The four coefficients at the chosen zero-sum representatives have modulus $1/\sqrt8$. Write $\theta$ for the sum of their phases. The noncentral masses of $|(y^2)_p|^2$ are

$$
\begin{array}{c|rrr}
|p|^2&4/3&8/3&4\\ \hline
\text{mass}&3(1+\cos\theta)/4&3/4&1/8 .
\end{array}
$$

Indeed each axial sum receives two unordered pairs of representatives or their negatives. The twelve mixed differences and eight doubles have no competing representations.

Vary the phase of just one representative and its conjugate. The shell equation paired with the corresponding phase derivative of $Y$ has left side zero because opposite modes have the same multiplier. There are no shell triples. Dividing by $\varepsilon^3$ and passing to the limit gives $\langle y',2yz+y^3/3\rangle=0$, where the prime denotes this phase variation. Equivalently the derivative of $H+X/6$ vanishes, by self-adjointness of $L_0^{-1}$ off the shell. The table shows the coefficient of $\cos\theta$ is strictly positive, so $\sin\theta=0$. The choice $\cos\theta=1$ violates (4). Thus $\cos\theta=-1$, $X=15/8$ and $H=59/120$.

Finally the limiting detunings $\ell_p$ are equal. The coefficient equation after division by $\varepsilon^3$ is $\ell_p y_p=(2yz+y^3/3)_p$ on the shell. Translation can make the four representative phases equal because their only linear relation is that they sum to zero. Every permutation of them is an orthogonal symmetry preserving the lattice, the polynomial and the multiplier. Hence (5) gives each $\ell_p=-47/120$. The shortest vector lies in this shell for all large indices. The argument applies after extraction from every subsequence with $\lambda^2\ge1-3d/5$, which proves the asserted limits and (1).
