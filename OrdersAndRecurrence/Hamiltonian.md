# The entire projective hierarchy in a single smooth Hamiltonian

A launch game has a finite alternating prefix of quantifiers over the whole real interval $`[0,1]`$. After the choices the initial point is fixed. The only observation is whether the orbit at integer times visits one fixed open set infinitely often, or its complementary test of finitely many visits.

**Theorem.** There is a fixed finite-dimensional compact symplectic torus, a fixed effectively smooth autonomous Hamiltonian, a fixed open target and a family of smooth launch maps with the following properties.

* For each $`k\ge1`$ and each alternating prefix of $`k`$ moves, use infinite visits if the final quantifier is existential, finite visits if it is universal. Truth as a set of integer program indices is lightface $`\Sigma^1_k`$-complete for existential start and $`\Pi^1_k`$-complete for universal start.
* With the prefix in the input, truth is computably many-one equivalent to true full second-order arithmetic.
* The real choices enter the initial condition through **three sums of one-variable smooth functions**. The program and prefix use a separate rational tape coordinate. The launches and their trajectories lie at energy zero, regular along the trajectories.

There is also a continuous parameter version on Cantor space, complete at the corresponding boldface levels under continuous reductions of subsets of Cantor space. The quantifier prefix is external to the dynamics. No hardness claim concerns prediction from a lone finitely specified initial point with no quantifiers.

