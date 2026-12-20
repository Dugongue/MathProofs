# Decision problems on a bounded three-body orbit

Research draft. Informal proofs for review. The constants and finite tables below are existential. No numerical initial condition or formal verification is claimed.

[Doron-Arad and Mossel](https://arxiv.org/abs/2612.22767) obtain PSPACE hardness with varying rational data and a growing multiplicative gap. We study their fixed-data question in a different regime. We allow polynomial-time computable reals and use a constant gap. We also study infinite sequences of observations and [quantified Manin systems](Games.md).

## Theorem 1. A fixed clock and a return clock

There are fixed positive rational numbers $a<b$ and a bounded, uniformly collision-free spatial Sitnikov solution with polynomial-time computable initial state for which the distance $D$ from the axial body to a primary, sampled at ticks $j=0,1,\ldots$, always lies below $a$ or above $b$. Write 1 for the upper case.

* With two equal primaries and a massless particle, the ticks are equally spaced. The time unit can make tick $j$ occur at integer time $Lj$ for a fixed positive integer $L$.
* With three fixed positive rational masses, the ticks are every $L$th radial minimum of the primary separation, plus a fixed delay. Tick spacings are bounded above and bounded away from zero. This is an event clock.

In **each** model a single such solution simultaneously has the following properties.

1. Predicting the bit at a binary tick is EXP-complete under polynomial many-one reductions.
2. Given a residue and a power-of-two stride, existence of a 1 on the resulting forward arithmetic progression is $\Sigma^0_1$-complete. Infinitely many ones is $\Pi^0_2$-complete and eventual constancy at 1 is $\Sigma^0_2$-complete.
3. For a given finite binary word $w$, consider the infinite future bit strings in the shift omega limit that start with $w$. Uncountability of this compact set is lightface $\Sigma^1_1$-complete.

Completeness in 2 and 3 uses computable many-one reductions. All observations have the same fixed margin. A fixed multiplicative accuracy $\rho>1$ with $\rho^2<b/a$ suffices. The theorem leaves rational initial states, the growing gap and a uniform physical clock for positive masses open.

## From flight times to a compact hyperbolic set

Normalize total primary mass and relative semimajor axis to 1 and take $G=1$. Write $r$ for primary separation, $P=2\pi$, and choose a sufficiently small positive rational eccentricity. The axial separation from the primary midpoint satisfies
$$
z''=-z((r/2)^2+z^2)^{-3/2},\qquad D^2=(r/2)^2+z^2.
$$
Use the classical Sitnikov coding theorem as stated by [Vasiliev and Pavlov, Theorem 1](https://arxiv.org/pdf/1709.03939#page=7). For large fixed $m$, every two-sided sequence in $\{m,m+5\}$ occurs as successive zero-gap labels. We only use that a gap labelled $s$ lies in $[(s-1)P,(s+1)P]$.

In phase modulo $P$, height and velocity, take the closure of the union of all these trajectories. It is compact. Indeed acceleration is bounded by a constant $A$, and on each gap of length at most $B=(m+6)P$ Rolle's theorem bounds speed by $AB$ and height by $AB^2$. Crossing speeds are bounded away from zero. Otherwise continuous dependence uniformly over starting phase gives an entire gap with $|z|\le1$. The coefficient in $z''+qz=0$ is then at least $2^{-3/2}$, so Sturm comparison bounds the gap by $\pi 2^{3/4}$, impossible. Thus limits still have transversal zeros in both directions with the same gap restrictions, by taking convergent subsequences of crossing times and using uniqueness at a double zero.

The zero section, with both velocity signs, has a continuous first return and continuous roof. Its return factors onto the full two-shift by the separated gap intervals. This gives positive flow entropy. In detail, lift the Bernoulli probability through the compact surjection (lift finite atomic approximations and take a weak limit), then average its iterates to obtain an invariant lift. Entropy is at least $\log 2$. Abramov's suspension formula divides by the finite mean gap. The same flow is a constant-roof suspension over the pericentre phase section, hence the period map there has positive entropy on the compact slice.

Localize the time-periodic Hamiltonian $v^2/2-1/D$ by a smooth spatial cutoff equal to 1 on a neighborhood of the compact trajectories and supported inside a large disk on a torus. Take an ergodic positive-entropy measure on the slice by the variational principle and ergodic decomposition. It is hyperbolic by Ruelle's inequality for the map and inverse in dimension two. [Katok approximation in Avila, Crovisier and Wilkinson, Theorem 3.3](https://www.math.uchicago.edu/~wilkinso/papers/acw2-14Sept2017.pdf#page=9) gives a positive-entropy horseshoe arbitrarily close to its support. Choose it close enough that every intermediate flight for one period stays in the unchanged region, by compactness and continuous dependence. On a horseshoe the dynamics has a finite type symbolic presentation by a conjugacy (use a clopen Markov partition on the zero-dimensional basic set). Two distinct equal-length loops at one vertex give a full two-shift for an iterate by free concatenation. Denote the resulting conjugacy by $h$.

Two points of this set can be chosen unequal even up to simultaneous negation of height and speed. Their distances differ at some rational delay $\tau\in(0,P)$, since identical squared heights throughout an interval imply equal or opposite solutions by uniqueness on a nonzero subinterval. Continuity gives two disjoint central cylinders of the same odd length with strictly separated distances at that delay. Concatenate their words with the first center at coordinate zero. For a new fixed iterate $F$ of the period map we now have a hyperbolic full shift whose current bit is distinguished by distance after delay $\tau$. Start the physical observation at the delayed phase. Kepler scaling of lengths by $P^{-2/3}$ and times by $P^{-1}$ makes the period 1. Choose rational thresholds strictly inside the resulting gap.

## Continuation to positive mass

Here retain the original units. Put mass $\mu$ on the axis, let $R$ be the vector between equal primaries, and let $z$ measure the third body's signed displacement from their midpoint along the perpendicular. Symmetry preserves this configuration. Subtraction of Newton's equations gives
$$
R''=-R/r^3-\mu R/D^3,\qquad z''=-(1+\mu)z/D^3,\qquad r=|R|.
$$
Fix relative angular momentum $\ell=\sqrt{1-e^2}$, where $e$ is the eccentricity above. After removing translation and rotation the conserved energy is
$$
E=(r'^2+\ell^2/r^2)/8-1/(4r)+\mu z'^2/(2(1+\mu))-\mu/D.
$$
Indeed the reduced masses are $1/4$ and $\mu/(1+\mu)$. Fix $E=-1/8$. At $\mu=0$, $r'=0$, $r=1-e$, the derivative in $r$ is $(r-\ell^2)/(4r^3)\ne0$. Thus near the compact section the same energy and $r'=0$ determine the pericentre radius analytically in $(z,z',\mu)$. Radial acceleration there is strictly positive. The next minimum map in these coordinates is an analytic perturbation of the period map. Uniformly on a compact neighborhood of the finitely many intermediate sections, the two simple turning points per cycle persist and no others arise, since radial speed is bounded away from zero off their neighborhoods.

Hyperbolic continuation for the selected iterate therefore preserves the conjugate full shift for all sufficiently small fixed rational $\mu>0$. Compactness preserves the delayed distance gap, clearance and bounded return times, with thresholds readjusted. Lift by taking initial angle zero, angular speed $\ell/r^2$, and center of mass and its velocity zero. The rotation angle subsequently has no effect on distance. This proves the claimed clock description. All state comparisons below for this model are in the reduced section.

## Polynomial-time access to the initial state

Here is the computational step. For either map $F$, let $H$ be the final conjugacy. A real vector is polynomial-time computable if a dyadic approximation within $2^{-n}$ costs polynomial time in $n$. We prove that $H(s)$ has this property whenever bit $s_i$ costs polynomial time in $1+|i|$ (index magnitude).

On a fixed compact neighborhood, $F$ is polynomial-time evaluable to precision $2^{-n}$. For clarity, one can adjoin inverse distances $u=1/|X|$ using $u'=-u^3 X\cdot X'$ to make the flight equations polynomial. The section initialization uses a simple algebraic root on a fixed isolating interval. On the bounded flight tubes a fixed complex polydisk enlargement has bounded polynomial field and derivative. Picard iteration on a sufficiently short fixed complex time disk therefore gives a uniform analytic bound. On half the disk Taylor truncation at degree $O(n)$ suffices by Cauchy's estimate. For rational starting approximations the coefficients through degree $k$ are obtained by polynomial convolutions and division by the next index. Their bit sizes are polynomial. Indeed for degree $d$ and common input and coefficient denominator $Q$, denominators divide $k!Q^{1+dk}$ by induction using the multinomial coefficients, and the analytic bound controls numerators. Round between a constant number of substeps with constant guard bits by bounded derivatives. At turning events use bisection in fixed transverse brackets, accepting a small residual when sign is unresolved since the derivative is bounded away from zero. This costs polynomial time as well. Fixed delays and Kepler scaling preserve the bound.

Agreement on $[-m,m]$ gives distance at most $C\theta^m$ for constants $C$ and $0<\theta<1$. Indeed uniform continuity makes the corresponding orbit segments uniformly close after discarding a fixed number of symbols at either end. The local product point formed from the unstable plaque of one and stable plaque of the other stays in the local charts by equivariance of the bracket for close pairs. Contract from the left endpoint on the stable plaque and from the right endpoint on the unstable plaque to the middle. Thus periodizing this window with $m=O(n+1)$ costs at most $2^{-n-2}$ in the central point.

For the true periodic orbit $x_j$ of that word use cyclic indices and the block sup norm. Set $R_j(y)=y_{j+1}-F(y_j)$. The inverse of $DR(x)$ has norm bounded by a constant $K$ independent of period. To solve $u_{j+1}=DF(x_j)u_j+f_j$, split each forcing at site $j+1$ into stable and unstable parts. Sum past stable contributions transported forward and subtract future unstable contributions transported backward. Both series converge geometrically with uniform projection bounds. Their sum is periodic by uniqueness of the bounded solution, since a nonzero homogeneous component grows in one direction.

Choose a small fixed $\epsilon>0$. By uniform continuity, a finite rational table on fixed-length cylinders approximates every $x_j$ within $\epsilon$ and every derivative block within $\epsilon$. Use the periodic extension to read the table. The resulting rational cyclic matrix $A$ approximates $DR(x)$ within $\epsilon$ in operator norm. For small enough $\epsilon$, $\|A^{-1}\|\le 2K$ by the Neumann series and
$$
\|I-A^{-1}DR(y)\|\le 1/2\quad\text{if }\|y-x\|\le 2\epsilon.
$$
Thus $y\mapsto y-A^{-1}R(y)$ contracts toward $x$ there. Start with the table and incur at most $\min(\epsilon/4,2^{-n-5})$ error per iteration, including rounding. The iterates stay in the ball and $O(n+1)$ iterations suffice. Rational inversion costs polynomial time by the determinant bit bounds on a matrix of order $O(n+1)$ with fixed-size entries. Bounded inverse norm controls errors in the residual. This proves the assertion without any algorithm for finding the horseshoe. Only a single finite table and fixed constants are hardwired for the entire shift.

## One itinerary for all three assertions

Set negative symbols to zero. At each nonnegative block index $i$ produce two data bits and one symbol over a fixed finite alphabet. Encode these fields in binary blocks of fixed power-of-two length $B_0$. Use a leading 1110, encode each payload bit as 00 or 10 and pad by zeros. Thus 111 occurs exactly at block starts. Each data bit is read at a fixed offset. All fields will cost polynomial time in $1+i$, giving a polynomial-time initial state by the preceding argument and an EXP upper bound on all binary ticks.

**First field.** If the ordinary binary expansion of $i$ is $110x$, use membership of $x$ in bounded universal acceptance on inputs $(M,y,1^t)$ within $2^t$ steps. Otherwise use zero. This costs polynomial time in $1+i$ and gives EXP hardness by polynomial padding and the fixed offset.

**Second field.** Parse a self-delimiting program tag from low bits of $i+1$, beginning with $0^d1$ and then $d$ bits of description read least significant first. Write $k$ for the remaining high part. Each fixed tag specifies a residue class of $i$ modulo $2^{2d+1}$, hence also an arithmetic progression of physical tick indices with power-of-two stride after block encoding. Use three types of tags for an enumeration $W_e$. At $k=3\cdot 2^t$ for $t\ge0$, test respectively

* whether some element has appeared through stage $t$,
* whether a new distinct element appears at stage $t$,
* whether no new distinct element appears at stage $t$.

At all other $k$ set the field to 0, 0, 1 respectively. Invalid tags always give zero. Use ordinary machine-step stages. These tests yield nonemptiness, infinitude and finiteness under the three respective progression queries, using the standard complete index sets. The matching upper bounds follow directly by quantifying over a computable sequence. The tag encoding has length linear in the description, and tick spacing in the **index** is exact even for the return clock.

**Third field.** Use a uniformly primitive recursive family of trees $T_e$ on natural numbers for which existence of a branch is $\Sigma^1_1$-complete (the recursive tree normal form with computation histories included in nodes). For every finite node $(n_0,\ldots,n_{q-1})\in T_e$ and every binary coloring $c$ of its entries, emit a record
$$
\#\, u^e\, :\, u^{n_0}c_0\cdots u^{n_{q-1}}c_{q-1}.
$$
The alphabet consists of header, separator, unary, two color and blank symbols. Dovetail so each record occurs infinitely often. Prepare a complete record before emitting it, wait for a fresh block index $2^s$ larger than twice its length, then copy it contiguously and leave blanks until the next record. During preparation emit blanks as well. A tape simulation with a binary clock generates the first $i+1$ symbols in polynomial time in $1+i$, even if testing an individual node takes arbitrarily long. The gaps after records tend to infinity.

For each fixed $l\ge0$, at block $2^s+l$ the first bit eventually vanishes and the second becomes its computable default for the tag of $l+1$. Indeed the low tag stabilizes because $l+1>0$, and the remaining quotient becomes a power of two plus a fixed constant, eventually never three times a power of two. This explains the sparse schedule. Consequently there is a computable binary prefix for the header of $e$, formed from the full blocks for $\#u^e:$ with those limiting data bits.

The shift omega limit consists of limits of tails starting arbitrarily late. A limit with this prefix must come from aligned starts of records for $e$, by the marker. All later data bits are fixed in the limit. In the third field, limits with infinitely many completed entries give branches by prefix closure. Otherwise the limit ends in infinite blanks or an infinite unary run after finitely many completed entries, giving just countably many exceptions. Conversely every coloring of every infinite branch occurs by taking longer prefixes. Thus this cylinder is uncountable exactly for ill-founded $T_e$. For the upper bound the tree of possible prefixes is arithmetical, since each must occur arbitrarily late. A closed subset of Cantor space is uncountable exactly when its tree admits a binary system of nested, pairwise splitting extensions, an existential real witness with arithmetical tests. This proves item 3.

**Section-state version.** The uncountability conclusion also holds for the actual omega limit in the reduced section, intersected with the set defined by the finite sequence of distance tests $w$. Indeed $H$ identifies this limit with the two-sided shift omega limit. Projection to forward strings maps onto the forward limit by compactness. In the header cylinders used above, every forward string has only finitely many possible pasts. At block $2^s+l$ for fixed negative $l$ the previous record is eventually absent, since the preceding start is at most $2^{s-1}$ and its length less than half its start. The first field vanishes eventually since a number just below a power of two starts with 111. If $l\ne-1$, the low tag again stabilizes by the finite power of two dividing $l+1$, and the high quotient is a power of two plus a fixed integer. Only the single second-field bit at $l=-1$ can be ambiguous. Hence the reduction also works for section states. The upper bound uses the same splitting test on centered windows. The observation regions here are open relative to the invariant set, with separated tests.

## Equivalence relations as asymptotic dynamics

The same compact invariant set realizes **every computably enumerable equivalence relation** $E$ on natural numbers by a family of polynomial-time computable section points $x_i$. More precisely,
$$
i\,E\,j\quad\Longleftrightarrow\quad
\|F^n x_i-F^n x_j\|\longrightarrow0.
$$
Even equality of the sets of accumulation points of the forward iterates is equivalent to $i\,E\,j$.

At stage $s$ take the least representative connected to $i$ in the finite undirected graph of pairs enumerated in the first $s$ steps, including $i$ as a vertex. This number stabilizes at the least member of its class, since the pair with that member eventually appears. For a representative $r$ use the periodic word repeating $10^r$. Define symbol $s$ by position $s$ in the stage-$s$ periodic word, and use zeros in the past. Graph search and modular arithmetic cost polynomial time in $s+1$ and the binary length of $i$. Apply $H$. Equal final representatives give identical tails and convergence by uniform continuity. Different ones give disjoint finite periodic omega limits distinguished by the frequency of ones. The synchronized distance bits then disagree infinitely often as well.

This includes isomorphism of effectively presented projective varieties over a fixed computable algebraically closed field with effective polynomial ideal operations. Enumerate finite polynomial descriptions of graphs or pairs of inverse maps on finite affine covers. More explicitly, refine source affine charts by finitely many principal opens mapping into target charts, describe target coordinates by fractions with powers of the defining element as denominators, and do the same in reverse. Coverage, equations, overlap agreement and the two inverse identities are decidable by localization and ideal membership for reduced varieties (equivalently by algebraically closed field elimination on points). Such finite refinements exist by quasi-compactness. Hence isomorphism is enumerable on a computable list of valid inputs. No undecidability assumption about that list is needed.

For the stronger universal example take indices of machines enumerating pairs, close each enumeration reflexively, symmetrically and transitively by finite paths, and keep different indices disjoint. The resulting single enumerable equivalence contains every enumerable equivalence via a fixed-index embedding. Thus the section construction realizes a universal relation even on eventually periodic **future codes**. Individual initial states have efficient approximations while their eventual periods need not be computable uniformly.
