# An entropy formula for simultaneous avoidance of specified tuples

Consider the local rounding problem of [Endpoint.md](Endpoint.md). Each site receives a law and must choose a letter of positive probability using only that law. Each test $e$ specifies a nonempty set $I_e$ of distinct sites, one letter $a_{ei}$ at each of them, and a positive price $w_e$. The unique forbidden output is that specified tuple. The cost against independent inputs is

$$
F_e(p)=w_e\prod_{i\in I_e}p_i(a_{ei}).
$$

Require avoidance of the tuple whenever $F_e(p)\le t$. All alphabets and lists are finite and at least one test is present.

## Exact threshold

For a law $\pi$ on the tests, let $m_i=\sum_{e:i\in I_e}\pi_e$. When $m_i>0$, write $P_i$ for the conditional distribution of the specified letter at $i$ under $\pi$, given that the test involves $i$. With natural logarithms and zero contribution at $m_i=0$, the supremal feasible threshold $\Gamma$ satisfies

$$
\boxed{
\log\Gamma
=\max_{p}\min_e\log F_e(p)
=\min_\pi\left(\sum_e\pi_e\log w_e-\sum_i m_i H(P_i)\right).
}
$$

Only one law $p_i$ per site is needed in this formula. Choose a maximizing tuple $p$ in the relative interior of the convex set of maximizers. At the endpoint $t=\Gamma$, feasibility is equivalent to the following finite condition. One can select a letter in each $\mathrm{supp}(p_i)$ so that none of the tests satisfying $F_e(p)=\Gamma$ is matched.

The strict input convention requiring avoidance only when $F_e<t$ always admits the endpoint.

## Proof of the rounding statements

Let $\gamma=\max_p\min_e F_e(p)$. Compactness gives a maximizing tuple and uniform laws show $\gamma>0$. The full-face centers in [Endpoint.md](Endpoint.md) imply that any feasible rules at level $t$ give a tuple with all $F_e\ge t$. Thus $t\le\gamma$.

For the converse choose a maximizing tuple $p$. Each tested letter has positive probability. At site $i$ with input law $q_i$, if any letter of zero $p_i$ mass has positive $q_i$ mass, choose such a letter. It is never tested there. Otherwise choose a maximizer of $q_i(a)/p_i(a)$ over the positive support of $p_i$. The maximum is at least one, and equality occurs only at $q_i=p_i$. Every matched tuple therefore costs at least $\gamma$. This proves the supremum and the strict input convention.

At $t=\gamma$ a matched tuple of cost at most $t$ can arise for these rules only on a tight test, and only when all participating inputs equal their maximizing laws. At those exact inputs choose the letters in the stated finite condition. This proves sufficiency.

For necessity note that the maximizing set is the intersection of the constraints $F_e\ge\gamma$ and is convex by log concavity. At a relative interior point a tight test is tight everywhere on that set. In fact a concave function bounded below cannot attain that lower bound at a relative interior point and be strictly greater somewhere else, by extending the segment beyond the interior point. Apply this to $\log F_e$. A zero coordinate at the relative interior point likewise vanishes everywhere.

Given any feasible rules at the endpoint, use their full-face centers $p'$ and center outputs as in [Endpoint.md](Endpoint.md). Then $p'$ belongs to the maximizing set. Its chosen letters lie in the support of the relative interior point, and the rules must avoid every test tight at that point since all those tests are tight at $p'$ too. This proves the criterion.

## Proof of the entropy identity

For fixed $\pi$, maximizing $\sum_e\pi_e\log F_e(p)$ separates across sites. The variable part at an active site is

$$
m_i\sum_a P_i(a)\log p_i(a)\le -m_i H(P_i),
$$

with equality at $p_i=P_i$ by the information inequality. Since a minimum is at most any weighted average, this proves one direction.

For a direct converse let $V$ consist of all finite real vectors $v$ for which there are laws with $v_e\le\log F_e(p)$ for all $e$. This set is convex by log concavity, and closed by compactness of the laws and the equivalent inequalities $\exp v_e\le F_e(p)$. It is downward closed. The constant vector $\log\gamma$ belongs to its boundary since no strictly larger constant is feasible. A supporting linear functional there has nonnegative coefficients when oriented to have its maximum on $V$ at that point, by downward closure. Normalize these coefficients to a law $\pi$. Thus the supremum of its weighted log cost is exactly $\log\gamma$. The separated entropy expression is that supremum even when some desired laws have zero entries, by approximating them with strictly positive laws. This proves equality.

For an optimizing $\pi$, every maximizing $p$ agrees with $P_i$ on sites of positive $m_i$, and every test in the support of $\pi$ is tight. These conclusions follow from equality in both preceding estimates.

## A fixed endpoint already detects satisfiability

For Boolean sites and unit prices, every test of arity three has cost $1/8$ at uniform inputs. Avoidance at that threshold therefore requires a Boolean assignment avoiding all specified triples. Conversely choose a satisfying assignment to break ties at uniform laws and otherwise choose a most likely bit. Any matched triple of cost at most $1/8$ would need three ties, contradicting the assignment. Thus feasibility at $1/8$ is exactly satisfiability of the corresponding three-literal clauses on distinct variables.

If desired one may force the supremum to be exactly $1/8$ by including, on three fresh sites, both the all-zero and the all-one forbidden triples. They admit a common avoiding assignment. Uniform laws give the lower bound. The law assigning half its mass to each of those two tests gives $3\log 2$ in the entropy sum, proving the matching upper bound. This separates the numerical threshold from whether it is attained under the non-strict input convention.
