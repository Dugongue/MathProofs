# One time, every order

Measure just the mean vertical velocity at the origin in an unforced three-dimensional Navier–Stokes flow. The initial state is a random horizontal field. Its radial energy spectrum is the same in every trial. The linear heat response is identically zero.

**Theorem.** Fix any countable set of positive times, for example all positive rational times. There is one arbitrarily small linear family in $H^{1/2}$ for which the following hold.

1. At **each** specified time, a single exact real number distinguishes all finite mixtures of finitely supported algebraic unit inputs with real algebraic weights. It also determines any finite signed combination of this kind. At every other positive time except possibly a countable set, the same holds. An arbitrary Borel probability law on the full parameter ball is determined by its mean record on any positive time window of nonzero length. For arbitrary real probabilities on at most $s$ inputs from a countably infinite alphabet, the sharp sample count is $2s-1$ at suitably chosen times.
2. Fix any $m\ge2$. Two ensembles can agree on **all moments below order $m$**, yet equality of their one-time readings is $\mathsf C_{=}\mathsf P$-complete for fair-bit descriptions, even with just $2m$ available fields and exactly $m$ equal positive excitations per trial. For the hard instances, either the two laws coincide or the first discrepancy occurs at exactly $m$. The same dichotomy holds for any polynomially bounded, polynomial-time specified order.
3. In the paired reporting models of [Contrast](Contrast.md), one can put the full answer in the first possibly nonzero moment, at any chosen order $m$. The sharp thresholds, including all the perfect-score cases, persist. The signal needed for a signed answer is a single difference of two means in the hard region. In particular for path components and $0<f,g<1$ with $f+g>1$, the signed criterion is $\mathsf{PP}=\mathsf{PSPACE}$, whereas the positive criterion is $\mathsf{PostBPP}=\mathsf{PSPACE}$.
4. The same family at the same order also realizes the distance problem in [Distances](Distances.md). Its algebraically independent optimal values, nonattainment, entropy divergence and fixed rational equality theorem persist even if only finite algebraic preparations are permitted. For each vertex record one uses just a difference of two means at the specified time. The error allowance in the distance theorem applies only to the metric tests.

The complexity statements hold relative to each decision oracle, using the same family. The input to a procedure is a finite name or a description of an experiment. No procedure has access to a real-number oracle. In particular the one-time statement is about what an exact reading determines. It supplies neither an effective choice of initial fields nor a stable decoder of the real number.

## 1. A common time for every algebraic experiment

Start with the point-sensor family $L$ of [Law, §§1–8 and 10](Law.md) on a countably infinite real Hilbert space. Write $v_x(t)$ for its vertical reading. For every nonzero finitely supported signed measure $\nu$ on algebraic unit inputs with algebraic masses, the function

$$
V_\nu(t)=\int v_x(t)\,d\nu(x)
$$

is real analytic for $t>0$ and is not identically zero. Here an algebraic input has finite support in the designated basis with real algebraic coefficients. Indeed the only invisible signed measures are multiples of the atom at zero. Thus the zeros of each such function form a countable set. There are only countably many measures under consideration, including all differences. Outside the countable union $Z$ of these zero sets, the values on the algebraic unit inputs are linearly independent over the real algebraic numbers.

Choose $1/2<\lambda<1$ avoiding $\lambda^2 t\in Z$ at every specified time $t$. Replace $Lx$ by $\lambda(Lx)(\lambda\,\cdot)$. The new reading is $\lambda v_x(\lambda^2 t)$ by scaling at viscosity one. The homogeneous norm is preserved and the kinetic norm increases by at most $\sqrt2$. Thus we retain arbitrary smallness, a common radial spectrum and a scaled isometry in kinetic norm. The positive-window conclusion for all laws follows from §10 of Law by the same time change.

We can use the original dyadic averages of Law throughout by reading on the rescaled intervals $[2^{-j}/\lambda^2,2^{1-j}/\lambda^2]$ with the inverse square root of the left endpoint as prefactor. All normalized readings are then identical to those before scaling. In particular a first discrepancy at order $m\ge2$ gives summability exactly from exponent $2/m$ upwards. On a window the moments are determined by the record. At one specified time they are determined for the algebraic experiments by the injectivity just proved.

