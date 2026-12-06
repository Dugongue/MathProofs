# Several deletions in the rank-and-splitting sphere pair

The original rank-and-splitting pair has an exact several-deletion spectrum. Its optimum unpinned height depends only on the earliest damaged stage, but its projected degree spectrum records every damaged stage. In particular two consecutive cuts can release the sign of a previously nonnegative degree and force an exactly quadratic increase in the height of a prescribed witness. A second fixed version allows the checking signal to restart after each cut, with an exact height formula for every specified binary schedule.

## 1. Stage conventions

The construction uses a compact ray fibre \(K\subseteq2^{\mathbb N}\), given by its occupied-cylinder bits. A finite word \(s\in\mathbb N^r\) passes the splitting test if a binary splitting system through height \(r\) exists in \(K\) with label length at most \(j+s_{j-1}\) at level \(j\). Enumerate the nonempty tests \(s_i\) by the weight \(\sum_j(s_{ij}+1)\) and a fixed tie order. Let \(\beta_i\) be the bit that the test failed. Define

\[
 E_n=\{H\in\mathbb N^{\mathbb N}:\ \nexists i<n\ (\beta_i=1,\ s_i\preceq H)\},
 \qquad L_n=\min_{H\in E_n}\max(1,\sup_j H_j).
\]

Every test among the first \(n\) involves at most \(n\) coordinates, each at most \(n-1\). Thus \(E_n\) depends only on the first \(n\) coordinates and the choice \(H=(n,0,0,\ldots)\) is available. The numbers \(L_n\) are finite and nondecreasing. For each \(n\ge1\), the construction fixes a canonical bounded vector \(\widehat H_n\) for its first \(n\) cap coordinates, together with the finite test witnesses, of height \(L_n\).

Write \(Q_i(Y)=0\) for the original rank rows with their pinned bit inputs. These are a fixed, locally finite list of homogeneous quadratics after inserting a unit. For a set \(I\) of row indices, let

\[
R(I)=\min\{\max(1,\sup_a|Y_a|):Q_i(Y)=0\ \ (i\in I),\ Y\text{ respects the pins}\},
\]

using \(+\infty\) when there is no bounded solution. Write \(R_k=R([0,k))\). Every finite subfamily has a solution by the escape-prefix construction. A closed Baire certificate tree can be supplied with a disjoint branch of strictly decreasing natural sequences, which has arbitrarily long finite paths and no infinite path. A finite collection of forbidden-prefix checks can be passed by such an escape word longer than every prefix tested. Encode digits by finite integer clocks \(d_j=4d_{j+1}+1\) until the first zero flag. Full degree solutions give exactly the intended closed certificates. In particular a Cantor–Bendixson rank audit gives the original derivative or rank stratum as its intact witness space.

In the original fixed pair, stage \(i\) contains the following residuals.

- A signal equality \(c_{i+1}-c_i=0\), with \(c_0=1\) pinned. Optionally use a localization switch with \(u_{i+1}=u_i\) and a stage-zero guard forcing \(u_0=0\) over \(\mathbb Z\).
- The rank row \(Q_i\), gated by \(c_{i+1}\), or by \(c_{i+1}(1-u_i)\) in the localized version. The inputs of the homogeneous row are copied with that multiplier. Thus a nonzero multiplier imposes the original row over \(\mathbb Z\).
- The finite test of the first \(i+1\) coordinates of monitor \(i+1\), gated by \(c_{i+1}\). It asks that these coordinates extend to a member of \(E_{i+1}\). The fixing rows for monitor \(i\) are gated by the same signal. They require its first \(i\) coordinates and finite test witnesses to be their canonical data of height \(L_i\). There are no finite test or fixing rows for monitor zero.
- For \(n\le i\), the tail equation \(c_{i+1}H_{n,i}=0\). Each tail coordinate \(H_{n,j}\), \(j\ge n\), is required to be a sum of four squares separately in stages \(j\) and \(j+1\). A finite-prefix coordinate \(H_{n,j}\), \(j<n\), has the same nonnegativity requirement in stages \(n-1,n\). These sign requirements are unconditional.

