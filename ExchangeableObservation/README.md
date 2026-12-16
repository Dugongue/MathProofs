# Exact finite block success with interleaved measurements

Use the [repeated observation model](../ObservationBlockRate/README.md) with $n$ copies of a fixed finite task, a shared worst-case cost cap $B$, and at most $E$ wrong answers allowed. The observer randomizes privately. A deterministic decision at the next step can depend on every previous measurement, even those on other copies. Every hidden sequence is possible.

**Theorem.** For a fixed finite task, the exact optimal worst-case success probability is the value of a rational linear program of size polynomial in $n$. This includes zero-cost observations. A least favorable distribution on world histograms and a mixture of symmetrized deterministic policies certify the value. The [implementation](Source.md) uses best responses and restricted matrix games. Its finite convergence does not require a polynomial bound on the number of pivots or best responses.

## Exchangeability

Let $m$ be the number of worlds. Randomly permuting the coordinate labels before applying a strategy and undoing the permutation on replies preserves admissibility and cannot decrease the minimum success probability. Such a strategy has a success probability depending only on the histogram $h=(h_1,\ldots,h_m)$ of the input sequence. Thus we may play against a distribution $\pi$ on histograms, conditional on which all
$$
N_h=\frac{n!}{\prod_i h_i!}
$$
ordered sequences are equally likely. Conversely every deterministic policy, symmetrized in this fashion, has as its histogram payoffs the fractions of each class it solves. This reduces the minimax game without requiring independent worlds.

After any particular transcript, the possible ordered inputs form a rectangle $S_1\times\cdots\times S_n$ of nonempty world subsets. At one coordinate the order of earlier tests imposes no additional constraint. Restrict the original distribution to this rectangle **without renormalizing**. By symmetry the optimal remaining mass of successful inputs depends only on the multiset of cells $S_i$ and the residual budget. This remains true even if distinct histories lead to the same multiset. Each history corresponds to a single labeled rectangle, and all such rectangles are related by permutations. Child masses must be added, not averaged.

## Terminal vectors and split transitions

For a proposed tuple of answers $a_i$ define the polynomial
$$
\prod_{i=1}^n\left(\sum_{x\in S_i}z_x y^{e(x,a_i)}\right),
$$
where $e$ is the error bit. Sum its coefficients at $z^h y^j$ over $0\le j\le E$ and divide by $N_h$. This gives a terminal row $r_h$ measuring successful mass inside the rectangle relative to the entire histogram class. Within each group of equal cells only the answer multiplicities matter. These tuples can therefore be enumerated by weak compositions. Terms above the error cap can be discarded during multiplication.

A question chooses a cell and replaces one occurrence by either its negative or positive subcell, paying the same price in both successors. Skip questions constant on the chosen cell. This is harmless even when they cost zero. Every remaining split strictly decreases $\sum_i (|S_i|-1)$ on each branch. This proves acyclicity. For fixed $\pi$ take the maximum of all terminal dot products $\pi\cdot r$ and all sums of the two optimal successor masses. Induction gives the optimal Bayes value, and the choices give a concrete deterministic policy by keeping the cells sorted and breaking ties by coordinate label.

## A polynomial size linear program

Give each reachable state $s$ a variable $V_s$, impose the probability simplex constraints on $\pi$, and minimize $V_{\rm root}$ subject to
$$
V_s\ge\pi\cdot r\quad\text{for every terminal row at }s,\qquad
V_s\ge V_{s_0}+V_{s_1}\quad\text{for every split at }s .
$$
Induction gives the Bellman solution as the least feasible vector at fixed prior. The minimum over priors is the original minimax value by finite matrix duality. For example, separating the convex hull of the symmetrized payoff rows from the open orthant strictly above the optimal guarantee produces a nonnegative separating normal, which normalizes to an optimal prior.

There are at most $2^m-1$ cell types. Counts summing to $n$ therefore have polynomially many possibilities for fixed $m$. There are at most $n(m-1)$ splits on a branch, so one may cap the budget at that number times the largest price, using zero for an empty menu. There are polynomially many answer multiplicities at each state, and polynomially many histogram and error indices. Coefficients of the generating products count at most $m^n$ inputs. This proves the polynomial encoding claim, with potentially large exponents depending on the fixed task. The cap may also be stored by the counts of earlier question types if prices are large.

## How the certificates work

Start with a deterministic best response to the uniform histogram prior. On the resulting restricted row set solve the exact rational matrix game with the [matrix-game routine](../EngineInstruments/Source.md). Add a best response to its minimizing prior whenever it improves the restricted value. Such a row is new. There are finitely many payoff vectors, so this stops. The minimizing prior bounds every policy from above at termination. The maximizing mixture guarantees the same number at each histogram and hence on every ordered input after a random permutation.

The code records each deterministic row by the prior that generated it, with deterministic tie breaking. The verifier recomputes each response and verifies both inequalities without replaying matrix pivots. The tests compare with full ordered-input optimization for two copies of three-world tasks, exact binary probabilities and a zero-price example. This is a written proof with executable checks.