The restriction on weights at one instant matters. Given three distinct unit states, among their three scalar values either two coincide or the middle one is a convex combination of the extremes. Allowing arbitrary real probabilities therefore defeats one-time identification even on three states.

### The sharp sample count for arbitrary real probabilities

Let $\mathcal X$ be any countably infinite set of distinct unit inputs, for example all the algebraic unit inputs. Allow unknown supports in $\mathcal X$ and arbitrary real probabilities. For laws on at most $s$ atoms the sharp number of fixed scalar observations is

$$
2s-1 .
$$

Almost every tuple of this many times in any open positive window works simultaneously for **all** such laws. In fact there is a Cantor set inside the window such that **every** $2s-1$ distinct times from that set work, simultaneously for all $s\ge1$. No choice of fewer times suffices, even if the scalar tests are replaced by arbitrary real functions of the input whose expectations are observed. This sampling assertion has its own choice of times, distinct from the prescription for algebraic probabilities above.

For the upper bound take $r\ge2$ distinct inputs $x_1,\ldots,x_r$. The $r-1$ analytic functions $v_{x_i}-v_{x_r}$ for $i<r$, now using the scaled family, are linearly independent over the reals on the window. A dependence gives an invisible signed measure of total mass zero and hence zero by Law. Their evaluation vectors therefore span $\mathbb R^{r-1}$ as time varies. The determinant at $r-1$ variable times is a nonzero real analytic function. Its zero set is closed relative to the window product, nowhere dense and null. The last assertion follows by induction and Fubini, fixing one coordinate at a value for which the remaining function is nonzero, then using isolated zeros in the one-variable slices outside the exceptional null set.

There are only countably many such determinants. With $2s-1$ observations require the first $r-1$ rows to work for every $2\le r\le2s$. The exceptional set is null. Two laws together have at most $2s$ distinct atoms. Subtract their weights and eliminate the last weight using total mass zero. The invertible evaluation matrix forces all remaining differences to vanish.

For the Cantor set enumerate the determinant conditions. Starting with one closed interval inside the window, at each stage put two disjoint closed subintervals of positive length in the interior of every preceding interval, with lengths tending uniformly to zero. Choose them so that the first finitely many conditions, increasing by one at each stage, hold on every ordered product of distinct new intervals of the required arity. Indeed choose the centers first. Each forbidden determinant condition on distinct centers has nowhere dense zero set in the product of the open ranges for all centers, since projection onto distinct slots is open. Avoid also coincidences, then shrink around the chosen centers by continuity. Any finite list of distinct points in the resulting Cantor set eventually lies in distinct intervals. This proves the simultaneous assertion.

For sharpness, suppose $k\le2s-2$ real tests are given. Put the constant one above their values to form a column of length $k+1$ at each input, and enumerate the alphabet. Pass to an infinite subsequence on which for each size $1\le j\le k+1$ and each choice of $j$ rows the sign, including zero, of the minor on any increasing $j$ columns is fixed. This is the infinite Ramsey theorem applied finitely many times to the finite lists of signs. To recall the argument for one coloring, the singleton case is pigeonhole. For larger subsets choose a first point, make the remaining tail homogeneous for subsets one smaller with that point prefixed by induction, and repeat inside the tail. Retain infinitely many chosen points with the same resulting color.

Let $r$ be the column rank on this subsequence. Some $r$ rows have a nonzero minor, hence all their increasing maximal minors have the same nonzero sign. On any $r+1$ columns the alternating signed minors give a kernel vector for these rows and thus for all rows since they span the row space. Its signs alternate, and by the constant row its entries sum to zero. Normalizing the two parts gives distinct probability laws with identical observations, each on at most $\lceil(r+1)/2\rceil\le s$ atoms. This proves the lower bound.

## 2. A product formula

Use mutually orthogonal coordinate spaces $H_1,\ldots,H_m$, with two disjoint isometric coordinate copies of each in the parameter space. For unit vectors $x_j\in H_j$ denote these copies by $x_j^0,x_j^1$ and put $D_j x_j=x_j^0-x_j^1$. For $b\in\{0,1\}^m$ use the unit input

$$
X_b=m^{-1/2}\sum_{j=1}^m x_j^{b_j}.
$$

Let $\Delta(x_1,\ldots,x_m)$ be the uniform law on even choices minus the uniform law on odd choices. Each law requires only $m-1$ fair bits. Every product of fewer than $m$ linear functionals has the same expectation in the two laws, since in each expanded term at least one bit is unused. At order $m$ precisely the terms using each slot once remain. Thus

