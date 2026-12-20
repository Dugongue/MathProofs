# When observations can share a purchase

In the [product model](Observations.md), suppose task $i$ has a local answer relation and finite minimum worst-case query cost $v_i$. A terminal decision selects any $J$ from a prescribed nonempty family of coordinate subsets and gives a valid local answer on every coordinate in $J$. The selection may depend on the transcript.

A finite menu of purchases has positive integer prices $p_a$. Buying $a$ adds $h_{ai}$ nonnegative integer credits to each account $i$, usable later. A local observation debits its own cost. Purchases convey no information.

## Exact price

The minimum worst-case purchase cost is

$$
\min_{J,\ n_a\in\mathbb Z_{\ge0}}
\left\{\sum_a p_a n_a\ \middle|\ \sum_a n_a h_{ai}\ge v_i\quad(i\in J)\right\},
$$

with infinity for no feasible choice. Buy the indicated amounts and run local optimal trees for the upper bound.

For the converse, let $V_i(R)$ be the local optimum on a nonempty residual world set. At a local query costing $c$ some nonempty child has value at least $V_i(R)-c$, since grafting optimal child trees is feasible. Choose such a reply every time. The residual set stays a nonempty product and on the same path in every coordinate

$$
\text{credits spent in }i+V_i(R_i)\ge v_i.
$$

At the leaf the fixed answer for each selected coordinate works on its entire residual set, so its value is zero. Purchases on that path therefore cover the selected demands. This also proves the formula for local programming tasks with the root and cores as the answer. If two coordinates must agree on a root, the local answer hypothesis needs rechecking.

## Synchronous rounds

Suppose queries have unit cost and a round serves at most $k\ge1$ distinct coordinates once each, with no carryover. For a fixed required set $J$ the exact number of rounds is

$$
T=\max\left(\max_{i\in J}v_i,\left\lceil\frac{\sum_{i\in J} v_i}{k}\right\rceil\right).
$$

Use zero for an empty maximum. The path argument gives both lower bounds, even for a strategy choosing $J$ adaptively. If $T>0$, write consecutive blocks of $v_i$ slots for the respective tasks. Assign slots cyclically to $T$ rounds. No block repeats a round and each round receives at most $k$ slots. Run each local tree in chronological order of its assigned rounds, skipping unused slots. Minimize over $J$. If any $r$ tasks suffice, the $r$ smallest values minimize both terms.

## Repeated demand and the fractional limit

Require all tasks and take $m$ independent copies per coordinate sharing its account. The same path argument applied separately to each copy gives demand exactly $m v_i$. Suppose coverage is feasible. Let $L$ be the fractional minimum at demand $v$, allowing real nonnegative multiplicities. A minimizer exists by bounding cost by any feasible cost, making the search region compact. Scaling and rounding each multiplicity upward gives

$$
mL\le \operatorname{price}(m)\le mL+\sum_a p_a.
$$

For three tasks costing one each and unit-price purchases serving any pair, the optimum is $\lceil3m/2\rceil$. The lower bound counts total credits. For each two copies buy each pair once, and for an odd leftover copy buy two pairs. Thus the limiting price per copy is $3/2$ although a single copy costs two.

For a fixed money budget, the set of spend vectors coverable by purchases is a finite down-set. A tree respecting that set path by path need not be financeable online by the same purchases. The dimension formula applies directly to the path constraint and also holds exactly under online financing. Indeed each spanning monomial can be financed by a fixed purchase before its scan, and the path constraint supplies the reverse inclusion. The exact price above uses the separate local answer structure to avoid that distinction.