The finite tests have witnesses within the height of the cap vector. To reject a forbidden word, choose one differing coordinate by Boolean indicators. Divide its selected cap by two through the bits of the target numeral, testing the lower bits and whether the remaining quotient is nonzero. The quotient and the division bits never exceed the original cap in magnitude, and nonnegative quotients admit four-square witnesses for the Boolean nonzero test. Thus the target numeral contributes no large degree. Gate an entire homogeneous quadratic by substituting a private copy of each input, including its unit, multiplied by the outgoing signal. When inactive, all these copied inputs are zero. Fixing to the canonical numerical data uses a Horner chain on pinned bits, scaled by that same signal. It likewise vanishes when inactive.

Each finite stage, with residuals \(F_j\), has its own critical wrapper

\[
w_j=1+2F_j,\qquad 2v_j=w_j(w_j-1),\qquad
p_j=\prod_{\ell\le j}w_\ell,\qquad S_j=\sum_{\ell\le j}v_\ell,\qquad
p_{\rm last}S_{\rm last}=0 .
\tag{4}
\]

The products and sums use binary chains. In an intact stage each \(w_j\) is odd, so the nonnegative triangular numbers must all vanish. Hence all \(F_j=0\), and the auxiliary degrees are unique. Removing any one displayed row permits arbitrary exposed input. If a \(w\) row is absent, set its \(w\) to zero. If a \(v\) row is absent, use its value to cancel the other triangular numbers. If a product row is absent, set its output zero. If a sum row is absent, set its output to minus the later terms. If the final row is absent, evaluate all defining rows. If the only nonzero residual is a single \(-1\), these repairs have height at most one.

