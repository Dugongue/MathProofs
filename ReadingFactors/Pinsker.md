# Prescribing the Pinsker factor behind independent readings

A stationary sequence of pairs of bits can have entropy one bit per step and carry a prescribed zero-entropy system as its **entire Pinsker factor**. Each of the three nonzero linear readings of a pair gives independent fair bits and is independent of that system. So does switching among the three according to any member of a prescribed family of subexponential word growth. Even revealing both bits at square times need not expose the system.

The prescription here is exact for every ergodic zero-entropy automorphism having an infinite odometer factor. Without that hypothesis every ergodic zero-entropy automorphism can still be included as a factor. The proof works for nonlinear readings too. A [second theorem](Powers.md) computes what happens to the Pinsker factor when several copies share a linear reading.

## Theorem

All systems are invertible on standard probability spaces, modulo null sets. The Pinsker factor is the largest invariant sigma field of entropy zero. Write $B$ for an ergodic zero-entropy system having an infinite odometer factor, meaning addition of one on an inverse limit of cyclic groups with unbounded orders, with Haar measure.

Let $2\le b<a$ and let $\mathcal F$ be a nonempty finite family of maps from an alphabet of size $a$ onto one of size $b$, all fibres of size $a/b$. Allow a nonempty family of two-sided schedules of these maps with $\exp(o(n))$ different length $n$ words across all schedules and positions. Also allow a nonempty family of sets of sites whose maximum count in any interval of length $n$, uniformly over the family, is $o(n)$. A **reading** applies a schedule, revealing the entire symbol instead at the sites of one such set. We include empty exceptional sets and all constant schedules.

For every $\log b\le h<\log a$ there exists an ergodic stationary process $X$ on the original alphabet with the following properties.

* Its measure entropy and the topological entropy of its support equal $h$. Its Pinsker factor is isomorphic to $B$.
* Given $B$, every reading has the independent uniform law on its successive output alphabets. This holds for each reading separately. It includes the joint law of the original scheduled output and the missing fibre indices at the exceptional sites.
* Over $B$, and also over the join of $B$ with any one entire constant reading, the extension is relatively mixing of all orders. On the orthogonal complement of each of these factors the shift has countably infinite Lebesgue spectrum, meaning a countable infinity of bilateral shifts.

The interval is sharp. A constant reading forces entropy at least $\log b$. At $\log a$ every finite word must have the uniform law by subadditivity, giving an independent process with trivial Pinsker factor. The latter also follows from the entropy argument in Section 5.

To include an arbitrary ergodic zero-entropy system, take an ergodic joining with an infinite odometer, for instance an ergodic component of their product. Almost every component has the prescribed marginals by ergodicity. Its entropy is zero by subadditivity on finite rectangular partitions and approximation. Apply the theorem with that joining as $B$.

## 1. Tests and base names

Realize $B$ as a uniquely ergodic minimal Cantor system over its odometer by Weiss's relative Jewett–Krieger theorem, [Theorem A.1 in Béguin, Crovisier and Le Roux](https://arxiv.org/pdf/0807.3260#page=9). The odometer is a uniquely ergodic minimal Cantor system, as seen on its finite cyclic quotients. By the variational principle the model has topological entropy zero. Choose refining finite clopen partitions $\mathcal P_j$, $j\ge1$, separating points. For fixed $j$ the number of length $N$ names is $\exp(o(N))$, since the symbolic factor has entropy zero. We need no estimate uniform in $j$.

Use a cofinal subsequence $1=L_0\mid L_1\mid\cdots$ of odometer orders, chosen successively. At base point $x$ let $z_j$ be the residue modulo $L_j$. The aligned level $j$ blocks start at $-z_j+L_j\mathbb Z$. Their **contexts** are the $\mathcal P_j$ names on those blocks. A parent context determines the contexts of all its children by refinement.

For the construction enlarge each reading by also revealing full symbols on the mask

$$
\lfloor(i+1)\theta\rfloor-\lfloor i\theta\rfloor=1,
\qquad \theta=(h-\log b)/\log(a/b),
$$

and at up to two further arbitrary sites. Take all finite interval restrictions, called tests. For length $N$ their number is $\exp(o(N))$. Indeed the mask has at most $N+1$ words by varying the initial fractional part, the two sites cost a polynomial, and sets of size at most $u=o(N)$ have at most $\sum_{i\le u}\binom Ni=\exp(o(N))$ patterns. Each test has output size $\exp(Nh+o(N))$ uniformly. At least one has size **strictly greater** than $\exp(Nh)$ at every length. Use a mask interval with at least $\theta N$ ones (average over starting positions), then add a site if any remain. If none remain use $a^N>\exp(Nh)$.

Every block law giving independent uniform outputs on all tests therefore has maximum atom strictly below $\exp(-Nh)$. This strict inequality will be used at the next scale.

## 2. Constraints on a parent law

