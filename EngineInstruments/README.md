# Randomized minimax observation with a changing state

An adversary chooses a hidden real parameter and a matrix state. An observer buys noisy experiments. Each observed outcome can change the state, so the order and repetition of experiments matter. The observer stops at a terminal action, subject to a worst-case path budget. The goal is to minimize worst-case **expected loss** by randomizing privately.

For rational polynomial input and every rational $\varepsilon>0$, the [solver](Source.md) returns a rational mixture of trees and a rational prior on parameter-state pairs. The prior forces a lower bound on every admissible procedure. The policy gives an upper bound against every adversary. Their gap is at most $\varepsilon$. The [proof](Proof.md) includes termination, a support bound using polynomial degree and matrix size, and a verifier that uses neither simplex pivots nor the solver's search trace.

The scalar case covers noisy experiments about a continuous parameter. Diagonal models cover controlled hidden finite states. General real matrices allow noncommuting quantum measurements and state updates. The implementation reuses the polynomial sign decomposition from [EngineMarkov](../EngineMarkov/Source.md), the determinant coefficients from [EngineMoments](../EngineMoments/Source.md), and the [Engine](../EngineArithmetic/Source.md) as a portfolio interface.

## Three noisy observations

Each observation reveals the correct hidden bit with probability $3/4$. The prior bit is unknown. Each wrong declaration costs one. The first test removes any off-diagonal entries, so even the full matrix model below has this binary interpretation. The optimal error with three observations is $5/32$. A majority rule attains it. The returned tree can stop after two identical replies. With no observations, an equal mixture of declarations gives exact error $1/2$.

```json
{"kind":"instrument_game","loss":[[[1,0],[0,0]],[[0,0],[0,1]]],"tests":[[1,[[[3,[[1,0],[0,0]]],[1,[[0,0],[0,1]]]],[[1,[[1,0],[0,0]]],[3,[[0,0],[0,1]]]]]]],"budget":3,"epsilon":"1/100","target":"5/32"}
```

Save this as case.json and run `python instruments.py < case.json`. Run `python test_instruments.py` for the checks. Extract the listed dependencies into the same directory. Python 3.11 or later suffices.

## Contract

The state is a real positive semidefinite matrix of trace one. The fixed parameter $t$ lies in the closed unit interval. The loss array contains symmetric polynomial matrices, one per terminal action. Their traces against the **current** state are the expected terminal losses. A classical hidden label needed at the end must be retained in the state.

Every test consists of a positive integer price and a nonempty list of outcomes. Each outcome contains terms $[w,K]$ with a nonnegative scalar weight polynomial and a square polynomial matrix. Every polynomial is an integer, rational string or coefficient list in ascending order. The program checks exactly that summing $wK^*K$ over all terms of the test gives $D(t)I$ with $D(t)>0$ everywhere. On an outcome the unnormalized updated state is the sum of $wK\rho K^*/D(t)$ over just its terms. Its trace gives the outcome probability. Divide by this trace to condition on a positive-probability observation. All dimensions are fixed throughout.

A tree is a zero-based terminal index or a pair of test index and ordered child list. Costs add on a path. Every path must fit the nonnegative integral budget. The returned trees array pairs probabilities with trees. Each prior row gives probability, rational parameter and a nonzero vector $v$ representing $vv^*/(v^*v)$.

Calling `instruments.register()` makes the problem kind available to Engine portfolios. The Boolean answer has **gap semantics**. True certifies that the optimum is at most the target. False certifies that it exceeds the target minus $\varepsilon$. Inside the overlap either answer may be certified. For exact threshold decisions inspect the returned bounds directly. The example has equal bounds. The portfolio charge is separate from the internal path budget.

Tests also cover estimation with one Bernoulli sample at constant squared risk $1/16$, an irrational interior maximum, a changing basis, invalid normalizations, altered certificates, 150 random finite games with checked primal and dual inequalities, and 20 matrix examples compared with the quadratic eigenvalue formula. These are executable checks and a mathematical proof.
