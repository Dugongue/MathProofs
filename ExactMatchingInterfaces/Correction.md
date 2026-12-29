# Low-dimensional corrections from short cycles

This note concerns three enumerations in [Yu Cong, Sections 6 and 12](https://hexagonmath.org/pdf/2612.10078v1#page=22). The formal dimension can be logarithmic even for one cyclic group. A box of polylogarithmic side in logarithmically many coordinates can already be too large.

## 1. A rank estimate

Let $G$ be an explicitly enumerable finite abelian group of order $q$, with characters $\psi_1,\ldots,\psi_d$ into $\mathbb R/\mathbb Z$. Each usable object $C$ has $g(C)\in G$ and rational label $c(C)\in\mathbb R^d$ satisfying
$$
    c_i(C)\equiv\psi_i(g(C))\pmod1,\qquad
    \|c(C)\|_\infty\le\gamma .
$$
In applications $C$ is a short cycle. No congruence on individual edges is required. Let $L\ge d\ge1$ be integers with $2L\gamma<1$ and write $\pi(a)=\sum_i a_i\psi_i$.

**Proposition.** For integer tests $a,a'$ of one-norm at most $L$, equality of $\pi(a),\pi(a')$ implies
$$
                  a^\top c(C)=(a')^\top c(C)
$$
as real numbers for every usable object. Moreover, if the real span of usable labels has dimension $r>0$, then
$$
                         (1+\lfloor L/r\rfloor)^r\le q .        \tag{1}
$$

**Proof.** The difference is integral and has absolute value strictly smaller than one. Select $r$ coordinate functionals independent on the span. Tests supported there with entries from zero to $\lfloor L/r\rfloor$ have distinct restrictions to the span. Hence their images under $\pi$ are distinct.

Assume below that $q\le N^{O(1)}$, $d,L$ are polylogarithmic in $N$, and $L/d$ is at least a fixed positive power of $d$. Then $r=O(\log(2N)/\log\log(3N))$. For $d\le\sqrt{\log(2N)}$ use $r\le d$, and otherwise use (1). This covers the sixth power test bound with auxiliary integer $h\ge d$ in the cited correction. If $d=0$ there is no coordinate test to make.

## 2. Optimizing over tests without listing all their lifts

Consider maximization of
$$
                   \sum_C y_C |a^\top c(C)|
$$
over nonnegative packings on the usable objects with common constraints independent of $a$. Assume a polynomial bit algorithm for one test, returning optimal value, a polynomial support optimum and any required certificate. Then the values for **all** integer tests in the one-norm ball can be classified with at most $q$ oracle calls. Construct one representative per reachable character by the signed-sum program with steps $0,\pm\psi_i$ and length $L$. Optimize once per representative. A signed subpacking obtained from the optimum for one representative gives the same scalar score for every test of that image. If an LP dual certificate involves auxiliary variables depending on individual arcs, solve afresh for each finally selected test. Equality on cycles alone need not imply equality on open walks.

For the short cycles used in the reserve step, nonnegative lengths $\ell_e$ dominate $\|c_e\|_\infty$. A rounded unit cap $\sum_{e\in C}\lfloor2n\ell_e/\gamma\rfloor\le n$ and at most $n$ steps give actual length at most $\gamma$. All cycles of length at most $\gamma/2$ pass. Use the layered flow formulation for one test, recording origin, step, units and a chosen sign. Send flows returning to their origin, using linear costs for visits and lengths. A closed walk splits into cycles of no larger length and units and changing signs separately never decreases the objective. Thus the formulation is exact for the rounded family under vertex load and total length caps. Rational decomposition into polynomially many paths in the layered graph and subsequent cycle splitting give the support bound.

Partition tests by a threshold into narrow and other tests according to the optimum. From each other image choose its subpacking label $v$ witnessing $|a^\top v|\ge\delta/2$ when the threshold is $\delta$, by keeping the better of the positive and negative contributions. There are at most $q$ such vectors. One also needs a basis of the **actual integer vectors** of narrow tests, since later errors on long walks need not be functions on the group. That set can be much larger than $q$.

For any rational linear functional $u$, maximize $u^\top a$ among all narrow tests. In the same program add weight $\pm u_i$ when taking step $\pm\psi_i$, zero on padding. Keep a maximum and a realizing word per state. At the end keep just narrow images. Every word gives an allowed vector even if terms cancel, and every allowed vector occurs. This is polynomial in $q,L,d$ and the bit size of $u$. Negating $u$ gives the minimum.

**Basis selection.** On either set one can deterministically find an independent spanning list such that every vector in that set has all coordinates at most two in absolute value in the list. Begin with an empty list. Maximize both signs of a basis of linear forms vanishing on the current span to extend it whenever possible. Fix independent coordinate rows for the resulting span. If a coordinate of some vector in the current basis has magnitude greater than two, exchange that column for this vector. The absolute determinant on the fixed rows more than doubles. Maximizing the two signs of each coordinate is available by the preceding program or by scanning the explicit vectors. For $s$ columns of rational entries of at most $b$ bits the nonzero determinant is between $2^{-O(s^2 b)}$ and $2^{O(s^2 b+s\log(2s))}$ by clearing denominators and expanding. Thus only polynomially many exchanges occur. Cofactors bound the bit sizes of the queried forms. The zero span needs no columns.

This replaces exact determinant maximization for the following estimates. With $W=\{\sum_i t_i v_i: |t_i|\le T\}$ from the selected subpackings,
$$
            s_W(a)\ge T\delta/4
$$
on every other test, since $|a^\top v|\le 2\sum_i|a^\top v_i|$. If all selected narrow basis tests incur absolute error at most $L e$, all narrow tests incur error at most $2dLe$ by linearity. For $T=800dh^4/\delta$ and $e=1/(10^4dL)$ these give at least $100h^4$ and less than $1/8$ respectively, as needed for the wide and narrow alternatives of the cited Lemma 8. The narrow test estimate concerns real errors before reduction modulo one.

## 3. Exact search over integer translates

Suppose a rational polytope described by polynomially many linear inequalities has an affine image $u+Z\subset\mathbb R^d$. Assume $Z$ lies in the span of explicit usable labels and $\|z\|_\infty\le B$ there. For a rational target $b$ and $0\le e\le1/4$ decide and exhibit
$$
            z\in Z,\quad m\in\mathbb Z^d,\qquad
            \|u+z-b-m\|_\infty\le e .                           \tag{2}
$$
For $B$ polylogarithmic the cost is polynomial under (1) and the size assumptions following it. There is **no** bound needed on the magnitudes of $u,b$ other than polynomial bit length.

Choose coordinate rows on a basis matrix for the explicit span so every other row is a combination with coefficients at most two in absolute value. Use the exchange procedure of Section 2 on this finite set of rows. The resulting map from the selected $r'$ coordinates to all coordinates has infinity norm at most $2r'$ for $r'>0$. Enumerate a grid on $[-B,B]^{r'}$ of mesh $1/(32r')$, including the endpoints. Extend each grid point linearly to the whole span. Some grid point is within $1/16$ in every coordinate of any given $z$. Hence for every solution of (2) its integer vector is the unique componentwise nearest integer to $u+z_{\rm grid}-b$ at some enumerated point. Try these integer vectors by **exact** rational feasibility for (2) in the original variables. Arbitrary tie breaking on other points is harmless. For rank zero take just zero. The number of calls is at most $(3+64r'B)^{r'}$ for $r'>0$, with $r'\le r$. All computations use polynomial bit length by the minor bounds and rational linear programming. The mesh finds candidate integer parts only and does not consume any slack of the requested accuracy.

This applies both to a box of coefficients with $\sum_i T\|v_i\|_\infty$ polylogarithmic and to a subpacking of an explicitly supplied packing $F$ with $\sum_C F_C\|c(C)\|_\infty$ polylogarithmic. Thus it treats the translate loops for the correcting reserve and for the initial fractional request in the cited Sections 6 and 12, respectively, subject to the shortness and order hypotheses. In Section 12 the small quantity is the label of each **individual** supply cycle, bounded by a constant times $T$ times its price, with the price cutoff adjustable below $\gamma/T$. The total label budget involves $T/r_0$, which is separately controlled there.

## 4. Preserving the short-cycle hypothesis

The statements concern the character-valued applications. They do not hold for arbitrary real labels in the abstract conditional implementation lemma. In particular independent dyadic rounding on physical arcs may destroy congruences.

Suppose labels modulo one are relative character gains plus endpoint potential differences. If the characters have power-of-two denominator $Q$, retain their exact values and round only the potentials to a sufficiently fine dyadic mesh dividing $1/Q$. One may take potentials modulo one. This costs polynomial bit length and leaves every closed gain unchanged modulo one. For each arc use the real representative nearest the former label and increase the length bound by the rounding error allowance. With potential errors at most $\nu$, each arc incurs at most $2\nu$ error. A sum on $s$ arcs then incurs at most $2s\nu$. Choosing $\nu$ below $\epsilon/(100n(k+4))$ accommodates the old, new, reserve and $k$ packet terms of at most $n$ arcs each, with room for rounding lengths upward. One can instead use exact rational labels throughout if their bit bounds are already available. In the closed-block construction, any private subdivided chain must be traversed in full, and any cycle using a long artificial or capped chain exceeds the short-cycle budget. The congruence is needed only for the remaining physical cycles.

In particular the polynomial group of [Quotas](Quotas.md) supplies suitable denominators under its bounded-price decoding condition. Shortness must be imposed after all rescalings and before applying (1). The argument above removes three enumerations under explicit hypotheses. It does not implement all the rerouting steps of the preprint or change a potentially superpolynomial number of recursive calls into polynomially many.
