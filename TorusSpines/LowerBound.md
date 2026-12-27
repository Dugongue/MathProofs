# A logarithmic lower bound for vertex spines of the discrete torus

Let $S(m,d)$ be the minimum number of vertices to delete from the Cartesian product of $d$ cycles of length $m\ge3$ so that every remaining cycle has zero winding vector. Winding is measured by lifting unit steps to $\mathbb Z^d$ and dividing the total displacement by $m$.

**Theorem.** There is an absolute $c>0$ such that for all sufficiently large $d$,

$$
\liminf_{m\to\infty}\frac{S(m,d)}{m^{d-1}}\ge c\log d .
$$

This answers Alon's question in Section 5 of *Economical elimination of cycles in the torus* negatively. In particular the conclusion holds along even side lengths, written $2m$ in that paper. It matches the order in dimension of Alon's upper bound for large side lengths. We take the side length to infinity at each fixed dimension.

The argument uses lifts modulo twice the period. In the continuous limit the lift selects one point in each fibre almost everywhere. The deleted vertices give a single measure controlling all coordinate derivatives. We show by entropy that this measure has mass at least logarithmic in dimension.

## 1. Passing to a measurable section

Let $T_a=(\mathbb R/a\mathbb Z)^d$ with ordinary Lebesgue volume, and let $\pi:T_2\to T_1$ reduce coordinates modulo one. Suppose along a sequence $m\to\infty$ there are spines $B_m$ with $|B_m|/m^{d-1}\to b<\infty$.

In each connected component of the complement choose a starting lift and extend it along paths. This is consistent since closed walks decompose into cycles and backtracks. Reduce the lifts modulo $2m$ and divide by $m$. In $T_2$ put a half-open cube of side $1/m$ with each such point as lower corner. Write $u_m$ for the indicator of the union. Leave all cubes over deleted vertices empty.

In direction $i$ the variation measure $|D_i u_m|$ counts exposed faces perpendicular to that axis by area. A pair of adjacent undeleted vertices has matching lifts, including across a period cut. Thus each exposed face projects beside a deleted vertex, with at most two such faces per deleted vertex in that direction. Put

$$
\mu_m=m^{1-d}\sum_{v\in B_m}\delta_{v/m}
$$

on $T_1$. For every nonnegative continuous $\phi$ on $T_1$,

$$
\int(\phi\circ\pi)\,d|D_i u_m|\le 2\int\phi\,d\mu_m+o(1)
$$

by uniform continuity at fixed $d$.

By compactness for functions of bounded variation and weak compactness of bounded measures, pass to a subsequence with $u_m\to u$ in $L^1$ and $\mu_m\to\mu$ weakly. The limit $u$ is an indicator and $\mu(T_1)=b$. Summing $u_m$ over the sheets gives one except on a set of volume $|B_m|/m^d\to0$. Hence $u$ selects one sheet almost everywhere and $P=u\,dx$ is a probability on $T_2$ projecting to uniform volume. Lower semicontinuity of weighted variation gives

$$
\pi_*|D_i u|\le 2\mu\quad(1\le i\le d).
$$

We need a common bound upstairs. Let $A$ be the set of points of volume density $1/2$ for $\{u=1\}$. By the structure theorem for sets of finite perimeter, $|Du|$ is concentrated on $A$ [2]. Each fibre has at most two points of $A$. Indeed, on a small base ball the sheet indicators sum to one almost everywhere, so three densities of $1/2$ at its centre are impossible. Define a measure $\nu$ by

$$
\nu(E)=2\int_{T_1}\#(E\cap A\cap\pi^{-1}(x))\,d\mu(x).
$$

For a Borel set in a single sheet this dominates $|D_i u|$ by the projected bound applied to its intersection with $A$. Partitioning into sheets yields

$$
|D_i u|\le\nu\quad\text{for every }i,\qquad V=\nu(T_2)\le4b.
\tag{1}
$$

## 2. How much information is in a lift?

Assume for a contradiction that $V\le(\log d)/1000$ for arbitrarily large $d$. All logarithms and entropies use base $e$. Partition each coordinate of $T_2$ into $2n$ half-open bins of width $\delta=1/n$, where $n=d^3$. For a point sampled from $P$ let $Y_i$ be its bin in coordinate $i$ (numbered from zero) and $X_i=Y_i\bmod n$. Thus $X$ is uniform and the lift adds at most one bit per coordinate.

In fact

$$
H_P(Y\mid X)=o(1).
\tag{2}
$$

To see this, independently resample a base point inside its base bin box and compare its sheet label with the old one. Change one coordinate at a time. At each step the current base point is uniform. The probability of a label change in coordinate step $i$ is at most

$$
\frac1{2\delta}\int_{-\delta}^{\delta}
\int_{T_2}|u(x+h e_i)-u(x)|\,dx\,dh
\le \frac{\delta}{2} V .
$$

Indeed the resampling density is $1/\delta$ on displacements staying in the bin. There the sum of absolute differences over sheets is twice the indicator of a label change. Dropping the displacement restriction gives the first bound. The second uses the translation estimate for bounded variation, obtained by integrating a derivative for smooth approximants and passing to the limit. The two conditionally independent labels therefore disagree with probability at most $p=d\delta V/2$. Predicting the most probable label in each box has error at most $p$. Conditioning on the error event gives $H_P(Y\mid X)\le h(p)+pd\log 2=o(1)$ for large $d$, where $h$ is binary entropy.

Define a second probability $R=(P+\nu)/(1+V)$. For the binned laws relative entropy satisfies

$$
D(P_Y\Vert R_Y)\le\log(1+V).
\tag{3}
$$

The direction matters here since $\nu$ may be singular.

## 3. Conditional distributions in one coordinate

