# Unbounded programmable periods and exact symmetric widths

Write $W_p$ for the set of widths $t>0$ permitting a zero-error index code of length at most $3t$ over an alphabet of prime size $p$, with zero adjoined. We allow arbitrary encoding and decoding. Write $W_p^{\rm lin}$ for the corresponding set with linear encoding over the prime field. These are additive monoids by concatenation. The eventual divisor is their gcd, zero for the zero monoid. Indeed if the gcd is positive, divide by it and consider the residues modulo a positive member. The residues form a subgroup of the cyclic group and generate the whole group by gcd one. Adding the chosen member to one representative per residue proves cofiniteness after division.

We use the machine framework of [Ganz, sections 9–10 and 16](https://hexagonmath.org/2612.03101v1) in the form developed by [Nunley, Prime spectra, sections 7–10](https://hexagonmath.org/2612.05482v2), here called P. The degree-four symmetric construction comes from [Nunley, The threshold of two, §6](https://hexagonmath.org/2612.05480v2). Our first result goes beyond the bounded-divisor construction in P §9 by making the divisor itself a machine output.

## Theorem 1. Unbounded output divisors

Given any fixed finite list of partial computable functions from primes to positive integers, one can effectively construct a single undirected graph of broadcast rate three with at most four interferers per receiver on which the eventual divisors for both models equal

$$
D(p)=\gcd\{f(p): f\text{ in the list is defined at }p\},
$$

using zero for an empty gcd. There is no boundedness condition on the values. In particular even a single partial function can prescribe both the support and arbitrarily fast growing positive divisors there.

**Matrix conventions.** We work with finite systems of noncommuting polynomial equations over the integers, interpreted on vector spaces over finite fields. All our auxiliary constraints are such equations. One can work on the image of an idempotent by sandwiching variables with it and replacing the unit by it. Isomorphic images of idempotents $E,F$ are imposed by maps $X=FXE,Y=EYF$ with $YX=E,XY=F$. Containment of the image of $E$ in that of $F$ means $FE=E$. Sums of dimension monoids use independent systems on complementary idempotents, with zero spaces allowed.

**A marked simulation.** For one function run the program of P Lemma 15, with the following change. After finding the first halt computing the value $d=f(p)$, pass through a designated output state precisely $d$ times and then halt. This uses a fresh counter starting at zero and incremented until it equals the output register. The bounded-step simulation, including extraction of the halted output, is primitive recursive as in that lemma. The output state is separate from the halting state.

Use P Lemma 17 with its projection $Q$. Impose in addition that the state projections $P_s$ are pairwise orthogonal idempotents summing to the identity and commuting with $Q$. The coordinate models in that lemma have these properties. Recall its precise decomposition on a positive-dimensional model. The program halts at time $T$ and, writing $a=2^{T+1}$, the whole space has dimension $am$. The summands are the time spaces $V_t$ of dimension $2^{T-t}m$ for $0\le t\le T$, making up the image of $Q$, and the kernel of $Q$ of dimension $m$. At each nonfinal time, the pair of true transition maps $L_0,L_1$ gives an isomorphism

$$
V_t\longrightarrow V_{t+1}\oplus V_{t+1}.
$$

Indeed the proof there gives joint injectivity and equality of dimensions. The spaces are the joint conditions on state, clock and registers in that proof. Every multiplicity $m\ge T+2$ occurs. These statements hold also over any finite extension of the prime field. The shortest-return and dimension arguments use only finiteness and characteristic, and one may extend the prime-field models for existence.

Add a projection $B$ supported on $Q$, commuting with all state projections and the operators $U,C,A,Z_i$ of P Lemma 15. Thus it preserves each time space. Require it to act as the identity on the halting part of $Q$. For each nonhalting state and table impose, with the two labels of that transition,

$$
L_0 B P_s Q=B L_0 P_s Q,\qquad L_1 B P_s Q=0.
$$

On a true time space these equations prescribe $B$ under the displayed isomorphism as the next projection on the first component and zero on the second. Its rank on every time space is consequently $m$. Conversely in the coordinate model of P Lemma 17 choose the projections backwards by this rule. They select coordinate subsets since the two maps split coordinates by parity. They commute with the diagonal data and the false maps vanish on that time space. Set the projection zero on the spare kernel. Hence the additional requirements cost no multiplicities in the existence range. The projection $B P_{\rm output}$ now has rank exactly $dm$.

**Divisibility without an unwanted period.** Run this marked system on a space of dimension $am$. Inside an arbitrary idempotent image of this space run another independent copy with multiplicity $m'$. Identify the second output image with the first spare kernel by the rank equations above. Then $m=dm'$, and the second model is nonzero. Conversely every $m'\ge T+2$ works since $am'\le am$. This gives dimensions divisible by $ad$ and all sufficiently large multiples thereof.

For a second branch take this same construction on a summand and require the complementary summand to be isomorphic to the first spare kernel. Its dimensions are divisible by $(a+1)d$ and include all sufficiently large multiples thereof. A zero active space forces zero total space. Adding the two branches therefore gives gcd exactly $d$. If the computation never halts neither branch has any positive model. Sum over the given list. All positive dimensions are at least three because the initial prime-counting phase takes at least two steps.

**Transfer.** P Theorem 6 and its proof give exactly these dimension monoids for directed graphs in both models. P Proposition 18 carries successes back from the undirected graph at the same width and carries linear successes forward at all sufficiently large multiples. The latter multiples have gcd equal to the original width, so the divisor is unchanged in both models. The triangle gives the lower rate bound and applying the forward implication to the one-extra-symbol codes at arbitrarily large widths gives rate three. This proves the theorem. ∎

## Theorem 2. Exact symmetric transfer over all primes with an explicit scale

Let $P_0$ be any matrix system with all positive model dimensions at least three over every finite field. Write $M(K)$ for its dimension monoid over $K$, adjoining zero. There is an effectively chosen integer $k\ge 2$ and a single undirected graph of rate three with at most four interferers per receiver such that at every prime

$$
W_p=W_p^{\rm lin}=e_p M(\mathbb F_{p^{e_p}}),\qquad
e_p=\begin{cases}
\operatorname{ord}_{2^k}(p)&p\ne2,\\
\operatorname{ord}_{3^k}(2)&p=2.
\end{cases}
$$

Here the order denotes multiplicative order. For any integer base $b>1$ the successful widths are exactly those with $t v_p(b)\in W_p$ for every prime dividing $b$. Thus the scale is specified before any least model size is known.

**Proof.** Adjoin a central operator $Z$ commuting with the system variables. In odd characteristic require $Z^{2^{k-1}}=-I$. In characteristic two require

$$
Z^{2\cdot3^{k-1}}+Z^{3^{k-1}}+I=0.
$$

Implement the first branch with $2I$ invertible and the second with $2I=0$, summing dimension monoids. Exactly one branch can be nonzero at a given prime. The relevant polynomial is separable with roots of exact order $2^k$ or $3^k$ respectively. Its irreducible factors over the prime field therefore all have degree $e_p$ by the Frobenius orbit formula. The primary decomposition for $Z$ is preserved by all old variables and each summand is a space over the field of size $p^{e_p}$ with a model of the old system. Conversely any such model can be given a scalar primitive root of the indicated order and restricted to the prime field. This proves the exact dimension formula for the enlarged system over the prime field.

Use the directed graph of P Theorem 6 on this enlarged system, with $n$ vertices. By repeated squaring or cubing the number of added wires and gates is linear in $k$, and that theorem gives $n=O_{P_0}(k+1)$. Choose $k$ sufficiently large that $2^k>6n+3$. For every prime, $p^{e_p}$ exceeds this bound since the indicated root order divides $p^{e_p}-1$.

Symmetrize by P Proposition 18. Necessity follows from its reverse implication followed by P Theorem 6, even for composite bases. For sufficiency take any positive $s\in M(\mathbb F_{p^{e_p}})$. Over that same field the enlarged system has an $s$-dimensional model by the scalar root construction. The forward proof of P Theorem 6 gives a linear code of width $s$ at equality over this field. In detail, its Lemma 14 extends the model exactly, Lemma 11 works over any field and the finite-field commutator theorem used in Lemma 12 has no exception in dimension at least three. The linear choices in Lemma 10 therefore apply over the extension itself.

By Theorem 1 of [the companion manuscript on networks and symmetric transfer](Networks.md), the row and column construction of Nunley §6 in *The threshold of two* now works at this same width because the field size exceeds $6n+3$ independently of $s$. Restriction of scalars yields the exact prime-field width $e_p s$. Taking products of these codes gives sufficiency in every integer base. The rate assertion follows as in Theorem 1. ∎

## Theorem 3. Exact symmetric progressions and last gaps

For any computably enumerable set $S$ of primes, let $T(p)$ be the first halting time of the program of P §7 on an admitted prime. Put $w_p=4^{T(p)+1}$ there and $w_p=0$ elsewhere. Two undirected graphs of rate three and missing degree at most four realize respectively

$$
e_p w_p\mathbb N_0,\qquad e_p(3\mathbb N_0+w_p\mathbb N_0)
$$

as their exact width monoids, in both models and with a common scale as in Theorem 2. The second graph has first success $3e_p$ everywhere. On admitted primes its last **missing multiple of the scale** is $e_p(2w_p-3)$. For undecidable $S$ this last gap on the scaled lattice exceeds every total computable bound at arbitrarily large admitted primes.

**Proof.** Take the two matrix systems of P sections 8.1–8.3. Their dimension sets persist unchanged over finite extensions. Indeed the first run of Lemma 17 forces dimension $am$ with $a=2^{T(p)+1}$ and image dimension $(a-1)m$ over the field in question by the same time-space argument used above. The second run on that image forces $a\mid m$. Conversely all positive multiples of $a^2$ have models already over the prime field by P §8.2. Nonhalting excludes every positive model by shortest return. The second system adds the dimensions of matrix units of order three, which are exactly multiples of three in every field. Choose one sufficiently large $k$ for both systems in Theorem 2.

Since $w_p\equiv1\bmod 3$ at admitted primes, the least members in the three residue classes before scaling are $0,w_p,2w_p$. This yields the gap formula. An eventual computable upper bound for those gaps would also bound the halting time on all sufficiently large admitted primes. Simulating to that bound and hardwiring the finitely many small exceptions would decide $S$. ∎
