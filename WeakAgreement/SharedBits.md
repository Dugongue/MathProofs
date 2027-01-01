# How many shared bits does cancellation require?

Consider two procedures trying to pair finite excitations of a single fluid. One procedure sends an excitation to the other list. The other must recover the original excitation from what it receives. They must stay in the same path component of the observation. They are allowed errors, and **there is no prescribed correct pairing**.

With independent coins one can always succeed with probability $1/2$ on every input. With $b$ shared fair bits and independent private coins one can reach

$$
1-2^{-b-1}.
$$

When pairing a single copy of each of the two lists below, improving that probability by any fixed amount short of perfect recovery is equivalent to $\mathsf{BPP}=\mathsf{PSPACE}$. Perfect recovery is equivalent to $\mathsf P=\mathsf{PSPACE}$. The statements hold relative to every decision oracle. They remain true when **only the forward round trip is scored**.

## 1. The result

Use the fixed sequence of [Two sharp approximation thresholds](../ObservationFibers/Phase.md), including the blocks of [Canonization and finite cancellation](../ObservationFibers/Cancellation.md). For clarity, one observes the vertical velocity $v_x(t)$ at the origin of an unforced incompressible Navier–Stokes flow on $\mathbb R^3$ with viscosity one. An admissible unit coefficient vector satisfies $v_x(t)=O(t^{-2})$ at infinity. A component means a path component in the unit vectors satisfying this condition and having the same initial trace in the sense

$$
v_x(t)-v_y(t)\longrightarrow0\qquad(t\downarrow0).
$$

The paths are real and norm-continuous. Inputs and outputs use the canonical encodings of the cited construction, with sorted nonempty finite lists of distinct field names excited at equal positive amplitudes and normalized in coefficient norm. Use the same oracle permissions as in the cited construction. All complexity classes and procedures below are relative to the chosen decision oracle $A$, omitted from the notation.

Fix $d\ge2$, write $L=L_d$, $R=R_d$ for the lists of [Cancellation, §6](../ObservationFibers/Cancellation.md), and form tagged unions

$$
X=aL+cR,\qquad Y=a'L+c'R,\qquad
a+c=a'+c'>0 .
$$

The coefficients are fixed nonnegative integers. A tag is part of the name and is ignored only when determining the component. Both lists are polynomial-time recognizable, and in every component their cardinalities are equal and finite.

The maps $F:X\to Y$ and $G:Y\to X$ have worst-case polynomial clocks and must return legal names. They share a seed $s$ independent of the input and may have fresh independent private coins. On input $x\in X$ the success event is

$$
y=F_s(x)\text{ belongs to the component of }x
\quad\text{and}\quad G_s(y)=x .
\tag{1}
$$

Define reverse success symmetrically, with the same seed rule. Neither procedure passes any auxiliary message to the other.

**Theorem.** If $d\mid a-a'$, deterministic perfect pairing is always possible. Otherwise take a shared seed uniform on $K=2^b$ choices. For fixed rational $p\in[0,1]$ the following are the exact conditions for success at least $p$ on every input.

| Coins allowed | Unconditional range | Larger $p<1$ | $p=1$ |
| --- | --- | --- | --- |
| Shared only | $p\le 1-1/K$ | $\mathsf P=\mathsf{PSPACE}$ | $\mathsf P=\mathsf{PSPACE}$ |
| Shared and private | $p\le 1-1/(2K)$ | $\mathsf{BPP}=\mathsf{PSPACE}$ | $\mathsf P=\mathsf{PSPACE}$ |

The same table applies to either direction alone and to both directions simultaneously. More generally a fixed finite common seed of arbitrary law gives the same thresholds with $1/K$ replaced by the largest atom of the law. Even if one may choose **any fixed finite seed law of Shannon entropy at most $b$ bits**, the uniform table is optimal for integer $b$. Indeed for a seed law $(p_j)$ with largest atom $\alpha$,

