# Exact laws of tests on one compact set

Use the [calibration theorem](Calibration.md) and [OpenAI, IV](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/paper.pdf). For a computable well-order $L$ on a decidable subset of the natural numbers let

$$
B=\bigoplus_{n<\omega}0^{(n)},\qquad
J_a=B\oplus\bigoplus_{b<_L a}\operatorname{Jump}(J_b).
$$

A jump is a halting set. A join uses tagged columns with absent columns zero. The degree of $B$ is arithmetic truth. A stage $a$ test is a uniform effective countable union of complements of lower tests. Lower tests are effective Borel tests of supplied finite ranks or tests at stages strictly preceding $a$. This gives Borel rank at most $\omega+\operatorname{otp}(L_{<a})$ in the additive hierarchy. We work with the supplied presentation throughout.

**Theorem.** Under the conditional law on $G$, the possible probabilities at stage $a$ are exactly the reals in the unit interval left computably enumerable relative to $J_a$. The possible laws of disjoint word tests are exactly the uniformly left enumerable semimeasures relative to that oracle. A semimeasure has nonnegative weights of sum at most one. Residual mass gives no word.

**Upper bound.** Effective finite-rank tests have measures computable in finite jumps by IV, Lemmas 9.1 and 17.2, including intersection with $G$ and division by its positive mass. Inductively a finite Boolean combination of lower tests has measure computable in $J_a$. Use inclusion-exclusion to eliminate negative literals in intersections. If the greatest stage present is $b$ expand the positive unions at that stage. The measures of finite partial unions are computable in $J_b$ by induction. Their supremum is computable in the jump of $J_b$, a column of $J_a$. This proves the induction. Taking a supremum at $a$ gives the required left enumeration. The same argument works on launch space. A probability uncomputable in $J_a$ therefore rules out a complementary description at that stage even modulo null sets.

**Realization.** Each halting calculation using $J_a$ has a finite record of answers. Queries concern arithmetic or a jump at an earlier stage. A positive answer about that jump is a union over finite halting records with consistent earlier answers. This is a uniform recursive expansion by descending stages. Well-founded induction proves correctness.

Finite Boolean combinations of lower tests can be used as summands. Distribute conjunctions, expand positive unions of greatest lower stage and combine negative literals there into a single complement. Strictly lower tests can be promoted in either polarity to that greatest stage, by a singleton union for a complement or by retaining their union descriptions. For finite ranks simply raise the finite bound.

A left enumeration of $p$ now gives the cut $F(u)<p$ by strict rational comparisons. For a semimeasure apply IV, Lemma 3.1 relative to $J_a$ to get a prefix-free machine with those word weights. Use the interiors of the corresponding dyadic intervals in $F(u)$. Endpoints have zero conditional probability. Different programs have disjoint interiors. Union over consistent records gives the tests. In both constructions the sets are relatively open on $K$ in the ordinary topology.

Splitting the binary digits of $F(u)$ into disjoint infinite columns by a computable partition gives independent uniform numbers. Choose the terminating convention at dyadics. The cylinder tests have bounded finite rank. Thus countably many uniformly specified laws can be realized independently at different stages. Relative openness is claimed only for the one-stream construction.