Start at length one with the uniform law, independent of context. Fix an integer $P$ with $\log a/P<h$. At stage $j$ write $L=L_{j-1}$ and $N=L_j=cL$. Keep $j,L$ fixed while taking $c$ large among available ratios. For each parent context start with the product $p$ of the corresponding child laws. We shall change it while preserving the following distributions.

1. Preserve the joint law of each test output with any at most $j+4$ whole children, including the choice of none.
2. For each $0\le i<j$ and each residue modulo $P$, preserve the joint law of all aligned level $i$ blocks in that residue, numbered from zero within the parent.

The first rule gives independent uniform test outputs by restriction. The second gives a product of the corresponding context laws. Indeed a residue restricts inside each child to a residue, possibly shifted, or selects whole children when $i=j-1$. Induction and the initial product give the assertion.

Use one indicator per joint outcome and include a constant. Their total number $D$ is at most $\exp(Nh+o(N))$. The first rule adds a polynomial factor at fixed $j,L$ to the sum of the test sizes. The second contributes at most

$$
\sum_{i<j} P a^{L_i\lceil N/(P L_i)\rceil}.
$$

The strict choice of $P$ gives the bound. Write $R=\exp(o(N))$ for the number of contexts at this stage. There is a fixed $\rho<\exp(-hL)$ bounding every child atom, from Section 1 or the initial uniform law. Thus $p(u)\le\rho^c$ for every parent word $u$.

## 3. Simultaneous markers and decoding

We will arrange three features at every level.

* The union of supports over contexts has size at most $\exp(N(h+1/j))$.
* All supports contain a common set $B_j$ of more than $\exp(Nh)$ words. One word in child coordinates is absent from every support, while all its nontrivial cyclic rotations by children are present in every support.
* One decoder on the parent word guesses its context with error at most $2^{-j}$ under **each** context law.

Initially use the whole alphabet as $B_0$. Suppose $m=|B_{j-1}|>\exp(hL)$. The common product set $U=B_{j-1}^c$ has $m^c$ words. For each context on the Euclidean coordinate space indexed by $U$, let $Q$ be the orthogonal projection onto the span of the vectors $(p(u)I(u))_{u\in U}$ for the constraint indicators $I$, including the constant. Its trace is at most $D$. At most $4RD$ words can have $Q_{ww}\ge1/4$ for any context. At most $c m^{c/2}$ words have a nontrivial rotational symmetry by counting periods. Since both bounds together are $o(m^c)$, choose one word $w$ outside both sets.

For each context put $v=(1-Q)e_w$. Then $v_w>3/4$ and $|v_u|<1/2$ for $u\ne w$, since $\|Qe_w\|^2=Q_{ww}$. On $U$ replace $p(u)$ by

$$
p'(u)=p(u)(1-v_u/v_w),
$$

leaving the rest unchanged. Orthogonality preserves all required expectations and total mass. Exactly $w$ is removed from the positive support, and $\max p'\le2\rho^c$.

Here is the finite convex reduction used twice below. A distribution with at most $D$ linear constraints including mass is a convex combination of distributions on its support obeying the same constraints and supported on at most $D$ points. If more points occur, the constraint columns have a dependence. Move the masses in both directions along it until one vanishes at each endpoint, and decompose the initial vector between those endpoints. Induct on support size.

Independently for each context $\alpha$, draw a sparse law $\lambda_\alpha$ from this decomposition of $p'_\alpha$, so its mean is $p'_\alpha$. Decode a word by the unique chosen support containing it, declaring ambiguities errors. For distinct contexts $\alpha,\beta$, conditioning on $\lambda_\beta$ gives

$$
\mathbb E[\lambda_\alpha(\operatorname{supp}\lambda_\beta)\mid\lambda_\beta]
\le 2D\rho^c .
$$

Hence the expected **sum** of error probabilities is at most $2R^2 D\rho^c$, tending to zero exponentially. Fix a choice with sum below $2^{-j-1}$.

Choose $B_j$ inside $U\setminus\{w\}$ of size $\lfloor\exp(Nh)\rfloor+1$ containing all nontrivial rotations of $w$. This is possible for large $c$. In each context apply convex reduction again to $p'$, now preserving also each mass on $B_j$. Take one resulting law of support size at most $D+|B_j|$ and mix it into $\lambda_\alpha$ with weight $2^{-j-1}$. This keeps the common set positive and the missing word absent. Use the original decoder, so each error is at most $2^{-j}$. The total support has size at most $R(2D+|B_j|)$, as required for large $c$. This completes the induction.

## 4. Passage to a process and recovery

Given the base, fill all aligned level $J$ blocks independently with their context laws. This construction is equivariant under shifting left and advancing the base. At each fixed level $i<J$, any at most $i+5$ distinct aligned blocks are conditionally independent with their assigned laws. Group them by parents and use rule 1 downwards from the top. The same proof works jointly with the test output throughout an ambient finite interval, extending the test to the relevant top blocks using its defining reading. In detail, in a parent the joint output and selected children have precisely their product-construction law. Unselected children contribute independent test outputs, while the selected ones can be expanded by the same rule. Top blocks are independent given the base.