A quadratic row uses a collared four-ball attached by the corresponding integral sum of Whitehead products of the variable spheres. In \(S^2\) its image class is the row evaluated on the degrees, times the Whitehead square. The latter has infinite order. A full row block therefore imposes exactly its degree row. In a block containing one or more deleted open four-simplices, radial projection from a point of any one missing interior gives a relative retraction on the remainder, after composing with the attaching map. The PL mapping cylinder, separate product collar and ball cap can be chosen from finitely many templates. Approximating the puncture retraction relative to its attaching base gives a fixed PL retraction for each template and choice of missing simplex. Countably many blocks cause no compatibility problem, since their ball interiors are disjoint and the pair is locally finite. [Čadek, Krčál, Matoušek, Vokřínek and Wagner](https://arxiv.org/abs/1302.2370) · [Whitehead, §10](https://doi.org/10.1112/plms/s2-45.1.243) · [Cohen, §4](https://annals.math.princeton.edu/1967/85-2/p03)

## 2. The exact spectrum on the original pair

Delete any nonempty collection of open four-simplices, finite or infinite, and let \(D\subseteq\mathbb N\) be its set of damaged stages. Put \(k=\min D\). A damaged stage is a stage with at least one of its individual row blocks punctured. The following describes the projection onto the original rank variables, all monitor cap and tail degrees, and optionally the exposed signal variables. Auxiliary wrapper values are not projected.

First fix integer signal sequences \(c,u\). They must satisfy the original pins, the equalities \(c_{i+1}=c_i\) and \(u_{i+1}=u_i\) at every \(i\notin D\), and the stage-zero localization guard if \(0\notin D\). Over \(\mathbb Z\) this guard forces \(u_0=0\), its slack values to vanish, and its gate values to be uniquely determined. Omit \(u\) if that switch was not installed. With these signals specified, the projection is exactly the following conditions.

1. Impose \(Q_i(Y)=0\) at every intact stage with nonzero rank multiplier. At all other stages there is no additional rank condition.
2. For \(n\ge1\), the first \(n\) entries of monitor \(n\) are fixed to \(\widehat H_n\) when \(n\notin D\) and \(c_{n+1}\ne0\). They belong to the first-\(n\) projection of \(E_n\) when \(n-1\notin D\) and \(c_n\ne0\). Apply both conditions if both tests are active. In addition they are nonnegative whenever either \(n-1\) or \(n\) is intact.
3. A tail entry \(H_{n,j}\) is zero if \(j\notin D\) and \(c_{j+1}\ne0\). It is nonnegative whenever either \(j\) or \(j+1\) is intact. Apart from these conditions its signed integer value is free.

Necessity holds because every intact wrapper enforces all its residuals. For sufficiency, first choose the arithmetic data in every undamaged requirement. An active fixing condition and its earlier active test are compatible since the fixed vector was chosen to pass that test. If only the test is active, choose its finite comparison witnesses. If both are inactive, use arbitrary respective auxiliaries, except that any surviving sign constraint needs its four-square witnesses. Assign the copied, gated inputs from the chosen signals. Now every intact stage solves its residuals. At each damaged stage use the critical repair for one missing row, with those same exposed values. If more rows have been lost, restrict that filling. This assignment and gluing work for arbitrary \(D\); all stages are finite and locally finite in the source.

When the signals are not requested, this has an exact simpler form. The rank conditions are precisely the first \(k\) original rows. The finite data of monitors \(n<k\) are fixed to their canonical values, and the first \(k\) coordinates of monitor \(k\) are in \(E_k\). Later finite monitor coordinates are free with the sign restrictions from item 2. Each tail at index \(j<k\) is zero. The tails at \(j\ge k\) have exactly the sign restrictions from item 3. Every arbitrary solution obeys this list because all stages before \(k\) are intact. Every tuple in the list is realized by taking \(c_i=1\) through \(k\), zero thereafter, and \(u_i=0\). In particular for **monitor \(k\)** a tail entry at \(j\ge k\) may be any integer exactly when both \(j,j+1\in D\); otherwise that entry may be any natural number.

The unpinned optimum degree height is

\[
\max(R_k,L_k)
\tag{5}
\]

for every such collection of holes. The intact prefix gives the lower bound. For the upper bound, take the minimum-height single-hole witness for any one of the holes at stage \(k\), then restrict it to the remaining subcomplex. The same argument works for a prescribed **nonnegative** stream \(H\in E_k\) on monitor \(k\), replacing (5) by \(\max(1,R_k,\sup_jH_j)\). This checks the single-cut height formula and its extension to natural cap data. The signed spectrum in item 3 requires a separate bound.

### A sharp signed-tail exception

In both stages \(k,k+1\), delete one open simplex from the block for the final row \(p_{\rm last}S_{\rm last}=0\), and delete no other simplex. Prescribe \(H_{k,k}=-N\) for \(N\ge1\). Use the sign residual convention \(H-\sum_\ell a_\ell^2\) at both appearances of this positivity row. Then the exact minimum whole degree height is

\[
\max\bigl(R_k,L_k,N(2N-1)+1\bigr).
\tag{6}
\]

Indeed only the final row of each wrapper is relaxed; the defining triangular and sum rows are intact. The sign residual at stage \(k\) is at most \(-N\), contributing at least \(N(2N-1)\) to its final sum. If \(c_{k+1}=0\), the signal residual is \(-1\) and contributes another one. If \(c_{k+1}\ne0\), the tail-zero residual \(c_{k+1}H_{k,k}\) has magnitude at least \(N\); either sign contributes at least \(N(2N-1)\ge1\). All contributions to the sum are nonnegative. This proves the lower bound together with the prefix costs. To attain it take the earliest drop, all squares of that negative tail zero, old rank variables at height \(R_k\), and ordinary finite lag data at height \(L_k\). Stage \(k\) then has just the two specified violations, and stage \(k+1\) only its copy of the sign violation. Their products and partial sums stay within the displayed bound. This pins a degree of size \(N\) while requiring height quadratic in \(N\), for fixed rank input and stage.

For sign residuals \(\chi_i(H-\sum_\ell a_\ell^2)\) with \(\chi_i\in\{1,-1\}\) in the two stages, replace the last term of (6) by the two terms \(N(2N-\chi_k)+1\) and \(N(2N-\chi_{k+1})\) inside the maximum. The same calculation gives equality.

## 3. A sharp restart version

There is a fixed variant that has an exact height formula for arbitrary prescribed binary restarts. Keep the old pair's stage conventions and integer input. Change the signal residual to \(-(c_{i+1}-c_i)^2\), add a private fuse \(\theta_i\) with residual \(\theta_i-1\), and use the stage activity

\[
g_i=c_i c_{i+1}\theta_i
\]

through two binary multiplication rows. Replace all old outgoing gates by \(g_i\), still multiplying by \(1-u_i\) on rank rows when the localization switch is used. The signs and incidence equalities remain unconditional. In the intact case all signals and fuses are one, so the new scalar wires are unique, and the original rank-fibre homeomorphism persists. On an intact stage with two prescribed equal binary endpoints, \(g_i=c_i\).

For arbitrary damaged stages \(D\), prescribe a binary schedule \((c_i)\) with \(c_0=1\) and equality through every intact stage. In the optional localized version prescribe the integral setting \(u_i=0\). Let

\[
J=\{i\notin D:c_i=1\}.
\]

Call a family of nonnegative prescribed monitor streams compatible if the test of monitor \(n\) holds when \(n-1\in J\), its first \(n\) entries equal the canonical data when \(n\in J\), and its tail at \(j\) is zero when \(j\in J\). For any set \(P\) of prescribed monitors, the exact bounded optimum is

\[
\max\left(1,\ R(J),\
\sup_{\substack{n\ge1\\ n-1\in J\ {\rm or}\ n\in J}}L_n,\
\sup_{\substack{n\in P\\ j\ge0}}H_{n,j}\right).
\tag{7}
\]

An empty supremum of input magnitudes is zero. If the rank equations on \(J\) have no solution, the prescribed schedule has no realization. If they have solutions but none bounded, (7) gives infinite height. Incompatible monitors give no realization.

The lower bound uses the intact stages in \(J\), the prescribed degrees and the units. For matching upper bounds, use a rank solution at the desired finite height and put each unprescribed active monitor at its canonical data, the others at zero. Use the prescribed compatible streams where required. At a damaged stage with different endpoints set \(\theta_i=1\). Then \(g_i=0\) and the sole residual is \(-1\) from the squared signal equality. At a damaged stage with both endpoints one set \(\theta_i=0\). Then the sole residual is \(-1\) from the fuse. At a damaged stage with both endpoints zero set \(\theta_i=1\), so every residual vanishes. The guarded copies are zero at all damaged stages, and the sign residuals can be made zero there by the assumed nonnegative monitor data. Thus the height-one repair suffices at each damaged stage. All active witnesses and fixing-chain values have the bounds in (7). This also proves existence without a global height bound whenever the conditional rank equations and the monitor data are consistent.

If \(J\) is finite and the prescribed streams have finitely supplied bounded data, all the displayed finite-box rank and active monitor minima are effective. The only lag term for unrestricted monitor streams is \(L_{\max J+1}\) when \(J\) is nonempty. Hence different selected intervals between holes can test late finite splitting data even with an early hole present. With the signals free, (5) continues to hold on the restart variant by taking the earliest drop.

## 4. Metric scope and audit

Use the unit Euclidean simplex length metrics on the original source and on each retained subcomplex. On any of these families, finite optimum degree height \(H\ge1\) gives optimal global Lipschitz constant between absolute multiples of \(\sqrt H\). The degree-area inequality on each standard named sphere gives the lower bound, since the subcomplex path metric restricts to distances no larger than the sphere's intrinsic distances. For the upper bound use based degree maps whose Lipschitz constants are \(O(\sqrt{1+|d|})\) by a square-grid disk construction. Compose with the fixed retractions, and use linear \(S^3\to S^2\) nullhomotopies on the collars of intact row blocks. Their template constants are uniform. Gluing along finite piecewise simplex paths gives the estimate also for infinitely many cuts. A globally Lipschitz witness in (6) consequently has cost of order \(N\) for fixed other data, even though the prescribed sphere itself has degree of order \(N\). [Berdnikov, Theorem 1.1](https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/topo.12239)

The old single-cut formulas use natural monitor caps, as ensured by the duplicated sign rows in the single-cut setting. Formula (6) gives the different height rule after both sign rows are relaxable. To protect a coordinate against \(b\) damaged stages, put \(b+1\) unconditional copies in distinct stages. The data prescribed in (7) are nonnegative.
