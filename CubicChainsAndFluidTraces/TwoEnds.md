# Two ends of one observation

There is a single sequence of horizontal finite-energy initial velocities in $\mathbb R^3$ with the following properties. Use unforced incompressible Navier–Stokes at viscosity one and observe just the vertical velocity at the origin,

$$
v_x(t)=u_{x,3}(t,0),\qquad t>0.
$$

Here $x$ is a real unit vector of coefficients, the initial data depend linearly on $x$, and the map is bounded above and below from $\ell^2$ into $L^2$. Its operator norm into $B^1_{2,\infty}$ can be arbitrarily small. The fields are smooth off the origin. All the solutions are global and smooth at positive times. The initial vertical component and its free heat evolution vanish identically.

The sequence has pairs of fields marked by binary strings. For a decision oracle $A$ keep the member of each pair specified by the corresponding bit of $A$, together with all unpaired fields. Use **the same retained sequence** for both questions.

**Finite excitations near zero.** For a nonempty finite set $S$ use the vector $x_S=|S|^{-1/2}\mathbf1_S$. Identify two sets precisely when

$$
\lim_{t\downarrow0}\big(v_{x_S}(t)-v_{x_T}(t)\big)=0 .
\tag{1}
$$

For every $A$ the relation on the finite names has a polynomial-time complete invariant relative to $A$, and every class is finite. It admits a polynomial-time canonical form relative to $A$ **if and only if** $\mathsf P^A=\mathsf{NP}^A$. The same equivalence holds for returning an equivalent excitation with cardinality at most $|S|^{1-\epsilon}$ times the minimum, for some fixed $0<\epsilon<1$. Every set of size up to any preassigned constant can be made alone in its class. The relative length bound can have any arbitrarily slowly diverging exponent as specified in [Canonization, Theorem 2](Canonization.md).

**Real directions at infinity.** For two fixed unpaired coefficient positions write their values $a,b$. Which nonnegative integers $e$ admit any real unit vector on the retained sequence with

$$
a=eb,\qquad v_x(t)=o(t^{-3/2})\quad(t\to\infty)?
\tag{2}
$$

For every $A$ this index set is $\Sigma^1_1(A)$-complete. For real slopes the corresponding existence set is complete analytic, hence not Borel. The big-oh version has a witness at every real slope. On a fixed subsequence of positive integer slopes, independently of $A$, the unit solutions of (2) modulo sign are homeomorphic to the spaces of infinite chains on the fixed cubic of [Two consecutive pairings](Lifts.md). Each such space includes the full witness information, including the bottom lines carried in coefficient blocks.

The first problem uses finite input names, as in the cited canonization theorem. The second quantifies over all square-summable coefficients. These scopes are essential. The statements neither decide $\mathsf P$ versus $\mathsf{NP}$ nor assert that a finite-time apparatus can measure a limit exactly.

## 1. The common list of coordinates

Use the signed three-color construction of [Canonization, §§3–8](Canonization.md), including the splitting of columns for local uniqueness if desired. The full countable set of admissible names before applying the oracle is the common coordinate list. There are infinitely many unpaired names. For each binary string $q$ there are infinitely many pairs consulting $A(q)$ because the query widths are unbounded over input lengths. In the Boolean tableau one may explicitly include a spare slot with unconstrained query and answer subject only to the path rules, of width at least $n+1$ for input length $n$. This changes neither feasibility nor the polynomial bounds.

For the long-time construction use one designated pair for each $q$, and the unpaired names for the remaining coordinates. Force unused coordinates to vanish on the big-oh locus by square equations. This assignment may be made effective, for example by taking the first available pair per string in a fixed effective listing. Put the two pencil slots and all ordinary expression variables among the unpaired names. For each designated pair add two equal-weight coordinates with logical values $y_{O_i}$ and $h-y_{O_i}$ for a binary cube coordinate $O_i$, putting the first in the member kept for bit one. Here $i$ numbers $q$ in length-lexicographic order and $h$ is the constant coordinate of [the decay construction, §2](Signal.md). Use weights $2^{-i-1}$ and the squared linear identities on the new coordinates, so no extra variables survive at $h=0$. Permitting just the indicated member forces exactly $O=A$. The unused coordinates are precisely those outside the named blocks and expression variables and outside the designated pairs. All these conditions are imposed on solutions of the long-time test only. No deletion besides the canonization permissions is made.

In [the fixed pencil construction, §4](Signal.md) use an independent Cantor label for the real-slope tree component. For **even** nonnegative integer slopes $2n$, use the program with index $n$ enumerating forbidden cylinders relative to the bit coordinates $O$. The invalid finite configurations still form an effectively open set before fixing $O$. A violation has a finite prefix, a finite stage and finitely many bit answers sufficient for its verification. This yields precisely the universal effective closed projection relative to $A$ on even slopes. For **odd** positive slopes use the chain code of [§4 of the cubic note](Lifts.md) with the starting integer equal to the slope. Choose the prime labels of that construction from the odd primes. Test parity only at a finite completed integer row. Require unused rows in each component to have fixed values and use separate tags as there. The auxiliary component covering every real slope is excluded by the little-oh condition. In every component the bit coordinates are forced by permission, hence contribute no additional free choices to the fibers.