$$
M_m^\Delta(u)=K_m\prod_{j=1}^m\langle D_jx_j,u\rangle,\qquad
K_m=2^{1-m}m!\,m^{-m/2}.
\tag{1}
$$

This identity holds before averaging over any joint distribution of the $x_j$. The same cancellations hold for moments of the actual initial fields since the map to fields is linear.

Take each $x_j$ to be a basis vector. For a fair-bit test with acceptance probability $p$, choose the even law on acceptance and the odd law otherwise. Compare with an unconditional uniform bit string. The law difference is $(p-1/2)\Delta$. Vanishing of this factor is a complete exact-counting problem. Indeed write an integer gap as a sum of $-1,0,1$ over fixed-length strings, choose a uniform string, accept on $1$, reject on $-1$ and toss one fair coin on zero. Conversely the difference of accepting and rejecting counts vanishes exactly at a tie. By (1) any nonzero difference is first seen at order $m$, and by §1 it changes the scalar reading.

For membership allow any two polynomial-clock fair-bit samplers on the indicated alphabet, with their clocks given in unary if part of the instance. Pad tapes to equal length. For each possible output string take the difference of its two counts. The sum of squares of these differences is a gap by guessing a string and two tapes and multiplying signs. It vanishes precisely at equality of the distributions, hence precisely at equality of the readings. This argument is uniform for the varying orders in the theorem and relativizes. It proves completeness under polynomial-time many-one reductions.

On the hard family even the question whether the normalized difference sequence belongs to $\ell^q$ for any fixed $0<q<2/m$ is the very same tie test. This last statement uses the short-time sequence, with fixed $m$.

**Sharp sampling after cancellation.** Even the $2s-1$ sample theorem of §1 holds at each order $m$. Fix the first $m-1$ slots and let the last be one of countably many basis vectors. Draw this index from an unknown law on at most $s$ indices and observe the difference of the two parity means at each time. Every such contrast annihilates the lower moments. For any nonzero finite real linear combination of these contrasts, (1) has a nonzero last linear factor, since the corresponding differences of basis vectors are orthogonal. Thus the contrast functions of time are linearly independent by Law and analyticity. The evaluation determinant and Ramsey proofs of §1 apply verbatim to the index law, counting one scalar difference as one observation. The same Cantor set can serve all orders by including their countably many determinants. Here $s$ counts possible values in the last slot, before drawing the parity bits.

## 3. Scores of a difference

Keep $m-1$ unit basis vectors fixed and use the final slot for a reported coordinate. In a positive report take the indicated order of the two laws. In a negative report reverse it. On erasure use identical preparations. Permit exactly the reporting weights of [Contrast, §1](Contrast.md), applied to the resulting difference. Thus each report is specified before drawing the parity bits. The permitted choices in the positive model exclude reversal. Allowing arbitrary changes to either ensemble would be a different model.

For mean report vector $w$ and resulting signed measure $\nu_w$, (1) becomes

$$
M_m^{\nu_w}(u)=
K_m\left(\prod_{j<m}\langle D_jx_j,u\rangle\right)\langle D_mw,u\rangle .
$$

The supremum of its absolute value on the unit sphere is exactly

$$
2^{1-m/2}m!\,m^{-m}\|w\| .
\tag{2}
$$

Indeed the factors come from orthogonal vectors of lengths $\sqrt 2$ in the first slots and $\sqrt2\|w\|$ in the last. The product of the absolute projections onto their unit directions is maximized when all have size $1/\sqrt m$. If $w=0$ the entire signed measure vanishes by linearity in the report frequencies, since opposite reports interchange the same two laws. Thus (2) gives both nonvanishing and the norm. Applying it to sums and differences gives all inner products by polarization. Equivalently the polynomial itself recovers $w$ by testing the last slot. No higher moments are needed for scoring.

Here are the precise input fibers on this new family. Include the coordinate blocks and oracle permissions of [Contrast, §3](Contrast.md), separately from the reporting copies, which are always available as measuring fields. A reported index must still be permitted and written in full. Give the auxiliary copies their own square-zero equations on admissible inputs. In the low-frequency part of Law prescribe the admissibility quadratics of those blocks at the even harmonics and the block masses at the odd harmonics. Pad with zero polynomials if necessary. This is possible by the [periodic realization theorem](../OneCubicAndOneSensor/Sensor.md) and Law, §8. The added high shells change the velocity by $O(t^{-2})$ at infinity.

