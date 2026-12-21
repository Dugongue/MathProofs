# An exact threshold for infinitely many coefficients chosen after observing the bases

Fix a nonempty finite or countable family $\mathcal U$ of sequences of nonzero real numbers tending to zero. Assume $\|u\|_\infty\le1$ for each $u$ and for every $\delta>0$ only finitely many members have norm above $\delta$. Any countable list can be put in this form by fixed nonzero scalar factors. Fix $0<\epsilon<1/2$ and a Hausdorff gauge $g$ with $g(r)/r\to\infty$ at zero.

For a compact host $K\subset[0,1]$ write $m$ for its uniform probability and define the mean translation loss
$$
 \Omega_K(r)=\frac{1}{r}\int_0^r |K\mathbin{\triangle}(K+s)|\,ds
 \quad(r>0),\qquad \Omega_K(0)=0.
$$
All translations here are on the line. A coefficient envelope is any sequence $b_i\ge0$ of finite numbers.

**Theorem.** There is a single compact $K$ with $|K|>1-\epsilon$ having the following dichotomy for **every** envelope.

1. If $\sum_i\Omega_K(b_i)<\infty$, then for almost every independent draw $x_i\sim m$, **every** choice $|c_i|\le b_i$, **every** assignment $u^{(i)}\in\mathcal U$, and every $\eta>0$, the set
   $$
   \{0<t<\eta:\ x_i+t c_i u^{(i)}_j\in K\ \text{for all }i,j\}
   \tag{1}
   $$
   has infinite Hausdorff $g$-measure and dimension one. The assertion remains true for any joint law on $K^{\mathbb N}$ whose one-coordinate densities are uniformly bounded with respect to $m$, with arbitrary dependence.
2. If $\sum_i\Omega_K(b_i)=\infty$, then for almost every independent draw $x_i\sim m$ one can choose $|c_i|\le b_i$ leaving **no positive time** even for a single prescribed member $u\in\mathcal U$ used at all bases. In fact only one nonzero term of $u$ is needed in this direction.

The common time may depend on all the choices. The probability-one set can depend on the envelope. The first assertion includes using the **same random base** at every index. The exceptional sets throughout can be taken Borel by the explicit sufficient events in the proof.

For every $u\in\mathcal U$ the set of nonzero scales admitting **any** translate into $K$ is null, even for a common Hausdorff gauge $f$ with $f(r)/r\to\infty$. At every fixed nonzero scale the possible translations are null too.

This proves a sharp threshold on constructed hosts. The threshold uses the actual translation losses of the resulting compact set. No claim about this dichotomy for arbitrary positive-measure compact sets is intended.

## Orbit interpretation

For every compact set of positive length, $\sum_i\Omega_K(b_i)<\infty$ is exactly the condition that $\mu=m^{\mathbb N}$ be absolutely continuous with respect to $\bar\mu=\int_0^1\mu_s\,ds$, where $\mu_s$ translates $\mu$ by $(s b_i)_i$. Here is a direct argument. Write $\omega(s)=|K\mathbin{\triangle}(K+s)|$. Subadditivity and evenness give
$$
 \sup_{0\le s\le r}\omega(s)\le 3\Omega_K(r)
$$
by averaging $\omega(s)\le\omega(v)+\omega(v-s)$ over $0\le v\le r$. Thus under summability the sum $\sum_i\omega(s b_i)$ tends to zero as $s\downarrow0$ by dominated convergence and translation continuity. Total variation distance of the products is bounded by this sum divided by $2|K|$, by coordinatewise coupling. Averages over shrinking positive intervals converge in total variation and are dominated by $\bar\mu$.

Conversely if $\mu\ll\bar\mu$ then $\mu_s$ is continuous at zero in total variation. Indeed this holds for $\bar\mu$ by translating the averaging interval. Approximate the density of $\mu$ in $L^1(\bar\mu)$ by bounded continuous functions and use continuity of each integrand along the action. For all sufficiently small $s>0$ the probability $\mu_s(K^{\mathbb N})$ is therefore at least $1/2$. This probability is the product of $1-\omega(s b_i)/(2|K|)$, so the sum of the deficits is bounded there. Integrate over $0<s<h$ for some fixed small $h$. This gives summability at $h b_i$, and hence at $b_i$ by subadditivity, subdividing each translation into $\lceil 1/h\rceil$ equal steps and using the supremum bound.