These are closed restrictions of exactly the type in the decay construction. In particular there is just one long-time data map $L_\infty$ chosen before $A$. Formula (5) of that note applies. Its $L^2$ norm on a vector is a fixed positive multiple of the parameter norm. It is band limited and hence uniformly smooth on the unit ball.

## 2. The short-time data

Take the rational signed incidences $a_{ij}$ of field $i$ at row $j$ in the full system, and put $Q_j(x)=\sum_i a_{ij}x_i^2$. Each row is finite. In [the trace construction, §§4–6](Trace.md) at the endpoint $B^1_{2,\infty}$, repeat each equation infinitely often, with a fixed positive multiplier for each row small enough for the uniform endpoint bound. Use the localized data $L_0$ before adding the optional isometric or closed-image corrections. The resulting field is compactly supported, smooth off zero, horizontal and has rotation character $-1$ for the rotation through $\pi/3$, just like $L_\infty$.

The plateau formula (8) of that proof shows more than the zero test. The two readings for $x,y$ have difference tending to zero exactly when $Q_j(x)=Q_j(y)$ for every $j$. A discrepant row recurs with its own fixed nonvanishing multiplier on arbitrarily long intervals of logarithmic time. The cosine there attains both extrema. In particular this is exactly the equivalence relation on finite sets of the canonization proof.

Use the combined map

$$
L=L_\infty+L_0 .
$$

Choose both small and take $\|L_0\|_{\ell^2\to L^2}$ less than half the lower bound for $L_\infty$. This gives the desired closed linear embedding. The trace estimates apply to the sum, since both parts are small in $H^{9/10}$. Near zero the change of the quadratic observation due to $L_\infty$ tends to zero. Indeed its heat field is uniformly bounded, the other is $O(t^{-3/10})$ in uniform norm and the derivative kernel has $L^1$ cost $C(t-s)^{-1/2}$. Thus (1) and the exact finite-name conclusions survive. This argument also proves the canonization theorem separately with compactly supported fields alone, by using the closed-image correction of the trace construction.

## 3. Why the long-time answer survives

We give the estimates because a short-time perturbation could otherwise create an erroneous low-frequency signal. Write $H_t=e^{t\Delta}$ and use the bilinear mild operator $\mathcal B$ of [the quadratic construction, §2](../OneCubicAndOneSensor/Sensor.md). The compact part has mean zero, by the stream-function cutoff or by solenoidality and integrability. Its first absolute moment is uniformly bounded by fixed support and its $L^2$ norm. Consequently for $t\ge1$ its free $L^2$ and uniform norms are $O(t^{-5/4})$ and $O(t^{-2})$.

For the summed solution write $v=H_tLx$, $w=\mathcal B(v,v)$ and $z=\mathcal B(v,w)+\mathcal B(w,v)$. On $0<t\le1$ the solution and $v$ have bounded $L^2$ norms and uniform norms $O(t^{-3/10})$, with small constants, by [the short-time estimates](Trace.md). The terms $w,z$ have bounded $L^2$ norms there as well, by placing one factor in $L^2$ and the other in uniform norm and using the integrable heat derivative kernel. For $w$ its uniform bound is $O(t^{-1/10})$ by the same time integral.

For $t\ge1$ use the long-time norms $X_i$ of [§2 of the quadratic construction](../OneCubicAndOneSensor/Sensor.md), restricted to that range. All bilinear integrals with input time below one cost $O(t^{-5/4})$ in $L^2$ and $O(t^{-2})$ in uniform norm for $t\ge2$ by the two $L^2$ bounds. On $1\le t\le2$ split at input time $1/2$ and use the bounded positive-time norms on the second part. Hence the usual small fixed point in late $X_1$ applies, with the already known early integral as a small source. The free term lies in $X_1$ by the radial bound on $L_\infty$ and the moment estimates on $L_0$. The fixed point agrees with the regular solution by uniqueness.

The same short-interval bounds apply to the differences used in the successive substitutions. Thus $u-v\in X_2$, $u-v-w\in X_3$ at late times and $u-v-w-z=O(t^{-2})$ in uniform norm, by (4)–(5) of the quadratic construction. Rotation kills the vertical part of $z$ at the origin and horizontality kills that of $v$. Finally the change in $w$ from adding $L_0$ is $O(t^{-2})$. On the first half of the integral use the integrable product of free $L^2$ norms, since $5/4+3/20>1$. On the second half the free uniform bounds give $O(t^{1/2-2-9/10})$. The same estimates apply when both factors are from $L_0$.

The normalized late-time reading therefore changes by $O(t^{-1/2})$, which preserves both decay tests and their solution sets. This proves the simultaneous result. The combined fields retain the closed linear parametrization and smallness. Exact orthogonality and equality of radial spectra are assertions for the separate band-limited construction.