$$
b\ge \sum_{j:p_j>0}p_j\log_2(1/p_j)\ge \log_2(1/\alpha).
$$

Uniform shared bits attain the smallest possible largest atom. The conditions outside the unconditional ranges are equivalences of complexity statements, with no separation assumed.

Two strengthenings hold.

* In the private-coin row an improvement by even an inverse polynomial in the total input length over the unconditional bound suffices for the bounded-error implication. With shared coins alone any pointwise strict improvement suffices for the deterministic implication.
* In place of bounded clocks, suppose both procedures terminate almost surely in expected polynomial time on each input and require perfect success. In the nondivisible case this is equivalent to $\mathsf{ZPP}=\mathsf{PSPACE}$.

## 2. Rounding a stochastic round trip

The following finite observation explains the constant $1/2$. Suppose $X,Y$ are partitioned by corresponding components of equal finite sizes. For now use independent coins with no shared seed. Require (1) with probability at least $1/2+\epsilon_x$ at each $x$, where $\epsilon_x>0$. Write $F_{xy}$ and $G_{yx}$ for the transition probabilities. On a component $C$,

$$
\sum_{y\in Y\cap C} F_{xy}G_{yx}\ \ge\ 1/2+\epsilon_x
\qquad(x\in X\cap C).
\tag{2}
$$

Some $y$ in that component has $G_{yx}\ge1/2+\epsilon_x$. These choices for distinct $x$ are disjoint since a distribution has at most one strict majority. Equal finite sizes therefore force exactly one such $y=\pi(x)$ for each $x$, exhausting the component. Doing this in every component yields an actual bijection $\pi:X\to Y$ preserving components. Even without any check of the component, **no** $y\ne\pi(x)$ can have $G_{yx}>1/2$, because its unique majority is already assigned. Consequently

$$
G_{\pi(x),x}\ge 1/2+\epsilon_x,\qquad
F_{x,\pi(x)}\ge 2\epsilon_x ,
\tag{3}
$$

where the second bound follows from (2) by bounding the distinguished summand by $F_{x,\pi(x)}$ and every other summand by $F_{xy}/2$.

Suppose the gaps are bounded below by the reciprocal of some polynomial in the individual source length. Then both $\pi$ and its inverse are recoverable with arbitrarily small error in randomized polynomial time. More explicitly one can require error at most $2^{-l}$ with time polynomial in the input length and $l$. For the inverse, sample $G(y)$ and take the majority. Its true output $x$ has length polynomial in $|y|$ by the clock of $G$, so its majority margin has an inverse-polynomial lower bound in $|y|$. For the forward map sample $F(x)$ sufficiently often to include $\pi(x)$ except with probability at most $2^{-l-1}$ by (3). For each listed candidate estimate $G_{yx}$ with fresh samples to within one third of the known lower bound on $\epsilon_x$. Use an error budget of $2^{-l-1}$ divided by the list length per candidate. The binomial tail bound gives polynomial sample sizes. Select a candidate exceeding $1/2$ by more than half the lower bound, with an arbitrary default on failure. No component test is used. Both true partner lengths have polynomial bounds by (3).

If the guarantee is one, (3) gives deterministic partners on every random tape of a bounded-clock procedure. If the two procedures are deterministic already, any positive success probability at every input means perfect success and gives mutually inverse partners by finite balance.

**Shared seed.** Put $\alpha=\max_s\Pr(s)$. If the unconditional success probability at $x$ exceeds $1-\alpha/2$ by $\gamma_x>0$, then conditioned on one fixed heaviest seed it is at least $1/2+\gamma_x/\alpha$. Thus the preceding rounding applies, with polynomial overhead for inverse-polynomial improvements. With no private coins, a failure on that seed would cost at least $\alpha$. The corresponding sharp threshold for this argument is $1-\alpha$.

## 3. Achieving both thresholds

We recall the graph structure of the lists from [Cancellation, §§3–4](../ObservationFibers/Cancellation.md). Every component on the lists has one left center, one right center and $d$ internally disjoint paths between them. In order from the left center, a path consists of a sequence of pairs