Take disjoint index sets $S,T$ and $i$ outside both, and put $W=(Y_S,X_T)$. Fix a value $w$ with $P(W=w)>0$. For $k$ modulo $2n$ write

$$
p_k=P(Y_i=k\mid W=w),\quad r_k=R(Y_i=k\mid W=w),\quad
a=\frac{R(W=w)}{P(W=w)}.
$$

For the next estimate the same bin maps are used on all of $T_2$. We have

$$
|p_{k+1}-p_k|\le \delta(1+V)a(r_k+r_{k+1}).
\tag{4}
$$

Indeed restrict $u\,dx$ to $W=w$ and project to coordinate $i$. The distributional derivative of the resulting density is the projection of $D_i u$ restricted to that cylinder. To justify the restriction, first test against products of a smooth function of coordinate $i$ and smooth functions of the other coordinates. Equality of the resulting measures in those other coordinates extends the identity to Borel cylinders. Integrating by parts against the triangular tent of slopes $1,-1$ on the two consecutive bins, zero outside, bounds the difference of the bin masses by $\delta$ times the restricted $\nu$ mass of their union. The tent is continuous and zero at the two outer endpoints, so this also follows by smooth approximation if $\nu$ charges bin boundaries. Use (1), $\nu\le(1+V)R$ and divide by $P(W=w)$.

Suppose $a\le4$ and $\sum_k|p_k-r_k|\le d^{-1/8}$. Set $K=4(1+V)$ and $\beta=(1-\delta K)/(1+\delta K)$. From (4), with $e_k=|p_k-r_k|$,

$$
p_{k+1}\ge\beta p_k-\delta K(e_k+e_{k+1}).
$$

Iterate $n$ steps. Summing the errors over starting bins costs at most $2K d^{-1/8}$ since $n\delta=1$ and $0<\beta<1$. Therefore

$$
\sum_k\min(p_k,p_{k+n})\ge\beta^n-2K d^{-1/8}
\ge e^{-4K}-2K d^{-1/8}\ge d^{-1/16}
\tag{5}
$$

for all sufficiently large $d$. We used $\delta K\le1/2$ and $4K\le16+0.016\log d$. Each pair of opposite bins represents the same residue. Since $h(x)\ge2(\log 2)\min(x,1-x)$, (5) implies

$$
H_P(Y_i\mid X_i,W=w)\ge(\log 2)d^{-1/16}.
\tag{6}
$$

## 4. Two orders of revealing the coordinates

For nonnegative $s,t$ with $s+t<d$, choose $(S,T,i)$ uniformly among triples as above with $|S|=s$, $|T|=t$. Define

$$
A_{s,t}=\mathbb E_{S,T,i}\mathbb E_{w\sim P_W}
 D(P_{Y_i\mid w}\Vert R_{Y_i\mid w}),\qquad
B_{s,t}=\mathbb E_{S,T,i} H_P(Y_i\mid X_i,Y_S,X_T).
$$

For fixed $t$ first reveal $X_T$ and then reveal the lifted coordinates outside $T$ in random order. By the chain rule for relative entropy, data processing and (3),

$$
\sum_{s=0}^{d-t-1}A_{s,t}\le\log(1+V).
\tag{7}
$$

The revealed list is a function of $Y$ and at each step the already revealed coordinates have precisely the indicated distribution of index sets.

In contrast, fix $r=d-s-t-1$. Choose a uniform set $J$ of $d-r$ indices. Reveal all $X_J$, then reveal $Y_J$ in random order. At a given step $S$ contains the earlier indices, $i$ is current, and $T$ consists of the later ones. Since $Y_S$ determines $X_S$, the entropy chain rule and (2) give

$$
\sum_{s=0}^{d-r-1} B_{s,d-r-1-s}
=\mathbb E_J H_P(Y_J\mid X_J)
\le r\log n+o(1).
\tag{8}
$$

Indeed the missing residues cost at most $r\log n$ and the full lift given all residues costs $o(1)$.

Sum (7) over $t$. Among the integers $\lceil\sqrt d\rceil\le r\le\lfloor2\sqrt d\rfloor$ some diagonal $s+t=d-r-1$ has sum of the $A_{s,t}$ at most $O(\sqrt d\log(1+V))$. Choose a uniform position on it, the corresponding random triple, and $w$ according to $P_W$. Pinsker's inequality and Cauchy–Schwarz give

$$
\mathbb E\sum_k|p_k-r_k|
\le O\left(d^{-1/4}\sqrt{\log(1+V)}\right).
$$

Thus the probability of exceeding $d^{-1/8}$ tends to zero. Also $\mathbb E a\le1$, so $a\le4$ with probability at least $3/4$. Consequently (6) holds with probability at least $1/2$ for large $d$. The left side of (8) is at least $(d-r)(\log 2)d^{-1/16}/2$, contradicting its upper bound $O(\sqrt d\log d)$.

This proves $V>(\log d)/1000$ for all sufficiently large $d$. Applying (1) to a sequence realizing the lower limit proves the theorem with $c=1/4000$. Only consistency of the lifts modulo twice the period was used, so the same bound holds if the surviving cycles are merely required to have even winding in every coordinate.

## Sources and status

1. N. Alon, *Economical elimination of cycles in the torus*, Combinatorics, Probability and Computing, Theorem 1 and Section 5. The question was identified through *Solved conjectures*, issue 3429.
2. L. Ambrosio, N. Fusco and D. Pallara, *Functions of Bounded Variation and Free Discontinuity Problems*, Oxford University Press, 2000, Chapters 3 and 4. We use compactness in bounded variation and De Giorgi's half-space blow-up theorem for sets of finite perimeter.

This is a written proof without formal verification or a claim of priority.
