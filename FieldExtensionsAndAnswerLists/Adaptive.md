# How many possible answers must an observation strategy retain?

An informal theorem for the finite deterministic observation model. It uses [Blackwell's approachability argument](https://www.cs.cornell.edu/courses/cs683/2007sp/lecnotes/week4.pdf) and finite linear programming. No priority claim.

## A quantitative extension of the common-answer test

Let $X$ be a nonempty finite set of worlds, $A$ a finite answer set, and $G(x)\subseteq A$ the nonempty set of valid answers in world $x$. A finite menu of deterministic questions has finite reply sets and nonnegative prices. A deterministic strategy has to work on every input. Prune impossible branches and queries that are constant on the current set.

Take $n$ copies. All $X^n$ inputs are allowed, queries address one coordinate at a time, and the strategy can interleave coordinates arbitrarily. At each leaf it can give a list of **whole answer tuples**. Every input reaching that leaf must have some valid tuple on the list. The tuple that works may vary with the input. Let $L_n(b)$ be the least worst-case list length with total cost at most $nb$ on every path, $b\ge0$.

For a nonempty residual set $S$ put
$$
 \tau^*(S)=\min\left\{\sum_{a\in A} w_a:
 w_a\ge0,\quad\sum_{a\in G(x)} w_a\ge1\quad(x\in S)\right\},
 \qquad h(S)=\log_2\tau^*(S).
$$
This is the fractional covering number of the worlds by answers. The reciprocal of the covering number is the best probability guaranteed by one random guess without further questions, by normalizing the weights in both directions. The covering number equals one exactly when some answer works throughout $S$. When the required answer is unique, $\tau^*(S)$ is just the number of distinct answers left.

Let $T$ range over single-copy decision trees allowed to stop on any residual set, with no terminal answer required. Write $c_\ell$ for the price of a path and $S_\ell$ for its residual set. Define
$$
 F(\lambda)=\min_T\max_{\ell\in T}\{h(S_\ell)+\lambda c_\ell\},
 \qquad R(b)=\sup_{\lambda\ge0}\{F(\lambda)-\lambda b\}.
$$

**Theorem.** For each fixed finite task and $b\ge0$,
$$
       nR(b)\le \log_2 L_n(b)\le nR(b)+O_b(\sqrt n+\log(n+1)).
$$
In particular, sequential processing, with each new tree chosen using preceding transcripts, achieves the optimal exponential rate even against interleaved strategies. The rate first reaches zero at exactly the ordinary minimum worst-case price of giving one correct answer. If that price is infinite, the rate never reaches zero.

## Why one copy suffices

**Products.** At any leaf the possible inputs form a rectangle $\prod_i S_i$. This remains true after adaptive interleavings because following a fixed branch only intersects each coordinate with conditions on that coordinate. Fractional covering numbers multiply on such rectangles. Multiply optimal one-coordinate weights to get a feasible cover. Conversely the dual maximizes total nonnegative mass on worlds subject to mass at most one on the worlds accepting each given answer. Products of dual weights are dual feasible on the rectangle, proving the reverse bound.

For a rectangle with $N$ points and fractional optimum $t$, an integral list of size at most $\lceil t(1+\ln N)\rceil$ exists. Sample that many answer tuples independently from a normalized optimum. Each point is missed with probability at most $\exp(-\lceil t(1+\ln N)\rceil/t)$. A union bound suffices. Thus the log list size costs at most $O(\log(n+1))$ beyond the sum of the individual $h$ values.

**Lower bound.** Let $F_S(\lambda)$ start the single-copy problem on $S$. We may stop, so $F_S(\lambda)\le h(S)$. Whenever a question of price $c$ is asked, some nonempty child $S'$ satisfies
$$
                  F_{S'}(\lambda)\ge F_S(\lambda)-\lambda c.
$$
Otherwise that question followed by optimal subtrees improves the optimum. Choose such a reply in the addressed coordinate. On one path the sum of final $h$ values is therefore at least $nF(\lambda)-\lambda nb$. Every valid integral list must cover the rectangle. Optimize in $\lambda$.

**Upper bound.** The pruned one-copy trees form a finite set. For any $u,v\ge0$ there is a tree all of whose leaves satisfy
$$
                  u(c_\ell-b)+v(h(S_\ell)-R(b))\le0.
$$
For $v>0$ use an optimizer for $\lambda=u/v$. For $v=0$ ask nothing. Let $C$ bound the Euclidean norm of all vectors $(c_\ell-b,h(S_\ell)-R(b))$ in these trees.

Run the copies sequentially. Keep the sum $z$ of the vectors so far and choose $(u,v)=z_+$, the coordinatewise positive part. For every realized next vector $d$,
$$
 \|(z+d)_+\|^2\le\|z_+\|^2+2z_+\cdot d+\|d\|^2
                   \le\|z_+\|^2+C^2 .
$$
Both excesses are therefore bounded above by $C\sqrt n$ on every prefix of at most $n$ tasks.

For $b>0$, reserve the last $\min(n,\lceil C\sqrt n/b\rceil)$ tasks for no questions. The remaining tasks respect the exact total cap, including on prefixes since prices are nonnegative. The reserve adds at most $O_b(\sqrt n)$ to the sum of the $h$ values above $nR(b)$. Apply the integral list bound. For $b=0$, as $\lambda$ tends to infinity the finite minimum defining $F$ discards every tree with any positive-cost path. Repeat the best zero-cost tree and apply the same list bound.

**Endpoint.** If an exact tree has worst-case price $v_0$, then $F(\lambda)\le\lambda v_0$. Conversely for sufficiently small positive $\lambda$ every inexact tree has a leaf with positive $h$ bounded uniformly away from zero by finiteness. Thus $F(\lambda)=\lambda v_0$ near zero when an exact tree exists. If none exists, $F(0)>0$. This proves the last assertion. $\square$

## Why averaging worst-case costs of fixed trees misses the answer

Take five worlds with distinct correct answers. Two worlds are indistinguishable on every question. One unit-price bit separates those two as a group from the other three. Two more unit-price bits encode the latter three distinctly, with fixed replies on the indistinguishable pair.

No amount of questioning distinguishes the pair, so the exponent is at least one. One binary question leaves at least three worlds in some child, while two questions suffice to leave at most two in each child. A schedule choosing one separate tree per copy in advance therefore needs average worst-case price at least two to reach exponent one. For schedules with average cost bounded strictly below two a positive fraction of copies have a worst leaf of size at least three, and the adversary can realize them simultaneously.

Now use the tree separating the group first, then reading both remaining bits only outside it. Its two possible cost and ambiguity pairs are $(1,1)$ and $(3,0)$. The no-question tree gives $(0,\log_2 5)$. Hence
$$
 F(\lambda)\le\min\{\log_2 5,\max(1+\lambda,3\lambda)\}
                   \le1+\tfrac74\lambda .
$$
For the last inequality use the second term up to $\lambda=4/5$ and the first thereafter. Thus $R(7/4)=1$. The savings come from using earlier transcripts to decide how much to spend later.

## Interpretation

The model has a hard budget, deterministic observations and list coverage with certainty. The product step requires a Cartesian input space, coordinatewise questions and coordinatewise validity. A common hidden parameter or one answer required to work across all coordinates can destroy that step.
