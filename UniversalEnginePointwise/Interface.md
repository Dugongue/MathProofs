# Interface and trust boundary

The new launcher extended.py uses the same portfolio, aliases, prices, probe, rate, solve and verify functions as engine.py. Calls to extended.register() install the six keys in the current process. Importing extended performs registration once. The audit module produces sample inputs by name. Operations on an individual atom through engine.solve return a transcript bound to its canonical JSON digest. A guaranteed rating promises a decision of the **input question**, which may be false.

| Kind and example name | Meaning of true | Evidence |
|---|---|---|
| affine_cover, cover | Every vector satisfying the premises satisfies some goal | Exact contradiction weights on simultaneous failure. A false answer gives a rational counterexample. Check the separate premise certificate for vacuity. |
| failure_tree, tree | All allowed actions expand one common positive weight strictly faster than the specified rate | A rational weight per state. A negative answer includes action multipliers supporting a sparse example. |
| signed_bound, signed | The replayed joint lower bound, rounded using parity, reaches the requested integer | Seven integer moments recomputed from the full case. A false answer only says the bound fell short. |
| mean_bound, mean | The minimum capped mean is at least the threshold, or the maximum is at most it when maximize is true | Feasible allocation and matching dual price |
| failure_rank, rank | An explicit binary matrix has a zero column, equivalently the associated tensor has rank equal to its third flattening rank | Column index or one nonzero row index per column |
| menu_growth, menu | There is linear growth of the allowed first summands on the specified ray | An accepted arithmetic progression inside an expanding cell or a bounded list of forms and infinitely many misses |

## Input conventions

All examples are available with python -B audit.py followed by the example name. Numeric coefficients in rational problems use integers or rational strings, including finite decimals. Floating-point input is excluded. Use exact integer JSON numbers for integer-only fields.

* **affine_cover** takes variables, given and goals. A row is a three-element list of a coefficient dictionary, comparison and right side. Premises allow < and <=. Goals allow > and >=. Coordinates are shared by name within a single task. Include the target, interval, normalization, cutoff and weights in the identity of a symbol whenever they vary. Symbol equality in this generic input is an assumption. The finite signed interface separately enforces case identity.
* **failure_tree** takes base, rho and actions. Entry i of actions lists choices for state i. Each choice lists the states of distinct bad children. Repeated states are allowed. An empty choice differs from no choices. See [the transfer proof](Propagation.md).
* **signed_bound** takes case and minimum. The case array lists the even target, two closed endpoints, four integer thresholds y, z, t, u and an increasing list of composite factor counts to remove. See [the signed calculation](Signed.md).
* **mean_bound** takes atoms, mass, maximize and threshold. Each atom gives name, capacity and score in that order. For interval scores use the [additional functions](Concentration.md).
* **failure_rank** takes a nonempty rectangular binary matrix. This is the designated family only. General integral tensor rank is not recognized.
* **menu_growth** takes an even nonnegative offset and a rule using variables n and p. Use the engine arithmetic Boolean syntax with integer linear comparisons or fixed congruences. Examples include ["=",{"p":2,"n":-1},0] and ["mod",{"p":1},1,6]. The modulus is last. The implicit range is from 2 through n minus 2. [The proof](Menus.md) defines the stride of the ray.

## Combining the modules

Run these blocks in order in one Python session.

~~~python
import audit, engine, extended, propagation
from alternatives import Alternative
t = audit.examples()["cover"]
r = engine.solve(t)
assert engine.verify(t, r) and not r["answer"]
atom = r["evidence"]["test"]
point = Alternative(t, "point")
terms = point.encode(atom["certificate"])
assert point.decode(terms[::-1]) == atom["certificate"]
~~~

The example normalizes two signs to $x=2A/M$ and $y=B/M$ in the same parameter row. A sufficient test in the preceding signed analysis is $y-x>-0.732$. The alternative $j\ge0.606346$ concerns the fourth-root mean for a central interval at the same target. Each suffices separately under the respective analytic inputs for sufficiently large targets. The counterexample returned by the engine is a possible assignment in the specified inequalities. It supplies no integer lacking prime pairs.

~~~python
offers = audit.run()["hypothetical"]["offers"]
choice = propagation.frontier(t, offers)
assert propagation.verify_frontier(t, offers, choice)
assert choice["selected"] == [0, 1]
stronger = dict(t, given=t["given"] + [r for i in choice["selected"] for r in offers[i][1]])
closed = engine.solve(stronger)
assert engine.verify(stronger, closed) and closed["answer"]
e = closed["evidence"]["test"]
assert "point" in e["premises"]
dual = Alternative(stronger, "dual")
assert "dual" in dual.decode(dual.encode(e["certificate"]))
~~~

The offer list is hypothetical. Prices 2 and 2 buy $x\le0.4$ and $y\ge-0.3$. Together they suffice. The cheaper inconsistent offer $j\le0.35$ is excluded, and the sufficient $j\ge0.607$ alone costs 7. This is a reproducible example of the selection algorithm. Neither the prices nor the availability of these pointwise bounds is a mathematical result.

The affine and branching verifiers check the arithmetic directly. The menu verifier recomputes the cell decomposition. The signed verifier recomputes the finite moments. The concentration verifier checks a matching dual bound. The tensor decoder checks all entries. The SHA-256 digest binds a transcript to a question and cannot establish that the question faithfully models an external conjecture. A rate or probe of the unsupported all-even question remains unresolved without a proof bridge. Complexity can be exponential or worse. In particular the original portfolio limit of twelve distinct questions remains in place.