Consequently the conditional distribution of every fixed finite symbol window stabilizes, since it meets at most two blocks at a sufficiently large fixed level. These consistent kernels define the stationary limit. Every test still has uniform independent outputs given the base. Rule 2 implies conditional independence on each entire arithmetic progression of aligned blocks of a fixed level and step $P$, by restricting any finite selection to top blocks and then passing to the limit.

To recover the grids suppose the child grid is known. A competing parent grid offset by $s$ children, $0<s<c$, reads a suffix of one parent followed by a prefix of the next. Two equal copies of a suitable nontrivial rotation of $w$ make this splice equal $w$. Given the base, this pair has probability bounded below by a positive constant at this fixed level, since there are only finitely many contexts. Trials on disjoint pairs are pairwise independent by the four-block property. The variance of the number of successes in $n$ trials is at most $n$, while its mean grows at least linearly. Thus some success occurs almost surely. The true grid never shows $w$. Countably many such tests recover all residues, starting at length one.

Now decode the context of the aligned block containing the origin at each level. The summable error bounds and Borel–Cantelli give eventual correctness. For every fixed partition its atom at the origin is the eventual answer obtained by coarsening these decoded names. The partitions separate points, so the base is a measurable factor of the symbols.

The number of length $n$ support words is bounded by $L_j$ times the size of the level $j$ support union raised to $\lceil n/L_j\rceil+1$, by the finite choice of grid offsets. Let $n$ and then $j$ tend to infinity to bound topological entropy by $h$. A length $n$ test gives word entropy at least $nh-o(n)$. This proves both entropy equalities.

## 5. Identifying all zero-entropy information

We record the argument also for use in the companion proof. Write $T$ for the shift and $\Pi$ for its Pinsker field. Suppose a finite variable $W$ has conditionally independent translates $W_i=W\circ S^i$ given an invariant zero-entropy factor $B$, where $S$ is a positive power of $T$. For any finite partition $Q$ in $\Pi$, writing $Q_i=Q\circ S^i$, we have

$$
nH(W\mid B)=H(W_0,\ldots,W_{n-1}\mid B)
\le H(Q_0,\ldots,Q_{n-1})+nH(W\mid Q).
$$

The first term on the right is $o(n)$ since sampling a zero-entropy partition at a fixed stride still has zero entropy rate. Taking the infimum over $Q$ gives $H(W\mid B)\le H(W\mid\Pi)$. The reverse holds by inclusion. Strict concavity of finite entropy gives equality of the conditional laws given $\Pi$ and $B$.

Apply this with $W$ the aligned level $i$ block containing zero and $S=T^{P L_i}$. The residue is known from $B$, and rule 2 supplies the conditional independence. A fixed finite window around zero lies entirely in this block except on a base event of probability at most its length divided by $L_i$. Thus for every cylinder function the conditional expectations given $\Pi$ and $B$ agree by letting $i$ increase. Density gives $\Pi=B$.

## 6. Relative mixing and spectrum

Let $F$ be the base, or the base joined with a constant reading $Y$. Given $F$, any at most $i+5$ aligned level $i$ blocks are independent, each with its assigned law conditioned in the second case only on its own $Y$ word. Indeed the joint identity in Section 4 applies to every finite stretch of the constant reading together with the chosen blocks. For that identity alone one may also use the constant reading without the extra mask, by discarding the extra output. Increasing the stretch gives the asserted conditional laws.

For $k$ bounded symbol cylinders choose $L_i$ larger than every window and $i+5\ge 2k$. At sufficiently separated translates their covering blocks are disjoint, each window using at most two blocks. The conditional expectation of the product is therefore exactly the product of conditional expectations. Bounded approximation by cylinders and telescoping give convergence of the difference to zero in $L^1$ for arbitrary bounded functions as the minimum time separation tends to infinity. This proves relative mixing of all orders. Over the ergodic base it implies ergodicity, since an invariant function centered over the base has vanishing autocorrelations.

Subtracting conditional expectations onto $F$ from cylinders gives a dense family in the orthogonal complement with autocorrelations vanishing outside a finite interval. Their spectral measures thus have trigonometric polynomial densities. By the spectral theorem the complement has absolutely continuous spectrum. For the multiplicity, number the letters within each fibre of the constant map and let $V$ be a mean-zero unit-modulus character of the cyclic fibre index at zero, using any allowed constant map if $F=B$. Given $F$, distinct translates of $V$ are pairwise independent and centered, by the two extra full sites in Section 1. For an infinite orthonormal sequence of bounded functions $g_l$ on the odometer, all translates of all $g_l V$ form an orthonormal system. These give infinitely many bilateral shifts. Separability and absolute continuity now give countably infinite Lebesgue spectrum on the complement.

In particular the process can carry any specified ergodic zero-entropy dynamics inside its Pinsker factor while every individual allowed reading is independent of that entire factor. The opening example uses $a=4,b=2$. Translates of the nonnegative squares qualify since $k$ consecutive squares span at least $(k-1)^2$.