More explicitly undo the known scaling, then take the limiting periodic profile of $t^{13/10}v_x(t)$ along $\log t=s+kT$ for the stated period $T$ and $k\to\infty$. Admissibility means that its even harmonics vanish. Equality of observations on admissible inputs means equality of its odd harmonics. These two tests replace the two asymptotic tests of Contrast. The nonzero Fourier multipliers give precisely the original equations and equality of block masses. This recovers exactly the same real subsets and norm paths. A window determines these tests for every real unit input, and one specified instant suffices for the finite input names. Path membership still refers to the full real subsets.

The identity on names now preserves every score and every allowed report. Generating the extra bits takes linear time in $m$ and can be done after any report. Conversely the index and orientation chosen by the prescribed reporting rule are already a report in Contrast. Consequently both tables hold unchanged, including the unconditional boundary where the optional calibration weight is used. In the hard region the upper bounds need no calibration. All integer orders use countably many disjoint copies in one family. Neither the oracle nor the order requires changing the observation time.

## 4. A trace metric in the first surviving moment

Now leave the last **two** slots free. Identify their source spaces with copies of the same infinite-dimensional real Hilbert space $H$. Use the same random unit vector $x$ in both, drawing it once from a probability law $\mu$. Denote the average of the resulting even-minus-odd measures by $\nu_\mu$. Write $\rho_\mu=\int x\otimes x\,d\mu(x)$. For a test vector $u$ with components $u_j$ in the pairs of copies, (1) gives

$$
M_m^{\nu_\mu}(u)
=K_m\left(\prod_{j\le m-2}\langle D_jx_j,u_j\rangle\right)
\langle D_{m-1}^*u_{m-1},\rho_\mu D_m^*u_m\rangle .
\tag{3}
$$

For $m=2$ the product is one. In each fixed slot take $u_j=D_jx_j/2$. In the last two slots take $D_{m-1}a/2$ and $D_m b/2$. Since $D_j^*D_j=2I$, division by $K_m$ recovers $\langle a,\rho_\mu b\rangle$. Denote this evaluation on a difference of records by $B(a,b)$. Use the distance

$$
d=\frac12\sup_{(a_i)}\sum_i |B(a_i,a_i)| ,
\tag{4}
$$

over finite orthonormal systems in $H$. For the self-adjoint trace-class difference $C=\rho_\mu-\rho_{\mu'}$, each summand is at most $\langle a_i,|C|a_i\rangle$. Finite parts of an eigenbasis approach the trace norm, giving $d=\|C\|_1/2$. Thus after identifying records at zero distance we obtain exactly the metric in Distances. A pair at positive distance has first discrepancy in its signed records at order $m$. Records at zero distance may differ at higher orders.

With unrestricted laws and a window this gives all positive trace-class operators of trace one by spectral decomposition. To use only a single specified time restrict to algebraic finite mixtures on finitely supported algebraic unit inputs. The signed scalar reading determines (3) by §1. The metric no longer contains every trace-class state, but all the upper bounds and all conclusions about near optimizers still apply by inclusion.

For the opposite bounds, take any finite real projection representation of the graph with prescribed ranks. The matrix equations for symmetry, idempotence, edge products and traces are polynomial over the rationals. By the real closed field transfer principle they have a solution over the real algebraic numbers. The construction of [Distances, §2](Distances.md) with normalized identity as center and fresh coordinate vectors for the endpoints gives algebraic matrices. Their spectral decompositions use real algebraic eigenvalues and orthonormal eigenvectors by solving the characteristic equations and applying Gram–Schmidt. Thus the finite equal-rank approximations in Theorems 2 and 3 there are all available with the same scores. They already give the sharp lower bounds on the algebraically independent family and on the equality side of the decision problem. This proves part 4, including for vanishing test errors. There is no assertion here that every limiting tracial representation of an arbitrary graph is approximable by matrices.

In particular the same one-dimensional observation, the same fixed time and even the same order of first discrepancy support both the counting classification and the graph optima. Formula (2) uses one variable slot. Formula (3) uses two dependent slots. The change from a vector norm to a trace metric comes from that dependence.
