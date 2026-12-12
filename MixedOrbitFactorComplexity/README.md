# Factor complexity of polynomially sampled real and p-adic signals

Take the joint word in the [mixed monadic decision theorem](../MonadicDecisionForPolynomiallySampledMixedSignals/). Its real signals are semialgebraic observations of simple linear recurrences and translations on abelian varieties. Its local signals are semialgebraic observations of arbitrary linear recurrences over finitely many odd p-adic fields $\mathbb Q_p$. All data are algebraic and each signal can use its own nonnegative integer polynomial clock.

Let $P(m)$ count distinct consecutive length-$m$ words. Let $k$ be the number of distinct finite primes used, $D\ge1$ the maximum degree of the nonconstant real clocks (one if absent), and $g$ the sum of

* the multiplicative rank modulo torsion of the complex phases of the nonzero real-signal characteristic roots, meaning each root divided by its complex modulus,
* the dimension of the connected cyclic Zariski closure of the tuple of real abelian translation steps.

**Written theorem.** Unconditionally,
$$
P(m)=O\big(m^{k+gD(D+1)/2}\big).
$$
For linear clocks the exponent is best possible for every $k,g$, already with real simple recurrences and rational local matrices. Under the [December 12 height, period and p-adic exponential inputs](../MonadicDecisionForPolynomiallySampledMixedSignals/) one can list the factors of each length and compute the uniform frequency of each with a modulus. A factor has zero frequency exactly when it occurs only finitely often, and then all occurrences can be listed. No effective value of the implied complexity constant is needed.

## Qualitative local models

For the upper bound only, no effective exceptional-set bounds are needed. We specify how to remove those hypotheses from the local models. After splitting the signal times into a common finite number of progressions, use the following descriptions.

At a finite place each tested polynomial in recurrence entries becomes a sum of terms $p^{st}f_s(t)$ with slopes divisible by every power-test exponent and $f_s$ a polynomial-exponential sum on principal units. Pass to a finite splitting field, clearing valuation denominators and torsion by the common progression step. Each block is invariant under local Galois conjugation. The qualitative [Subspace Theorem argument for leading tests](../CommonAlgebraicSourcesAtSeveralPrimes/) applies unchanged in the splitting field. Thus the leading test gives the correct answer past a finite prefix. Its nonzero analytic functions on $\mathbb Z_p$ have only finitely many zeros.

At the real place for a simple recurrence, conjugate pairs and equal magnitudes can be grouped after expanding the polynomial tests. The same qualitative argument applies to the leading phase sum at an archimedean place. All bases have modulus one, so replacing a coordinate by an exponentially small sum still makes the product of forms exponentially small. Quotients that were roots of unity have already been combined by progression splitting. Hence the largest surviving magnitude determines the sign on a tail. This gives semialgebraic tests on products of circles, using a basis of the phase group modulo torsion. The real abelian signals are already semialgebraic tests on translates of a compact connected Lie group after a progression split. No claim of density is needed for this upper bound.

Discard constant clocks after evaluating them once. For an index $n$ in a fixed residue class modulo the common step $L$, each nonconstant clock on that branch has a fixed residue, and the quotient time is a nonconstant polynomial in the progression index. This substitution leaves a finite set of possible zeros per finite place, since the preimage of a finite set under a nonconstant polynomial is finite. Any initial prefix contributes only a bounded number of additional factors, as only the starting index needs to be in it.

## One linear factor per prime

Fix the residue of the factor start and write it as $a+Lu$. Interleave the $L$ subsequences by their index residues. At each prime each such subsequence is a locally constant code on $\mathbb Z_p$ away from a finite set $Z$, and we may union these exceptional sets across subsequences. Each code uses only finitely many nonzero analytic functions with zeros in $Z$. Near each zero $z$, each vanishing function factors as a power of $t-z$ times an analytic unit. On a sufficiently small ball the unit has constant power classes for all required predicates. Away from these balls the codes have a fixed local constancy modulus by compactness.

It follows that for fixed constants $A,C$ and all large $j$, two allowed parameters congruent modulo $p^{j+C}$ have identical letters unless one is congruent to a member of $Z$ modulo $p^j$. Indeed outside these exceptional balls the unit parts of the factors $t-z$ agree to precision at least $C$, enough for all the power tests by Hensel. The bound $A$ may be taken to be the total number of exceptions counted over the subsequences.

Choose $j$ minimal with $p^j>m+1$. Once $u$ is fixed modulo $p^{j+C}$, the positions in one interleaved subsequence are consecutive translates of $u$, starting with a shift of zero or one. At most one position per exceptional centre in that subsequence is undetermined. The total number of local words per residue is bounded by the alphabet size to power $A$. There are $O(m)$ residues. Multiplying over primes gives $O(m^k)$ even when the clocks have large degree.

