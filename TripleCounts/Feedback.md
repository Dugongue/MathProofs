# Simultaneous constraints on isomorphism counts

We allow a system of comparisons in which the number of witnesses at one coordinate changes the questions asked at other coordinates, including in a cycle. The conclusion concerns one restricted-count verifier for the whole system.

## 1. The rule for updating the counts

Specify a polynomial number of positive binary integers $N_i$. At coordinate $i$ take
$$
L_i=\{\bot\}\cup\{d>0:d\mid N_i\}
$$
with bottom $\bot$ denoted by zero, and divisibility on the positive part. Write $L=\prod_i L_i$. This is a finite lattice with top $(N_i)_i$. A polynomial-time rule, on a proposed $a\in L$, produces a polynomial list of comparisons as in [Orders](Orders.md), including the geometric transfers of §5 there. Write $x(a)$ for the vector of their actual witness counts.

From these counts the update gives
$$
F(a)=G(a,x(a))\in L.
$$
Require that for fixed $a$ the polynomial-time function $G(a,-)$ be increasing on the full product of the report domains of the comparisons at $a$, and always take values in $L$. In addition assume the **actual** map $F$ is increasing on $L$. The lists of questions and their ambient groups may be different at different $a$. No comparison of individual entries of two different lists is required. Finally fix an increasing polynomial-time predicate $B$ on $L$.

**Theorem.** The test $B(a^*)$ at the greatest fixed point $a^*$ of $F$ belongs to every $\mathrm{RC}_T$ satisfying the printing condition in [Targets](../IsomorphismAndRestrictedCounts/Targets.md). This includes $\mathrm{EP}\cap\mathrm{MNP}$ with prime exponents permitted for the Mersenne counts. The entire vector $a^*$ with its factorizations is recoverable by one polynomial batch of nonadaptive membership queries to a single such language.

The theorem is for uniform families satisfying the stated conditions. If monotonicity is supplied as a promise the conclusions apply on that promise. The construction need not recognize monotonicity of an arbitrary description.

## 2. A unique best proposal

Starting at the top, successive images form a decreasing chain. Each strict decrease lowers
$$
R(a)=\sum_{i:a_i>0}(1+\lfloor\log_2 a_i\rfloor)
$$
by at least one, so the chain stabilizes at a fixed point. If $a\preceq F(a)$ then $a$ lies below each member of the chain, by induction using monotonicity. Thus its limit $a^*$ is simultaneously the greatest fixed point and the greatest proposal satisfying $a\preceq F(a)$.

Guess $a$ in its canonical polynomial-length encoding. Require
$$
B(a)=1,\qquad a\preceq G(a,x(a)).
$$
At fixed $a$ these are increasing tests of the actual counts. By [Orders, §§2–3](Orders.md) the eligibility predicate has polynomially many unsigned rows with computable highest mass and signed selectors supported on eligibility. If any proposal qualifies, $a^*$ qualifies by monotonicity of $B$. Every other qualifying proposal has strictly smaller $R$. Apply [Choices, §§1–3](Choices.md) with this score and a unique best proposal. In particular no common multiple of the different top masses over all proposals needs to be computed. This proves the count restriction.

For the parallel conclusion take $B$ to test positivity or a specified valuation lower bound of a specified entry, requiring it positive for a valuation. Index primes by position in the ordered factorization of $N_i$. Include queries for bits of those primes independent of $a$. These uses of the ambient factorizations are valid by attaching their unique sorted transcripts to the proposal, verifying them and requiring canonical padding. They do not change uniqueness at the best score. As in [Orders, §4](Orders.md) the resulting polynomial list of answers suffices.

For Boolean coordinates $N_i=1$, the same proof works when each test for an updated bit, given the proposal, merely belongs to $\mathrm{EP}\cap\mathrm{MNP}$. Require the conjunction for the proposed ones. Products of the EP counts and products of the supported unit gaps, using [Intersection](../IsomorphismAndRestrictedCounts/Intersection.md), suffice for eligibility. The first part of Choices now gives the intersection conclusion. It gives no automatic prime-exponent refinement under this weaker hypothesis.

## 3. A cyclic family with actual group orders

At vertex $i$ take two colored graphs on $n_i$ vertices and a collection of prescribed vertex matches. Label each match with an increasing Boolean test on $a$, for example that a given product of positive divisors divides another entry of $a$ which is required nonzero. Release the match when its test succeeds. Use $N_i=n_i!$. The update is the exact number of graph isomorphisms satisfying all remaining matches. Multiple matches with contradictory requirements give zero. Consistent ones can be imposed by matching singleton colors. The family may have directed cycles of release conditions.

If $a\preceq b$ then every witness allowed at $a$ is allowed at $b$. When both cosets are nonempty, translating back by one common witness gives inclusion of their source subgroups. Therefore the positive counts increase under **divisibility**, even though several unrelated prime valuations may change at once. Zero is bottom, so the actual update is increasing. Use the raw count report with the permutation ambient order, which gives the required increasing rule at fixed $a$.

Exactly the same argument works at a tensor vertex with fixed spaces and a collection of extra tensor comparisons or determinant constraints that can be released. Use the product of the general linear orders as $N_i$. To realize these examples with unit triples, use [the graph bijection](../SupportThree/Graphs.md) after rigidly removing colors as in [Symmetries, §5](Symmetries.md), and [the path construction with its lift factor](Fibers.md) for ordinary trilinear tensor queries. The latter simulates the original count by the increasing division rule of Orders. If a report after conversion need not divide the prescribed $N_i$, further replace any positive report $e$ by $\gcd(e,N_i)$ and leave zero unchanged. This increasing map fixes every true count.

For the geometric versions it is the number of isotopy classes in the finite presentation that enters the rules, with the indicated normalization when simulating tensor counts. A typical decision is whether a mutually consistent assignment exists meeting specified lower thresholds, with every positive entry dividing the order permitted by its own released comparisons. The greatest fixed point meets those thresholds exactly when any such assignment does.

The proof uses monotonicity to compare proposals and counts. No unrestricted closure under arbitrary adaptive queries or arbitrary equality tests on hidden orders is asserted.

