# From assignment prices to a complete EFX allocation

EFX requires every observer to value her own bundle at least as much as every other bundle after **any** single good is removed. This includes deleting a good worth zero. The market route trades off the value of each exceptional lot against a count of ordinary goods, then converts those counts into bundles.

## Use

~~~python
import market

values = [
    [1002, 1001, 1002, 1001, 1001, 12790],
    [1001, 1002, 1001, 1001, 1000, 2910],
    [1001, 1001, 1001, 1000, 1002, 13770],
]
answer = market.solve(values, special=[5])
assert market.verify(values, answer)
assert answer["bundles"] == [[0, 2], [1, 3, 4], [5]]
~~~

Rows represent agents, columns represent distinct goods and entries are nonnegative integers. The sorted list of exceptional columns uses zero-based indices. Each exceptional good starts in its own lot, padding with empty lots to the number of agents. When there are more exceptional goods than agents, the last lot collects the excess. Use `solve_lots(values, lots)` to specify disjoint lots directly. Empty lots may be omitted. Both entry points accept `limit=100000` as a keyword argument.

On success `status` is `sat` and `bundles` lists goods by agent in row order. The market branches report initial matching, quotas, eligible labels, reserve size and exchange count. Only the allocation certifies the answer. The verifier checks the partition and compares own utility with every nonempty bundle's total minus its cheapest good in the observer's **original** row. This is the largest remaining value over all single deletions.

Malformed inputs raise `ValueError`. A depleted budget, an unavailable normalization or a failed final check returns `unknown` with a reason. This route never infers impossibility. It tries candidates even outside the sufficient conditions below.

## Coverage with sufficient budget

For $n\ge2$ agents let $r\ge1$ goods be ordinary. Write $\ell_i,M_i,\mu_i$ for their minimum, maximum and mean value to agent $i$, $\Delta_i=M_i-\ell_i$ and $H=2^{n-1}-1$. Assume $\ell_i>0$ and

$$
n(3n+4H)\Delta_i\le\ell_i
$$

in every row. The construction covers each of the following cases.

* Every exceptional good is worth at least $M_i$ to every observer $i$. Each exceptional lot is a singleton or empty. Larger lots also work when all ineligible lots are singletons. A sufficient condition on each larger lot is that its value to every $i$ is at most $\lfloor r/n\rfloor\mu_i$.
* One exceptional good has arbitrary values, including zeros.
* There are $h<n$ exceptional singletons. Each is worth at least $M_i$ to every $i$, or at least $2\mu_i$ to at least $h+1$ agents.

For at most $n$ exceptional singletons worth at least the ordinary minima, the weaker spread condition $3n^2\Delta_i\le\ell_i$ suffices if the reserve selected on the original rows is weakly cheapest for everyone. This includes an empty reserve. With no exceptions the draft covers $M_i\le2\ell_i$. For at most $n$ goods distinct singletons work without value restrictions.

## Reusable steps

**Assignment.** `assignment_prices(bids)` takes an $n$ by $h$ nonnegative rational matrix with $h\le n$. It returns an agent-to-lot bijection $a$ including dummy lots and prices $p$ with minimum zero. The rectangular Hungarian algorithm minimizes negative bids. Negating its dual variables gives prices and utilities whose sums dominate every bid, with equality on matched pairs. Unmatched agents have zero dual variable and receive zero-price dummy lots. Hence

$$
w_{i,a(i)}-p_{a(i)}\ge w_{ij}-p_j .
$$

Here $w_{ij}$ is the value of lot $j$ divided by $\mu_i$. With one nonempty lot its price equals the largest bid.

**Supply.** `integer_quotas(prices, supply)` rotates the fractional parts of $-p_j$ to put a gap of length at least $1/n$ just before zero. It keeps offset zero if already feasible. A binary search then takes the greatest integer shift giving a level $\lambda$ with

$$
q_j=\max(0,\lfloor\lambda-p_j\rfloor),\qquad \sum_jq_j\le r .
$$

Every fractional part lies in $[0,1-1/n]$. The next shift adds one unit per eligible lot, where eligibility means $p_j\le\lambda$. Thus the reserve size $t=r-\sum_jq_j$ is strictly below the number $L$ of eligible lots. A nonsingleton meeting the value bound above is eligible since its owner's bid bounds its price and $\lambda\ge\lfloor r/n\rfloor$.

**Balanced rounding.** `balanced_partition(values, goods, quotas)` gives each bin its exact quota. Its value in each row differs from quota times mean by at most $n$ times the row's range over the supplied goods. The route sets aside $t$ ordinary goods of least total value across agents and applies this primitive to the remaining ordinary goods. Whenever a common bottom set of size $t$ exists, sorting by total finds one since ties across its boundary force equality in every row.

Consecutive and interleaved assignments are accepted only after checking the bound. Otherwise start each entry of bin $j$ at $q_j$ divided by the number of goods. Freeze integral entries. Preserve good totals and bin sizes throughout. Preserve each bin's value in every row until it has at most $2n+1$ fractional entries. At that point an integral final selection of $k$ out of $s$ fractional entries moves at most $\min(k,s-k)\le n$ units of mass.

