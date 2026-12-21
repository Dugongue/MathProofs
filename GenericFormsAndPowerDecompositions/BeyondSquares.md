# Passing the first Koszul degree by a linear margin

Let $R=k[x_0,\ldots,x_m]$ over an infinite field. Write $N_u=\binom{u+m}m$ for $u\ge0$, and $N_u=0$ otherwise.

**Theorem.** Fix $m\ge2$. There exist $\delta_m>0$ and $d_0(m)$ such that for any $1\le r<2^m$, and general homogeneous $f_i$ of arbitrary degrees $d_i\ge d=\min_i d_i\ge d_0(m)$, the Hilbert function of $R/(f_1,\ldots,f_r)$ for every $0\le t\le (2+\delta_m)d$ is
$$
N_t-\sum_i N_{t-d_i}+\sum_{i<j} N_{t-d_i-d_j}.
$$
In this entire interval the first syzygies are precisely the Koszul relations with unique polynomial coefficients. The constants work in every characteristic. This proves the corresponding initial segment of Fröberg's conjecture, including a linearly growing interval where the pair corrections can be nonzero.

The following transfer gives a finite test for the size of the interval. Its use of powers has no separability requirement.

## A finite test

Take $D\ge 2$ such that $\binom{D+m-1}{m-1}\ge r$. Suppose for some degree-$D$ forms $F_i$ the only degree-$2D$ relations are the $\binom r2$ independent Koszul relations. We can choose general $F_i$ with this property by openness of both rank conditions. For any integer $q\ge1$ and **any** $d_i\ge Dq$, the conclusion holds up to and including degree $(2D+1)q-1$.

Fix distinct $a_1,\ldots,a_r\in k$. Also require the $F_j$ to restrict independently to each of the hyperplanes $x_0=a_i^q x_1$. Each is a nonempty open condition by the dimension assumption and surjectivity of restriction. Their finite intersection with the preceding open set is nonempty.

There are no relations in degree less than $2D$. Indeed, multiply one by a power of $x_0-a_1^q x_1$ to reach degree $2D$. Reduction of each coefficient of the resulting Koszul combination modulo this linear form forces every scalar in that combination to vanish.

Put
$$
G_j=F_j(x_0^q,\ldots,x_m^q),\qquad
\ell_i=x_0-a_i x_1,\qquad e_i=d_i-Dq,\qquad f_i=\ell_i^{e_i}G_i.
$$
Given $\sum_i g_i f_i=0$ of total degree $t<(2D+1)q$, separate all coefficients $\ell_i^{e_i}g_i$ into monomial residue classes modulo $q$ in every exponent. The ring is free over the subring of $q$th powers of the variables with basis $x^\alpha$, $0\le\alpha_j<q$. Each summand yields a relation of total degree $(t-|\alpha|)/q\le2D$ on the $F_i$ after renaming the powered variables. Thus
$$
\ell_i^{e_i}g_i=\sum_j h_{ij}G_j
$$
for a unique alternating matrix with entries homogeneous of degree $t-2Dq<q$, where a negative degree forces zero. Here alternating means skew with zero diagonal also in characteristic two.

If $e_i>0$, reduce row $i$ modulo $\ell_i$. The restricted $G_j$ are the restrictions of the $F_j$ at $x_0=a_i^q x_1$ evaluated at $x_1^q,\ldots,x_m^q$. Separate residue classes again in these remaining variables. Every multiplier has degree less than $q$, so each residue gives a scalar relation. Independence forces $\ell_i$ to divide every $h_{ij}$. Divide the row and repeat to obtain $\ell_i^{e_i}\mid h_{ij}$.

Skew symmetry and coprimality now give $h_{ij}=\ell_i^{e_i}\ell_j^{e_j}b_{ij}$ with $b$ alternating. Cancelling gives $g_i=\sum_j b_{ij}f_j$ uniquely, since each such representation yields the preceding unique matrix $h$. Thus the map from the second Koszul term is injective and its image is the full first kernel. These are open conditions together, by the two lower bounds on ranks and the fact that successive maps compose to zero. Intersect over the finite interval of $t$. Dimension counting proves the formula. No triple term enters, and once a graded quotient vanishes it stays zero, so positive truncation agrees with this formula throughout.

## Uniformity

Choose $D$ large enough for all $r<2^m$ using the [first Koszul degree theorem](GeoSquares.md) and the hyperplane dimension bound. Take $q=\lfloor d/D\rfloor$ and $\delta_m=1/(3D)$. For $d\ge 6D^2$,
$$
(2D+1)q>(2+1/D)d-(2D+1)>(2+\delta_m)d.
$$
This proves the theorem. In particular the argument does not require any upper bound on the ratio of the largest degree to the smallest.