## Real polynomial shifts

Identify the real group of dimension $g$ with the torus $\mathbb R^g/\mathbb Z^g$ by a real analytic Lie isomorphism. The isomorphism in the direction from the parameter cube into the semialgebraic group is definable on bounded boxes in the o-minimal restricted analytic structure, by compactness and analytic charts. A common translating point $R$ consists of the phase basis and the product of abelian steps after taking the common multiple. Each signal uses a projection and a fixed translation.

At offset $i<m$ of a factor starting at $a+Lu$, each relevant time after removing its progression residue is a polynomial in $u$ with integral coefficients. Its degree-$j$ coefficient is $O(m^{D-j})$ for $1\le j\le D$ by binomial expansion. Therefore the real observations are obtained by applying fixed definable tests to expressions
$$
b_i+\sum_{j=1}^D c_{ij} X_j\pmod{\mathbb Z^g},
\qquad X_j=u^j R.
$$
Each signal may have different $b_i,c_{ij}$. Enlarge the domain to arbitrary $X_j$ in the fundamental cube, using only the coefficient bounds.

Divide each scalar coordinate of $X_j$ into $m^{D-j}$ equal pieces. This produces $m^{gD(D-1)/2}$ boxes. Rescale each box to the unit cube. Absorb constant terms modulo the lattice into $b_i$. The new affine coefficients are bounded independently of $m$, so reduction modulo one now involves only boundedly many integer shifts. The $O(m)$ tests within this box belong to a fixed definable family on $gD$ real variables. By the [o-minimal arrangement bound](https://arxiv.org/abs/math/0612050) there are $O(m^{gD})$ truth patterns. One can apply the closed-family form of the bound by writing each original semialgebraic test as a Boolean combination of weak inequalities on compact charts and pulling these back under the continuous torus parametrization on the bounded argument box. Affine coefficients and offsets range over compact parameter boxes. This controls boundary patterns too.

Multiplying the two real factors, then the local bounds and the fixed number of starting residues proves the assertion.

## Sharpness for linear clocks

Choose $g$ multiplicatively independent algebraic numbers on the complex unit circle, independent even modulo torsion. For example take ratios of Gaussian primes over distinct split rational primes to their complex conjugates. Their distinct valuations prove independence. Record the signs of the real parts of their powers. Each is a real simple recurrence. For each prime record the parity of $v_p(n+1)$, realized by a two-dimensional unipotent matrix and a semialgebraic predicate. Indeed even valuation is a finite union of nonzero square classes.

For each circle there are at least $m+1$ length-$m$ words by aperiodicity and the Morse–Hedlund theorem. A period on a tail would preserve the semicircle colouring on a dense rotation away from its boundaries, impossible for a nontrivial rotation. All actual finite patterns persist on open arcs since no power is on the imaginary axis. All combinations of these patterns are realized even on any fixed arithmetic progression by simultaneous rotation density.

At each prime choose $a$ maximal with $p^{a+1}\le m$. Starts distinct modulo $p^a$ always yield different local words. If the difference has valuation $d<a$, choose an offset below $m$ where the first shifted index plus one is congruent to $p^{d+1}$ modulo $p^{d+2}$. This is possible since $p^{d+2}\le m$. The other valuation is exactly $d$. Thus there are at least $p^a\gg_p m$ distinguishable classes. CRT and the real density give the asserted product lower bound.

## Effective frequencies under the additional hypotheses

The mixed monadic argument decides appearance on a computable tail and finite prefix. For each start residue the factor is read on a product of the real torus group to power $D$ and one parameter disk per prime. Its boundary has Haar measure zero by semialgebraic dimension and the finite local zero sets. The real tests are taken on the actual compact semialgebraic group, so no effective analytic chart is required.

For uniformity over shifts replace the starting powers $u^j R$ by arbitrary group elements $X_j$ and translate each local argument by an arbitrary disk element. In the real orbit of these starting data at shift $v$ the $j$th coordinate is
$$
v^jR+\sum_{l=1}^j\binom jl v^{j-l}X_l .
$$
For every nontrivial real character tuple the highest nonzero character gives an irrational leading coefficient independent of the starting data, by the joint density input in the mixed monadic proof. A finite-place character adds only a rational linear phase. The uniform differencing and finite-block extremum algorithm of [Polynomial clocks](../PolynomialClocksAndUndecidableHitting/) now applies. It computes rational enclosures and a modulus, including the average over start residues and the negligible finite prefix. A nonempty open tail test has positive measure and is hit with bounded gaps. The remaining factors occur only in the computable prefix.