$$
(R_1,L_1),(R_2,L_2),\ldots,(R_P,L_P)
$$

with continuations $L_iR_{i+1}$ and the two end edges. Each pair has $d-1$ parallel edges. The centers number their incident paths, and port zero at the two centers selects the **same** path. The two centers see the same arm number because the reversible register program is undone on the return part. The graph names in the middle may conceal which path this is. Nevertheless each local step in either direction, including the arm number at a center, is available in polynomial time. A vertex denotes an entire excitation bundle. Adjacent bundle sizes differ by a factor at most two.

First consider one copy of $L$ against one copy of $R$. Enumerate the possible shared seeds by $j=1,\ldots,k$, with arbitrary probabilities $\alpha_j$. In the uniform case $k=K$. On paths other than the selected path use the internal pairs as an exact matching. On the selected path, if $P<4k$, use the continuations including the two end edges as an exact matching.

On a longer selected path let $u=2j-1$. Use the continuations from the left center through $R_u$, so the matched edges there end with $L_{u-1}R_u$, interpreting $L_0$ as the center. At the next position use the three vertices

$$
L_u,\quad R_{u+1},\quad L_{u+1}.
$$

Both left vertices send to $R_{u+1}$. That right vertex sends to one of them. With no private randomness always choose $L_{u+1}$. With private randomness choose fairly. Thus the only possible failures at this end are on the left, with one probability-one failure in the first model or two probability-half failures in the second model.

Use the mirror rule from the right center, exchanging the sides. The two end regions do not overlap since $2(u+1)\le4k\le P$. Match the remaining pairs internally. This specifies both procedures everywhere, and every answer stays in the correct component even on failure.

For different seeds the two possibly affected left vertices at the left end have disjoint index sets $\{2j-1,2j\}$. The same holds at the right end. For each individual vertex the failure probability is at most $\alpha=\max_j\alpha_j$ without private coins and at most $\alpha/2$ with them.

The procedures need not identify the selected path far from the centers. Inspect up to $4k$ pairs in each direction on the same path, stopping at a center. This detects all short paths and all relevant neighborhoods of either center, where the arm number is visible. Else the rule is internal pairing on every path. At a center itself the answer always uses port zero. Local inspection can use just the vertex descriptors, without expanding any intermediate bundles. Only the final adjacent answer needs to be written.

For arbitrary equal totals, pair common copies identically. For each group of $d$ excess copies against $d$ copies of the other side, use the port bijection of the regular graph. For each remaining copy use the construction above in the required orientation. This proves the unconditional assertions, including perfect cancellation when $d\mid a-a'$.

## 4. Detecting the obstruction with noisy partners

Assume $d\nmid a-a'$. We explain why randomized access to the rounded bijection forces $\mathsf{BPP}=\mathsf{PSPACE}$. The deterministic counterpart is [Cancellation, §§2 and 6](../ObservationFibers/Cancellation.md). It is important that the argument reads only polynomially many partner values even though it uses a count over the entire finite component.

Use the base blocks $(z,d,0)$ and the clean computation registers of that construction. Write $n=|z|$. For the polynomial-space trit $h(z)$ of its §2, the $d^2$ middle paths indexed by $(i,j)\in(\mathbb Z/d\mathbb Z)^2$ are grouped into components by one of three functions

$$
\pi_0(i,j)=i,\qquad
\pi_1(i,j)=j,\qquad
\pi_2(i,j)=i+\mathbf1_{\{j=0\}}\pmod d .
$$

The actual grouping is by $\pi_{h(z)}$. The interior consists of the left centers and their forward register paths before the middle. Each component has one more left than right vertex in its interior. All interior names have polynomial length in $n$ for fixed $d$. Thus a fixed polynomial $B(n)$ bounds the lengths of their true partners in both directions. The middle positions have bundle cardinalities $1,\ldots,T$ with $T$ growing faster than every polynomial in $n$. All return positions and right centers have size $T$.