Thus on the hosts below, the product orbit condition exactly predicts the ability to realize all coefficient choices at independent typical bases, with a large set of times. Compare [Kakutani's product criterion](https://doi.org/10.2307/1969123) for the general method of testing overlaps in products.

## Construction and stage estimates

We use the finite-stage estimates proved in [One compact host with countably many simultaneous prescribed copies](InfinitePrescribedCopies.md), Sections 2–5. For the preceding fixed-scale concentration idea see lings520's [Left to Solve note 2892200](https://lefttosolve.com/api/desk/board?problem=Erdos120.erdos_120.R2.H2&since=0). We detail the changes, since the location and size of the gaps are essential.

Use a **single** unit interval at every stage. At stage $h$ choose $p_h=p$ with $p_1$ sufficiently small for the total measure budget, $p_{h+1}\le10^{-6}p_h$, and $p<1/100$. The preceding stages have removed only finitely many open arcs of small total length. Take $p$ small enough for a closed interval $U_h$ of length $p$ in the interior of the previous remainder, away from all previous deletion endpoints. Include its interior in the coarse open set $V$ of Section 2. Its measure is now at most $6p$, and we include an open $2\gamma$-neighborhood of $V$ of measure below $7p$ in the exceptional base set $W_h$.

Choose
$$
 M_h=\lceil 1/p\rceil,\qquad r_h=p/(100(M_h+1)).
$$
The two fine deletions have the form
$$
 H_h=
 \left(V\cap\bigcap_{\nu=1}^{M_h+1}\{z: \|Q_\nu z\|<r_h\}\right)
 \ \cup\
 \left(V\cap\bigcup_{\mathrm{marked}\ D}\{z: \operatorname{dist}(z,D)<\Delta_h\}\right),
 \tag{2}
$$
where the marks of grid cells are now independent with probability $1/4$, and the spacing $\Delta_h$ is the reciprocal of an integer. Set
$$
                 K=[0,1]\setminus\bigcup_{h\ge1} H_h
$$
using periodic deletions pulled back to the interval. Choose $6\sum_h p_h<\epsilon$.

Here are the parameter choices for the cited estimates.

* For nullity take the first $h$ sequences in an enumeration, or the entire finite family. Keep width $p$ in the first coarse periodic test, with $L=\lfloor pn/2\rfloor$ for $n$ sufficiently large. In the **fine** test use a grid of $B$ arcs of length $r_h$ such that every arc of length $2r_h$ contains one. Require
  $$
    (4n+1)B^{M_h+1}(1-r_h^{M_h+1})^L<2^{-h}/(16h),
    \qquad (3/4)^L<2^{-h-4}.
  $$
  Both hold by increasing $n$ before choosing the probes. The same finite trigonometric approximation, increasingly separated probes and successive frequency choices of Sections 2–3 give the scale-projection estimate. The second coarse probe test and fine marks give the fixed-scale estimate with $(3/4)^L$ in the missed-mark probability. The enlarged $V$ still has finitely many endpoints.
* For keeping times, test lists of at most $M_h$ bases with coefficients bounded by $h$. For $0\le t\le1$, only velocities $v=c_i u^{(i)}_j$ with $|v|\ge\gamma$ need be tested at bases outside $W_h$. Thus only sequences of norm at least $\gamma/h$ can contribute and only finitely many terms in each. This is precisely where the finiteness assumption on large members of $\mathcal U$ is used. Let $N\ge1$ bound the total number of retained positions. Put $D=(r_h/4)^N$ and $\sigma_h=D(3/4)^{9N}/8$. These are fixed before choosing the starting depth $a_h$.
* Choose $a_h$ above the preceding final depth, satisfying
  $$
   \inf_{0<r\le2^{-a_h}} g(r)/r\ge h\prod_{k=1}^h\sigma_k^{-1},
  $$
  with the smaller gauge $\min(g(r),r\log(1/r))$ near zero. Require the open $2^{-a_h/2}$-neighborhoods of previous endpoints and of 0 and 1 to have total length below $p$. Include these neighborhoods and all the stripes $\{\|Q_\nu x\|<3r_h\}$ in $W_h$, so $|W_h|\le10p$.
* In Section 4 use the $M_h+1$ frequencies and forms in $M_h$ coefficients, with the bump of radius $r_h/4$. The linear independence step uses only that the number of frequencies exceeds the number of coefficient variables. The finite net and concentration proof with mark probability $1/4$ then gives the same descendant assertion with the stated $\sigma_h$. More explicitly, for any such tuple of bases outside $W_h$, at times $t=2^{-l}u$ with $1\le l\le a_h$, in every dyadic depth-$a_h$ subinterval of $[1,2]$ in $u$, at least a fraction $\sigma_h$ of the cells at a common final depth avoid $H_h$ for **all** terms of that tuple. The estimates use the lower bound $\gamma$ on nonzero retained speeds, with constants allowed to depend on the entire stage before $\Delta_h$ is chosen.

This proves both nullity claims by the same finite scale covers and common gauge interpolation as in Section 5. We next impose further conditions on the random marks that hold with probability tending to one as the mesh decreases. They are compatible with all the preceding estimates.

## A quantitative supply of nearby gaps

Choose the meshes sufficiently small that $\Delta_{h+1}<\Delta_h/2$ and
$$
             p_{h+1}/\Delta_{h+1}\ge2p_h/\Delta_h .
$$
We can arrange that $H_h$ has at most $C p_h/\Delta_h$ interval components in $[0,1]$, with $C$ absolute. Indeed the gate is fixed first, the fine periodic part is fixed before choosing the mesh, and the number of grid cells within one mesh of the gate is bounded by $6p_h/\Delta_h$ plus a constant times the gate component count. Make the mesh small enough to absorb all fixed component counts.

There are at least $p_h/(200\Delta_h)$ distinct grid cells in $U_h$ whose interiors are entirely kept at this stage, with the **next** cell entirely deleted in its interior. To verify availability, take candidate indices $k$ with the four cells $k-1,k,k+1,k+2$ inside $U_h$ and cell $k$ disjoint from the first periodic stripe in (2). That stripe has length $2r_h$ on the unit interval and finitely many endpoints before choosing the mesh. For small enough mesh at least $p_h/(2\Delta_h)$ candidates remain. Restrict to one residue class modulo four retaining at least a quarter of them. Independently in each group request no marks at $k-1,k,k+1$ and a mark at $k+2$. Its probability is $(3/4)^3/4>1/10$. The claimed count thus holds with probability tending to one. The enlargement by one mesh in (2) gives exactly the required neighboring deleted cell while leaving the interior of $k$ intact. Earlier stages leave all of $U_h$ intact.

For $r>0$ put
$$
          P(r)=\sum_h p_h\min(1,r/\Delta_h),\qquad P(0)=0 .
$$
We claim that
$$
                 \Omega_K(r)\asymp P(r), \tag{3}
$$
and that a set of $x\in K$ of length at least $c P(r)$ lies just to the left of an open gap $(z,z+\Delta_h)$ of $K$ from one stage $h$, with
$$
                 0<z-x<\min(r,\Delta_h)/8 . \tag{4}
$$
Here an open gap means an open interval disjoint from $K$, with no maximality requirement.

For the upper bound in (3), each stage contributes at most $C'\min(p_h,p_h r/\Delta_h)$ to the translation difference by its length and component estimates. The unit interval endpoints contribute $2\min(1,r)$, absorbed into the first term with a constant depending on the construction.

For the lower bounds, at stage $h$ use the last width $w=\min(r,\Delta_h)/8$ of each of the retained cells just found. Their interiors meet (4) before later deletions and have total length at least
$$
                p_h\min(1,r/\Delta_h)/1600 .
$$
Later deletions cost at most $7p_{h+1}$. If $r\ge\Delta_1$, the first stage already works with a fixed positive fraction of $P(r)$. Otherwise let $\Delta_{h+1}\le r<\Delta_h$. The two geometric bounds give
$$
              P(r)\le 2p_h r/\Delta_h+2p_{h+1}.
$$
If $7p_{h+1}\le p_h r/(3200\Delta_h)$ use stage $h$. Otherwise use stage $h+1$, whose initial strip length is at least $p_{h+1}/1600$ and whose later loss is at most $7\cdot10^{-6}p_{h+1}$. In both cases (4) holds on length comparable from below to $P(r)$. For the chosen stage the single translation $2w$ sends all these surviving points into the gaps. The supremum bound in the orbit argument proves the lower estimate in (3).

## Convergence and one common time set

Suppose $\sum_i P(b_i)<\infty$. In particular $\sum_i b_i<\infty$ by the first term near zero and the fact that $b_i\to0$. At stage $h$ call an index active if $b_i\ge\Delta_h$. The sum over stages of $p_h$ times the active count is finite. In particular the number of active bases is at most $M_h$ for all sufficiently large $h$.

Take a draw with uniformly bounded marginal densities as in the theorem. The expected number of active pairs $(h,i)$ with $x_i\in W_h$ is finite. For an inactive pair a segment of radius $b_i$ about $x_i$ can cross into $H_h$ only if the base lies within $b_i$ of one of its endpoints, including the interval boundaries. The expected number of these exceptions is bounded by a constant times
$$
              \sum_h\sum_{i: \ b_i<\Delta_h} p_h b_i/\Delta_h<\infty.
$$
Also only finitely many $x_i$ are within $b_i$ of 0 or 1 almost surely. All bases avoid all individual endpoints almost surely. Consequently there is a positive time cap within which **every** inactive pair is safe for all allowed velocities and every position stays inside the unit interval. Indeed the finitely many exceptions are handled by the strictly positive distance of each involved base from the relevant endpoints. Every velocity is bounded by $b_i$.

Choose $H$ arbitrarily large, beyond all active pair exceptions and the count threshold, with $H>\sup_i b_i$. Set $l=a_H$ and use the whole band $2^{-l}[1,2]$ below the cap and $\eta$. Any index active at a stage before $H$ is active at $H$, and its base avoids $W_H$. Its displacements on this band are smaller than $2^{-a_H/2}$ for $H$ sufficiently large, so earlier endpoints cannot be crossed. At each stage $h\ge H$ apply the descendant assertion to precisely the active indices at that stage, for the given tuple of sequences and coefficients.

As in Section 5 of the companion proof, take fair binary digits up to each starting depth and uniform choices among successful continuations up to the corresponding final depth. For $a_h\le m<a_{h+1}$ each cylinder of length $2^{-m}$ has mass at most $2^{-m}\prod_{k=H}^h\sigma_k^{-1}$. Thus intervals of length $2^{-l}r$ with $2^{-m-1}<r\le2^{-m}$ in the time coordinate have mass at most $(6\cdot2^l/h)g(2^{-l}r)$. This gives infinite Hausdorff measure for the smaller gauge and hence the asserted size of (1). All probability-one conditions were imposed before selecting coefficients or sequences.

## Divergence and an explicit coefficient choice

Suppose $\sum_i P(b_i)=\infty$. Fix any nonzero term $v$ of the prescribed sequence. For each dyadic $s>0$ consider (4) at $r=s b_i|v|$ for the $i$th draw, ignoring zero $b_i$. Since
$$
          P(s|v|b_i)\ge \min(1,s|v|)P(b_i),
$$
independence and the second Borel–Cantelli lemma give infinitely many successful indices almost surely for every such $s$. Enumerate the dyadic bands $[s,2s]$, assigning a fresh successful index to each. For its gap put $d=z-x_i>0$ and choose
$$
                    c_i=2d/(s v).
$$
Then $|c_i|\le b_i$. For every $t$ in its band the point $x_i+t c_i v$ lies between $z+d$ and $z+3d$, strictly in the gap by (4). Use zero coefficients at unused indices. Every positive time has been excluded. This proves the dichotomy. $\square$
