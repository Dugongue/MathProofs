# A separate expected budget for every hidden input

In [matrix observation games](../EngineInstruments/README.md), replace the path price cap by an expected price cap $B>0$ that must hold **for every parameter and initial state**. Permit stopping at an unbounded time. The [solver](Source.md) returns a randomized finite policy that meets the expected budget exactly as an inequality, together with a rational interval of any requested positive width for the optimum over all admissible policies, including ones without a depth bound. The loss is evaluated on the terminal state.

The proof uses an exact penalty that removes the need to search over penalty multipliers. It pairs different adversaries for risk and spending. It also gives a lower bound from the option of ending the calculation early and granting free future continuation after one more purchase.

## A gap between finite and unbounded stopping

A hidden bit is revealed at each purchase with probability $p>0$. Otherwise the outcome is an erasure leaving the state unchanged. A purchase costs one. The optimal probability of error is

$$V(B)=\tfrac12\max(0,1-pB).$$

Indeed the probability of any revelation is bounded by the expected number of revelations, equal to $p$ times the expected number of purchases by conditioning at each step and summing. Until the first revelation the two inputs induce identical no-revelation histories. The average error under the uniform bit is therefore at least half the probability of no revelation. Conversely with probability $\min(1,pB)$ buy until the bit is revealed, and otherwise guess fairly. This also solves the matrix version below since the successful outcome projects onto the bit and the erasure preserves the state.

At $p=1/2$ and $B=2$ the optimum is zero, but every rule of depth at most $N$ errs with probability at least $2^{-N-1}$ on some input. Even a procedure prepared to make all $N$ purchases can see nothing except erasures. The finite solver below returns the interval $[0,1/512]$ at depth eight with tolerance $1/100$.

```json
{"kind":"expected_budget","loss":[[[1,0],[0,0]],[[0,0],[0,1]]],"tests":[[1,[[[1,[[1,0],[0,0]]]],[[1,[[0,0],[0,1]]]],[[1,[[1,0],[0,1]]]]]]],"budget":2,"epsilon":"1/100","target":"1/20"}
```

Save as case.json and run `python expected.py < case.json` with the [listings](Source.md), [instruments.py](../EngineInstruments/Source.md), [moments.py](../EngineMoments/Source.md), [markov.py](../EngineMarkov/Source.md) and the [base Engine](../EngineArithmetic/Source.md) together. Run `python test_expected.py` for the checks. Tests compare 16 erasure cases with the displayed formula, cover polynomially varying probabilities and two differently priced experiments, and reject altered certificates.

The input follows the matrix game format with positive rational costs, a nonempty test menu and rational positive budget. Terminal loss matrices must lie between zero and the identity at every parameter. The Boolean answer is true when the returned upper bound is at most the target. Otherwise the optimum exceeds target minus tolerance. Inspect the interval for exact threshold conclusions. Arithmetic is rational with integers and fraction strings. The code uses explicit trees, recursion and exact matrix games. Large horizons and many outcomes can exhaust memory or recursion depth.

## Exact penalty

Let $L(\pi)$ be worst expected terminal loss and $C(\pi)$ worst expected price divided by $B$. The two worst inputs may differ. Minimize
$$J(\pi)=L(\pi)+\max(0,C(\pi)-1).$$
If $C>1$, use the policy with probability $1/C$ and stop immediately otherwise. The corrected procedure is feasible. Its loss is at most $1-(1-L)/C$, which is at most $J$. Feasible policies have $J=L$. Therefore the infimum of $J$ equals the desired constrained value, both at any fixed finite depth and for arbitrary stopping. The proof for infinite policies only needs to consider those with finite worst expected price. The correction works just as well for any family of spending constraints normalized to one if immediate stopping consumes nothing in each.

A finite-depth policy has a polynomial effect for loss and another for cost under a common positive denominator as in [the matrix game derivation](../EngineInstruments/Proof.md). Count one unit of depth per test. The cost effect of stopping is zero. At each internal node propagate child cost effects as for loss and add the current price divided by $B$ times the identity with the appropriate denominator. Linearity and spectral decomposition reduce both worst cases to pure starting states. For a feasible unbounded policy the same conclusion follows by summing the nonnegative expected losses and prices over finite histories. Positive minimum price ensures almost sure stopping.

## A paired game at depth N

One adversarial row is a pair $(x,y)$ of parameter-state inputs. Its payoff against a tree is the expected loss at $x$ plus expected normalized cost at $y$ minus one. The second component can instead be absent, contributing zero including no subtraction. Maximizing over pairs gives exactly $J$. Any finite prior on pairs supplies two marginals, one for terminal loss and one of mass at most one for cost.

Against such a prior keep unnormalized state matrices tagged by marginal and parameter. The stopping value uses only the loss marginal. Each purchase incurs its normalized price times the total current mass of the cost marginal. Then solve the outcome subproblems using both updated marginals. The total mass of the initial cost marginal is subtracted once from the final value. Induction gives the exact Bayes optimum against that prior. The observer never learns which pair or marginal was used in this evaluation. Only the common outcome history may guide decisions.

The search solves a restricted finite game on a product of row lists and a subset of policy trees. The [finite simplex calculation](../EngineInstruments/Proof.md) gives probabilities and value $v$. Add any strictly improving tree found by the Bayes recursion and repeat. Once there is none, $v$ bounds the optimum at depth $N$ from below.

For the current tree mixture let $l$ be the maximum loss on the first row list and $c$ the maximum normalized cost on the second, floored at one. Then $v=l+c-1$ since the restricted rows form a product including an absent second component. Set $\delta=\varepsilon/4$. Look separately for an input violating $l+\delta$ or $c+\delta$ using the uniform matrix sign test. Add any witnesses and repeat. Every new row component is separated by more than $\delta$ from all earlier components of that type on some tree, since it is separated on their current mixture. The finite family of trees has bounded cost and loss at this depth. Packing in the space of their payoff vectors and finiteness of the tree family guarantee termination.

Without witnesses use the certified upper bounds $l'\le l+\delta$ and $c'\le c+\delta$, clipping loss at one. Apply the immediate-stop correction with factor $1/c'$. The returned cost is at most one after normalization, and the upper loss bound is at most $l'+c'-1\le v+\varepsilon/2$.

## Lower bounds valid at infinite depth

Write $m>0$ for the least normalized test price. The probability of making more than $N$ purchases under any feasible policy is at most $1/((N+1)m)$ at each input, by the expectation constraint. Truncating after $N$ purchases with an arbitrary declaration preserves feasibility and increases risk by at most this quantity. Hence the prior's finite-depth Bayes value minus $1/((N+1)m)$ lower bounds the unrestricted optimum.

A second lower bound uses the same prior. At depth $N$, grant the option to pay the cheapest next test and eliminate all future losses and charges. This relaxes every continuation of positive length since all future contributions before subtracting the fixed initial cost mass are nonnegative. Backward induction therefore gives a lower bound against any randomized unbounded procedure. For feasible procedures the prior's average payoff is at most worst-case risk, as the expected cost penalty is nonpositive on every row.

Use the larger of these bounds and zero. Doubling $N$ until the interval is short enough terminates mathematically, since the first bound leaves width at most $\varepsilon/2+1/((N+1)m)$. The verifier checks the actual mixture against both uniform inequalities and recomputes both lower bounds from the supplied prior, independently of the restricted games. The tests and proof do not imply tractable worst-case complexity.