For sufficiently large $n$ every pair crossing the boundary of the interior therefore meets the first $B(n)$ positions of a middle path. Enumerate those positions for every middle label and all tags on both sides. They are available without knowing $h(z)$. Put

$$
w_{ij}=\#\{\text{enumerated targets with inverse in the interior}\}
        -\#\{\text{enumerated sources with image in the interior}\}.
$$

Recognizing interior format takes polynomial time. On correct partner answers component preservation makes this sufficient. Counting the source excess gives

$$
\sum_{\pi_{h(z)}(i,j)=r}w_{ij}=a-a'\qquad\text{for all }r .
\tag{4}
$$

An integer matrix cannot satisfy (4) for all three proposed trits. Comparing ordinary and shifted rows makes the first column constant, so that column cannot sum to $a-a'$. Thus any failing trit differs from $h(z)$.

Use §2 to obtain partner answers with error budget divided by the polynomial number of calls. This gives an avoiding trit with any requested inverse-exponential error $2^{-l}$ in polynomial time in $n+l$, taking a default in case of inconsistent counts. All excluded small inputs may use direct simulation. The deterministic version uses exact answers throughout.

For completeness, the trit construction includes queries presenting three candidate prefixes of equal length for the concatenation of two configurations at specified binary times of a fixed polynomial-space complete computation. The trit gives the index of the correct prefix if present. Extend surviving prefixes by both bits, starting with the empty prefix, and whenever more than two candidates remain delete the avoided one among any three. With accurate answers the true prefix is never deleted. This gives a two-element list or a singleton containing the actual concatenation. To solve a computation interval from a known left configuration, ask for the midpoint and final configurations together. If the midpoint is unambiguous recurse on the second half. Otherwise recurse on the first half, obtaining the midpoint which identifies the correct pair. For a unit interval simply take one step. The configuration clock is exponential with polynomial bit length, so there are polynomially many adaptive calls in total. Fresh coins with a union bound over these calls give a bounded-error decision. This is the two-candidate case of the list principle used in [Phase, §1](../ObservationFibers/Phase.md).

This proves the bounded-error implication, since bounded-error polynomial time is contained in polynomial space by counting random tapes. A deterministic inverse pair gives the deterministic collapse by the same argument. In particular perfect success under a bounded clock allows fixing the seed and tapes by §2.

## 5. Attainment above the threshold and expected time

There is a particular exact pairing with polynomial-time local steps once one knows whether a path is the selected one. Match along all the continuations on that path, including both end edges, and internally on every other path. This defines the same pairing from either end since the arm registers are restored. Deciding selection takes polynomial space by recovering the initial arm with the inverse register program and a binary position counter, as in [Cancellation, §§3–6](../ObservationFibers/Cancellation.md). A tagged port or identity pairing needs no path selection test.

If $\mathsf P=\mathsf{PSPACE}$ this gives deterministic exact partners. If $\mathsf{BPP}=\mathsf{PSPACE}$, decide selection with error at most $\eta$ by private coins and amplification. An erroneous selection still uses an adjacent vertex. The true forward and reverse decisions are both correct with probability at least $(1-\eta)^2$ by independence, which suffices for every fixed $p<1$.

If $\mathsf{ZPP}=\mathsf{PSPACE}$, use expected polynomial time for an exact selection decision and hence for both partners. Conversely assume perfect success and expected polynomial clocks. Fix one heaviest seed. Conditioning on it increases the expectation by at most $1/\alpha$. By (2)–(3) the true partner is then returned almost surely by both procedures, even under a one-direction requirement. The length of each fixed answer is bounded by its expected running time. Thus the polynomial cutoff in §4 still works. Run its polynomially many partner calls to completion with fresh coins. Their expected total time is polynomial and the avoided trit is correct almost surely. The subsequent two-candidate recursion uses polynomially many queries of polynomial length with the same guarantee, giving a zero-error expected polynomial-time decision. This proves the expected-time equivalence.