The construction uses the stack simulation idea of [Moore](https://doi.org/10.1088/0951-7715/4/2/002). For a distinct geometric setting with Turing simulation see [Cardona, Miranda and Peralta-Salas](https://arxiv.org/abs/2104.04356). We give the embedding and the quantifier accounting here.

## One recurrence test

Use the standard normal form for a lightface projective predicate, with alternating real quantifiers and an arithmetic matrix. A block of reals may be interleaved into one binary stream. For a final existential block, the remaining arithmetic predicate is the projection of a recursive closed condition on the streams and an extra Baire-space witness. One way to see this is to put number quantifiers in prenex form, recording each existential choice as a function of the preceding universal numbers. Demand all the resulting countably many finite checks. Failure is enumerated from finite data. For the dual take the complement first.

Interleave the extra witness with the last binary stream, encoding each natural by zeros followed by a one. Completeness of the list of delimiters and absence of any enumerated failure are a single effective $`G_\delta`$ condition. Thus use a deterministic machine which emits pulses indefinitely exactly on success. At finite stages dovetail all checks on the input read so far. Emit a pulse when another required delimiter has been verified, never again after a failure. Every stage is finite and each pulse occupies a single distinguished machine state for one step. This also handles tests requiring no extra witness by adding an arbitrary complete dummy list.

Use one universal program interpreter. Programs can be taken to enumerate forbidden prefixes, with one fixed delimiter convention. This makes every index meaningful, since the universal machine uses bounded dovetailing even for programs that do not halt. For a final universal block complement the recurrent test. This proves the normal form for all prefixes and supplies hardness once the streams are available.

## Combining the streams smoothly

Let $`C`$ be the middle-thirds Cantor set and let $`c_t\in\{0,1\}`$ be its successive binary choices, starting at zero. Choose a fixed sufficiently large even integer base $`B`$. Put

```math
u(x)=\sum_{t\ge0} c_t B^{-4^t}\quad(x\in C).
```

On a deleted gap of level $`t`$ and length $`3^{-t-1}`$ interpolate the two endpoint values with a fixed increasing smooth step, flat at both ends, rescaled to the gap. Let $`v`$ vanish on $`C`$ and on the same gap use a positive smooth bump flat at its endpoints, of height $`B^{-4^t}`$. Take computable standard steps and bumps from the function $`\exp(-1/x)`$ for $`x>0`$, zero otherwise.

The variation at that level is $`O(B^{-4^t})`$. Derivatives of each fixed positive order $`a`$ on the gap are bounded by $`C_a 3^{(t+1)a}B^{-4^t}`$. These estimates give smooth extensions with all positive-order derivatives zero on $`C`$. For the first derivative compare two Cantor points by their first differing digit and the intervening gap, and for a point inside a gap split at the intervening endpoint and apply the mean value bound. For a fixed gap approaching one of its ends use flatness there. The same argument for successive derivatives gives the assertion. The estimates provide effective moduli at each order, using computable bounds for the fixed step and bump. Equivalently $`u`$ is the sum of its gap increments times rescaled steps, since its image on $`C`$ has length zero by the binary cylinder covers. The tails converge effectively in every fixed derivative norm.

For choices $`x_0,\ldots,x_{k-1}`$ take the three aggregates

```math
s=\sum_{j<k} B^{-2\cdot4^j}u(x_j),\qquad
a=\sum_{j\in J}2^{-j-1}v(x_j),\qquad
b=\sum_{j\notin J}2^{-j-1}v(x_j),
```

where $`J`$ consists of positions with the same quantifier as the last. For Cantor inputs all exponents $`4^t+2\cdot4^j`$ are distinct. A nonzero difference of powers of four has even 2-adic valuation, and twice such a difference has odd valuation. Thus the stack coordinate

```math
q_*=\frac1{B-1}+2s
```

has digits one or three recording all the input bits without carries. A deterministic machine reading this stack sequentially can recover every requested prefix by finite waiting, storing the bits it reads. Positions are numbered from one after the radix point. The stack remains in a bounded chart for arbitrary interval inputs.

## A return map on boxes

Use a finite-state deterministic stack machine with two work stacks to simulate a tape, an input stack, and an eventually blank program stack. Each step tests the state and a fixed finite list of top digits and performs elementary pushes, pops or identities. Unused tops can be split into cases. Use a separate untested history stack on which the step pushes a code of the entire branch, including all tested digits and the previous state. Fix the finite instruction list before choosing $`B`$, large enough for separated digits for every alphabet and history code. The symbolic interpreter can generate the indicated position schedule without knowing the numeric value of $`B`$.

A stack is the real $`\sum_{i\ge0} d_i B^{-i-1}`$ with separated digits in $`\{1,3,5,\ldots,B-1\}`$, choosing the alphabet strictly below $`B-1`$. Each tested top digit occupies the closed interval $`[d/B,(d+1)/B]`$. The elementary maps are

```math
q\longmapsto(q+d)/B,\qquad q\longmapsto Bq-d,\qquad q\longmapsto q.
```

State intervals are separated and of equal length. Transitions translate the state interval. Hence each branch acts by a positive diagonal affine map on a closed box in a Euclidean chart. Input boxes are disjoint by the tests. Output boxes are disjoint even for merging states because the history coordinate lands in distinct intervals. The program tape is rational because it is eventually constant. Choose a fixed open state interval containing only the pulse state among the valid state boxes.

We realize all the box motions simultaneously by a smooth isotopy. Fit the configuration chart in a larger open cube of dimension at least two. Shrink each source box about its center by positive diagonal factors to equal tiny cubes. Move their centers one at a time to temporary distinct positions, then to the destination centers. Choose the polygonal routes first to avoid all the other stationary centers and the boundary, rounding corners or using smooth time steps flat at endpoints on each segment. The finite positive clearances permit a common small cube size. Finally expand inside the disjoint destination boxes. These paths give the specified affine maps because each coordinate is scaled by the final to initial side ratio and centers match.

For each moving affine box map $`A_t`$ use the velocity $`\dot A_t A_t^{-1}`$ in the sense of affine velocity evaluated at the inverse image. Multiply by smooth cutoffs equal to one on the moving boxes and supported on disjoint slightly larger neighborhoods. Their sum gives a smooth compactly supported field $`V_t`$. Make all time changes flat at the endpoints and repeat with period one. All boxes, paths, margins and cutoffs can be fixed effectively, using rational clearances. The time-one map agrees with every branch on its whole box.

## Autonomous symplectic realization

Use canonical torus coordinate pairs $`(q,p)`$ in the configuration chart and its momentum chart, a clock pair $`(r,p_r)`$, a suspension pair $`(\theta,I)`$ with $`\theta`$ modulo one, and stationary coordinates for the two legality sums with their conjugates. Rescale chart coordinates as needed. Set

```math
\mathcal H=\psi(I)+\chi(p)\,p\cdot V_\theta(q)
             -(\log 2)\,\eta(r,p_r)\,r p_r .
```

Here $`\psi`$ is smooth periodic and equals $`I`$ near zero. Momentum cutoffs are one near zero and supported in their charts. The last cutoff equals one near the whole segment $`0\le r\le r_0`$, $`p_r=0`$ for fixed small $`r_0>0`$. Extend the supported terms by zero. The sums $`a,b`$ are held fixed in separate charts, and the dynamics of the configuration is independent of them.

Start with all momenta and $`\theta`$ zero and $`r=r_0`$. The momenta stay zero, $`\dot\theta=1`$, and $`r(n)=2^{-n}r_0`$. In particular energy is zero and its derivative in the $`I`$ direction is one. The configuration follows $`V_\theta`$, so every integer step on valid stacks is the indicated transition. These clock conclusions hold for invalid stacks too.

Use the fixed open target given in the clock and legality charts by

```math
a<r\quad\text{and}\quad
(b>0\ \text{or the state is in the pulse interval}).
```

The coordinates are read with their fixed chart rescalings undone. For arbitrary choices, infinite visits mean precisely $`a=0`$ and either $`b>0`$ or infinitely many pulse visits. If the final quantifier is existential, an invalid existential move therefore loses, and against all valid existential moves any invalid universal move wins for the existential side. If the final quantifier is universal use finite visits and the roles reverse. Formally a winning side in the finite Cantor game plays its valid strategy until an invalid opponent move and then continues arbitrarily within $`C`$. The target gives that side victory. This argument applies to either winning side by finite backward induction. It uses no infinite-game determinacy assumption.

## Upper bounds and continuous parameters

The effectively smooth flow on the compact charts has computable finite-time evaluations by effective derivative bounds and ordinary differential equation approximation. The target is effectively open. Infinite visits are a countable intersection of effectively open conditions and finite visits their complement. Thus the real prefix gives the stated lightface upper bounds. Translation to second-order arithmetic is uniform in the prefix. Conversely any sentence of second-order arithmetic can effectively be put in the required form, adding a dummy real block if necessary. For interleaved number quantifiers and set quantifiers one may first replace each quantified number by a stream decoded by a fixed arithmetical surjection onto the naturals, retaining its original position, and then collect the arithmetic matrix. This avoids moving a number choice past a dependent set choice.

For the boldface version reserve an additional input stream for the parameter, with its own unused exponent column in the same sum. Encode the tree for an arbitrary closed condition by its characteristic stream and use the same fixed interpreter in an oracle mode. A projective subset of Cantor space has the same alternating normal form relative to a real tree code. Interleave that fixed code and the tested point on the parameter stream. This map is continuous, yields the required reduction and adds no quantified move. The lightface mode uses a blank parameter. $`\square`$