For each good, pair its first fractional bin with each other fractional bin and eliminate the remaining equations over the rationals. A nonzero direction always exists. With $F>0$ fractional entries in $C$ columns, $A$ bins still preserving values and $B$ other fractional bins, rank is at most $C+(n+1)A+B-1$. But $2C\le F$ and $2(n+1)A+2B\le F$ since fractional rows and columns have integral residual sums. Moving to a boundary freezes at least one more entry.

## From quotas to EFX

Call each lot with its allotted ordinary goods a base. Ineligible bases stay fixed. If $t>0$, make $L-t$ commitments among eligible owners. With $u$ commitments left, let $K=2^{u-1}$. Each remaining owner points to the owner of a base she likes best after up to $K$ hypothetical exchanges with other remaining bases or the reserve. Compare cheapest inside goods to best outside goods in order, stopping when no strict gain remains. Follow pointers until a cycle appears, rotate it and commit one participant. Only she makes her exchanges, returning displaced goods to the corresponding origins. At the end give each remaining owner one reserve good.

Later exchanges and a final bonus can introduce at most $K$ new ordinary goods into any eventual bonus base. For comparison after deleting one ordinary good, undo the committing agent's own exchanges into that base by substituting back the corresponding incoming goods now locked in her bundle. This only increases its value to her. The result was one of her hypothetical options. Deleting an exceptional good instead removes at least as much under the ordinary-maximum assumption.

For other comparisons, the price inequality bounds initial envy toward any eligible label by $(1-1/n)\mu_i$ for eligible observers and $-\mu_i/n$ for others, plus at most $(3n-1)\Delta_i$ for rounding and the reserve's effect on the mean. A labeled base can gain at most $H\Delta_i$. A provisional owner can lose at most $2H\Delta_i$ since a rotation forgoes at most $K\Delta_i$ of hypothetical improvements and actual exchanges can cost another $K\Delta_i$. Thus before bonuses the bounds are at most $\ell_i-\Delta_i$ and $-\Delta_i$, respectively. A deletion costs at least $\ell_i$. A bonus followed by deletion adds at most $\Delta_i$, and a bonus recipient gains at least $\ell_i$. This covers all remaining comparisons.

For a common bottom reserve, use the same cycles with zero exchanges. No one loses provisional value and each committing agent weakly prefers her choice to every remaining base. A bonus followed by deletion cannot increase a base's value. The initial envy bounds with the weaker spread condition now suffice.

## Low bids

The market may raise exceptional values below $M_i$ to $M_i$ in its working rows. When all exceptional values reach ordinary minima it first tries the original rows. For a contested good needing a raise, some high bidder gets an empty lot. This forces the good's price to be at least two. For one exceptional good with some value exceeding $2\ell_i$, its price exceeds $3/2$ and every raised normalized bid. Between $3/2$ and two, offset zero is feasible. In both cases an eligible raised lot receives at least two fewer ordinary goods than an empty lot.

Under these conditions no agent can hold a good raised in her own row. For an ineligible lot this follows from its price. For an eligible lot compare the observer's initial match to an empty lot and then to the raised lot. Her predicted advantage over the latter is at least $\mu_i/n-\Delta_i$. Rounding, reserve removal and later exchanges leave at least $\mu_i/n-(3n+3H)\Delta_i>0$ of that advantage before bonuses. Restoring original values therefore preserves EFX.

When the sole exceptional good is worth at most $2\ell_i$ in every row, draft in full rounds followed by extra turns for the last agents in order. An agent valuing it at least at her ordinary maximum goes first and takes it. Otherwise everyone picks favorites, forcing this good if still present on the first extra turn or, without extra turns, the first turn of the final round. Earlier picks cover later ones. A surviving first pick can be covered by two unused ordinary picks. When the forced final-round good and a first pick both survive, three unused ordinary picks suffice since $3\ell_i\ge2M_i$.

## Cost and limits

With $m$ goods and $h$ nonempty lots, assignment takes $O(nh^2)$ arithmetic operations and quota search takes $O(n\log(n+r+1))$. A commitment walk visits at most $n$ owners and sorts at most $m$ goods per owner, with $O(n^2m\log(m+1))$ work over all walks when $m>n$. The exponential allowance is capped by available goods. The rounding fallback takes at most $nr$ boundary steps, each a sparse elimination with at most $nr$ variables and $n(n+1)$ remaining equations. Exact rational arithmetic can be expensive.

The solver charges $n(m+1)$ initially, $nh^2$ per assignment, $n$ times the sum of pool size and bin count per balancing attempt, and pool and label sizes per commitment and preference scan. Fractional rounding additionally charges initial and scanned entries, valuation coefficients and sparse elimination updates. The limit measures work units, excluding input checks and final verification. It does not bound time, integer bit lengths or memory. Standalone primitives are unmetered. Run the tests with `python -B -m unittest test_market`.