## 6. Shared bits growing with the block

The same fixed sequence also exhibits a quantitative change when the number of shared bits grows. On a block $(z,d,k)$ with $n=|z|$, allow $b(n)$ shared bits, where $b(n)$ is polynomial-time computable on unary input and $K(n)=2^{b(n)}$ is polynomially bounded in $n$. Use the same public random tape on the round trip, reading the indicated initial segment at each input. The two procedures can read segments of different lengths if one leaves the component, which counts as failure.

For each fixed rational $0<\lambda<1$, in the nondivisible case the following per-input requirements are exact equivalences.

| Coins | Success required on a block of length parameter $n$ | Equivalent condition |
| --- | --- | --- |
| Shared only | $1-(1-\lambda)/K(n)$ | $\mathsf P=\mathsf{PSPACE}$ |
| Shared and private | $1-(1-\lambda)/(2K(n))$ | $\mathsf{BPP}=\mathsf{PSPACE}$ |

At $\lambda=0$ both guarantees are unconditional. Indeed §3 now inspects polynomially many vertex descriptors. Each descriptor has polynomial length in the block parameters even when the corresponding bundle is very large. The true partner remains adjacent. For the lower bounds condition on the first $b(n)$ shared bits all being zero. All correct intermediate outputs stay in the same block, so their reverse calls use exactly those bits. Terms outside the component contribute nothing to (2). Consequently the all-zero public tape gives a deterministic exact pairing in the first row and a conditional independent round trip of probability at least $(1+\lambda)/2$ in the second. The upper bounds follow from §5 with amplification to error at most $(1-\lambda)/(4K(n))$ per decision.

Thus logarithmically many shared bits alone can give inverse-polynomial error of any prescribed power in the block parameter. Reducing this error by a fixed fraction with the *same* supply of shared bits and no private coins would already give the deterministic class equality.

## 7. Majority rigidity even without a quantitative margin

For fixed finite seed laws there is an exact majority matching whenever both directional guarantees are strict. For the complexity consequence in this section assume $d\nmid a-a'$. Require **both** directions to exceed $1-\alpha/2$ pointwise with private coins, allowing the improvement to be arbitrarily small. Then

$$
\mathsf P^{\mathsf{PP}^A}=\mathsf{PSPACE}^A ,
$$

where $\mathsf{PP}^A$ uses strict majority on polynomially many random bits. This is a necessary consequence without the inverse-polynomial margin. The exact equivalences in §1 use fixed probabilities.

To prove it, fix a heaviest seed. In each component §2 applied both ways gives two bijections $\pi,\sigma$ from its sources to its targets with

$$
g_x=G_{\pi(x),x}>1/2,\qquad f_x=F_{x,\sigma(x)}>1/2.
$$

In fact they coincide. If $\sigma(x)=\pi(x')$ with $x'\ne x$, the probability of returning from that target to $x$ is at most $1-g_{x'}$. From every other target in the component the probability is at most $g_x$. Hence

$$
1/2<f_x(1-g_{x'})+(1-f_x)g_x,
\qquad
(1-f_x)(g_x-1/2)>f_x(g_{x'}-1/2).
$$

It follows that $g_x>g_{x'}$. The permutation $\pi^{-1}\sigma$ of a finite set cannot have a nontrivial cycle with this strict decrease. Thus both procedures have the same matching as their strict majority, without any sampling or margin assumption.

Pad outputs to the polynomial clock with a self-delimiting length. Each bit of either exact partner is the majority of that bit of the appropriate random answer. The bit test therefore belongs to $\mathsf{PP}^A$. Deterministic polynomial time with that oracle suffices for all of §4, including its adaptive steps. The converse containment follows by polynomial-space counting of random tapes and sequential simulation of the queries.

All thresholds concern finite names in the observation fibers. They require neither finite-time evaluation of the velocity limits nor a decision of any of the complexity class equalities.
