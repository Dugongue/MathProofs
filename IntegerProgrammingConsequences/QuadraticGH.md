# Quadratic Hilbert distortion for finite Gromov–Hausdorff spaces

Let $\mathcal M_n$ be the space of isometry classes of nonempty metric spaces with at most $n$ points in Gromov–Hausdorff distance. For all $n\ge2$,

$$
\boxed{\qquad\sqrt{\binom n2}\le c_2(\mathcal M_n)\le C n^2.\qquad}
$$

Here $c_2$ is least distortion into a real Hilbert space. More generally the upper bound is $C m$ on finite spaces with at most $m\ge1$ distinct positive distances, without any bound on the number of points.

The lower bound and the qualitative embedding problem are discussed in [Euclidean embeddings of finite Gromov–Hausdorff spaces](FiniteGromovHausdorff.md) and [Zava's questions](https://doi.org/10.2140/agt.2025.25.5153). We develop the nested set method of [the cubic bound](CubicGromovHausdorff.md). The main changes are to observe absolute thresholds, use bounded noise, and sample small gaps with an exponent strictly between one and two. The exponent controls two different sums. It lets every long interval contain a selected threshold with high probability, and it bounds the total squared variation of the selection angles over all scales.

## 1. Chains and observations

For a space $X$ write $0=t_0<t_1<\cdots<t_l$ for zero and the distinct positive distances, with $l\le m$. Set

$$
S_i=\{(x,x') : d_X(x,x')\ge t_i\},\qquad a_{S_i}=t_i-t_{i-1}.
$$

All other nonempty subsets of $X^2$ have weight zero. These data are invariant under pullback by a surjection of finite label sets, with positive sets pulled back and their weights unchanged. For every nonempty $S$ of positive weight its absolute threshold is $t_S=\min_S d_X$. As in the cubic bound, identify two subchains if their pullbacks by surjections from a common finite set agree. This is an equivalence relation by taking fiber products of witnesses. A matching of pulled-back chains identifies members in decreasing inclusion order.

For $\delta=d_{\rm GH}(X,Y)$ choose a common set of labels mapping onto both spaces such that the pulled-back distance arrays have supremum difference $2\delta$, using the correspondence formula. On these labels write $a,b$ for their weight arrays. We have

$$
|a_S-b_S|\le4\delta,\qquad |t_S(X)-t_S(Y)|\le2\delta
$$

where the second assertion is used on common positive sets. Indeed the weight is the positive part of the minimum on $S$ minus the maximum off $S$, including zero in that maximum.

For a dyadic scale $r=2^j$, $j\in\mathbb Z$, define

$$
u=\frac1{8\sqrt m},\qquad
f(v)=\min\left(1,\ \tfrac14 m^{-1/8}(v^{3/4}-u^{3/4})_++(2v-1)_+\right)
\quad (v\ge0).
$$

Select each $S$ independently with probability $\sin^2(\frac\pi2 f(a_S/r))$. Thus gaps of length at least $r$ are always selected. For the resulting subchain $T$ observe its class $[T]$ and the list

$$
\big(t_S+r\sqrt m\, Z_S\big)_{S\in T}
$$

in decreasing inclusion order. The $Z_S$ are independent of everything else, with density $\cos^2(\pi z/2)$ on $[-1,1]$ and zero elsewhere. Use the empty list for the empty chain. Denote the law by $\nu_r(X)$ and the square root of its density by $F_r(X)$, a unit Hilbert vector. The reference measure is Lebesgue measure on the separate Euclidean space for each class, with unit mass in dimension zero. There are countably many classes since the label sets are finite.

Let $\chi$ equal one on $[0,2]$, decrease linearly to zero at four and vanish thereafter. Put $\psi=f\chi$ and define

$$
A_r(X)=\min\left(1,\left(\sum_S\psi(a_S/r)^2\right)^{1/2}\right),
\qquad
\Psi(X)=\bigoplus_r r\sqrt m\, A_r(X) F_r(X).
$$

Each input uses finitely many scales. The map is invariant under pullback, so arbitrary labels do not enter its definition.

## 2. Summing the Lipschitz costs

For any $v,w\ge0$,

$$
\sum_r r^2\left(|f(v/r)-f(w/r)|^2+|\psi(v/r)-\psi(w/r)|^2\right)
\le C |v-w|^2 .
\tag{1}
$$

Indeed on every finite set of scales the squared derivative norm of $v\mapsto(r f(v/r),r\psi(v/r))_r$ is bounded almost everywhere by

$$
C\sum_{r : u<v/r<1}m^{-1/4}(v/r)^{-1/2}
+ C\sum_{r : 1/2<v/r<4}1\le C' .
$$

The first sum is geometric, with largest term at most $m^{-1/4}u^{-1/2}=\sqrt8$. Integrating and passing to the full sum proves (1). Also $\sum_r\psi(v/r)^2\le C$ uniformly, by geometric decay below $v/r=1/2$ and bounded overlap above. Consequently

$$
\sum_r A_r(X)^2\le Cm,\qquad
\sum_r r^2|A_r(X)-A_r(Y)|^2\le Cm\delta^2,
$$

using the reverse triangle inequality and at most $2m$ positive indices in the union of supports.

At a given scale, first retain the exact sampled subchain on the common labels. Forgetting this extra information contracts the distance between square roots of densities by Cauchy–Schwarz on each fiber. The inner product before forgetting is the sum over common sampled chains of the geometric mean of their probabilities times the affinity of their noise distributions. Without the noise factor the sum is a product of cosines of differences of selection angles, by independence. Its deficit from one is at most half the sum of squared angle differences.

For the noise factor, the square root of the one-dimensional density is a continuous piecewise smooth function of compact support with derivative of bounded $L_2$ norm. Translation by $h$ changes it by at most $C|h|$ in $L_2$, by integrating the derivative. Hence each coordinate affinity has deficit at most $C\delta^2/(mr^2)$, and the entire product has deficit at most $C\delta^2/r^2$. This gives

$$
\|F_r(X)-F_r(Y)\|^2
\le C\sum_S |f(a_S/r)-f(b_S/r)|^2+C\delta^2/r^2.
$$

Split the difference of the two maps into the coefficient change and the unit-vector change. The former costs at most $C m^2\delta^2$ in squared norm. In the latter, multiply the last display by $mr^2 A_r(X)^2$ and sum. For the first term use $A_r\le1$ and (1). For the second use $\sum_r A_r(X)^2\le Cm$. This proves

$$
\|\Psi(X)-\Psi(Y)\|\le Cm\delta.
\tag{2}
$$

## 3. Controlling all omitted intervals

For some universal $B$, with probability at least $9/10$ the sampled chain at scale $r$ has **every consecutive run of omitted gaps** of total length at most $B r\sqrt m$. To prove this, partition the gaps smaller than $r$ into consecutive segments separated by the gaps at least $r$. Within each segment make consecutive blocks greedily, stopping a block as soon as its length reaches $D r\sqrt m$, where $D\ge2$ is an absolute constant to be chosen. Leave the final incomplete part alone.

Consider a completed block with $h$ gaps and put $v_i=a_i/r$ within it. Its entries sum to at least $D\sqrt m$, and the entries below $2u$ contribute at most $2um=\sqrt m/4$. For $2u\le v<1$ the selection probability is at least $f(v)^2\ge c m^{-1/4}v^{3/2}$. Therefore the sum of the selection probabilities in the block is at least

$$
c m^{-1/4}\frac{(D\sqrt m/2)^{3/2}}{\sqrt h}
=c' D^{3/2}\sqrt{m/h}
$$

by Hölder. Independence bounds the chance of missing this entire block by $\exp(-c'D^{3/2}\sqrt{m/h})\le C h/(D^3m)$. Sum over disjoint blocks and choose $D$ large. When every completed block is hit, a run of omitted gaps can meet at most two consecutive blocks, including any incomplete part. Each block has length at most $(D+1)r\sqrt m$. This proves the claim with $B=2(D+1)$.

From an observation reconstruct an array on a representative of its chain class by assigning to each pair the noisy absolute threshold of the **last** selected set containing that pair, or zero if there is none. This rule respects pullback. On the event just proved the reconstructed array differs from the original in supremum norm by at most $(B+1)r\sqrt m$. Indeed the error without noise is exactly the length of a possibly empty run of omitted gaps up to the true distance, and the noise has magnitude at most $r\sqrt m$.

## 4. Separation, including arbitrarily wide gaps

Take $\delta>0$. Fix a large universal $K$ and choose a dyadic $r$ with

$$
\delta/(2K)<r\sqrt m\le\delta/K .
$$

At this scale $\|F_r(X)-F_r(Y)\|\ge c$ for $K>2(B+1)$. In fact the good observations of Section 3 from the two spaces are disjoint. Otherwise pull back the coincident class to common labels. The reconstruction agrees there, forcing the two distance arrays to differ by at most $2(B+1)r\sqrt m<2\delta$, a contradiction. The good sets can be taken measurable since each space has finitely many candidate chains with bounded noise boxes. Thus an event has probabilities differing by at least $4/5$, and any such difference is at most twice the distance between square roots by Cauchy–Schwarz.

If either $A_r$ is at least a small absolute $\eta>0$, the scaled component already separates by $c_\eta\delta$. Throughout we use the following observation for nonnegative coefficients and unit vectors,

$$
\|aF-bF'\|^2=(a-b)^2+ab\|F-F'\|^2.
\tag{3}
$$

Either the smaller coefficient is below half the larger one or the unit-vector distance is multiplied by at least a constant times the larger coefficient.

Suppose now both $A_r<\eta<1$. In either space all gaps below $r$ have total length at most $C_0 r\sqrt m$, with an absolute $C_0$ independent of $\eta$. Indeed entries $v=a_S/r<2u$ sum to at most $\sqrt m/4$. For $2u\le v<1$ we have $\sum v^{3/2}\le C m^{1/4}\eta^2$ by the definition of $A_r$ and the lower bound for $f(v)^2$. Hölder gives $\sum v\le C\sqrt m$. Fix $K$ large enough also that $2C_0/K<1/2$. There must be a gap at least $r$ on one side since the sum of both diameters is at least $2\delta$.

Take the least dyadic $s\ge r$ such that either space has a gap in $[s,2s)$. Since $\psi=1$ on $[1,2]$, we have $s\ge2r$ and one of $A_s(X),A_s(Y)$ equals one. All gaps in both spaces are below $r$ or at least $s$. At scale $s$ the latter are selected surely. For $0\le v<1$ and $h=r/s\le1/2$,

$$
f(hv)\le h^{3/4} f(v).
$$

Indeed the ramp vanishes at $hv$, and the positive-part power term obeys the inequality, including when $f(v)$ is capped at one. Hence the probability that even one smaller gap is selected in either given space is at most

$$
\frac{\pi^2}4\sum_{a_S<r} f(a_S/s)^2
\le C\eta^2(r/s)^{3/2}.
\tag{4}
$$

Compare first the laws using just the deterministic chains of gaps at least $s$, with the same noise. If their classes differ, the total variation distance is one. If the classes agree, some pair of corresponding absolute thresholds must differ by at least $\delta$. Otherwise, pulling back to common labels and using the last-set reconstruction without noise gives supremum error between the two original arrays at most $\delta+2C_0 r\sqrt m<2\delta$. The total variation distance on that single coordinate is at least $c\min(1,\delta/(s\sqrt m))$ by testing a half-line between the two centers and using that the noise density is bounded below on $[-1/2,1/2]$. Thus in both cases the total variation distance is at least $c r/s$.

Each true law differs in total variation from its deterministic-chain version by at most (4), by coupling with the same noise. Choose $\eta$ sufficiently small. The true laws remain separated by $c' r/s$ in total variation and therefore in distance of their square roots. Since one amplitude is one, (3) gives separation at least $c''s\sqrt m\,(r/s)\ge c'''\delta$. Together with (2) this proves the theorem.
