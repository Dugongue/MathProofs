# Shannon capacity, mixed codes and tensor budgets

[ProofAtlas 275](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) asks for a terminating algorithm that takes any nonempty simple graph and positive integer $s$ and returns a rational within $2^{-s}$ of its Shannon capacity. **The unrestricted question remains open here.** We give a computable sufficient budget for a class of graphs, an exact algorithm under a bounded mixed-code hypothesis and obstructions to several general approaches.

## Main results

* [Rational capacities](Arith.md) answers the existence question in [Lavi and Sason, Section 8, item 1](https://www.aimspress.com/aimspress-data/math/2026/1/PDF/math-11-01-111.pdf#page=40). The disjoint union of the Petersen graph and its complement has capacity $13/2$. A second family realizes every rational above $1000d^2$ with denominator $d$ and capacities of every algebraic degree.
* [Explicit budgets and finite optimization](Budget.md) gives a 13-bit sufficient average entropy budget at all precisions for the 20-vertex example. Section 5 takes only the graph, precision and a bound on the lengths of the mixed blocks in a promised certificate.
* [Hierarchical matching](Separation.md) proves the general construction. In the 63-vertex pair's polynomial family with both signs of the exponent difference, average entropy cost stays bounded while the least sufficient average log-rank cost grows on the order of $\log\log(1/\epsilon)$ for log-rate tolerance $\epsilon$.
* [An effective obstruction](Tensor.md) constructs graphs of every sufficiently large order $q$ forcing at least $(1/3-o(1))\log q\log\log\log q$ average cost even at a one-bit log-rate loss, for either model.
* [Local resampling](Comb.md) replaces code support by a reward defined for arbitrary source laws. It gives computable constrained rates under average classical mutual information or a bound on the number of latent states across prefix cuts.
* [Operator constraints](Operators.md) shows that a finite tensor formulation with forward invariance and projections has value exactly the independence number. It distinguishes two readings of the operator norm conditions.

## How the budgets bear on computability

A code is an independent set in a strong power of the graph. In the rank model the reward is the binary logarithm of its size. In the entropy model the reward is the entropy of a probability distribution on it. A rooted full binary tree has one leaf per letter. Each edge costs the log flattening rank of the code tensor, or the entropy of its squared Schmidt coefficients, respectively. Both root edges count. Divide total charge by length to get the average. Precise tensor conventions and the slicing argument appear in [Section 4 of the obstruction](Tensor.md).

At a fixed average budget $B$, cutting the cheapest depth class modulo $h$ loses at most $B/h$ bits per letter and leaves pieces of length at most $2^h$. Taking the convex hull of their cost-rate pairs handles the average constraint, since products permit time sharing. In particular a **computable sufficient** $B(q,s)$ for all graphs would suffice for the unrestricted algorithm. Indeed the best ordinary code rate through length $2^h$ would then have a known error after adding the prescribed budget approximation error and $B/h$. The converse follows by searching for strictly good finite codes using a hypothetical capacity algorithm. The explicit lower bounds here do not rule out a larger computable budget.

[Reproducible checks](Checks.md) cover finite instances using exact arithmetic, graph constraints and arithmetic tensor elimination. The general statements rest on the written proofs. These are research notes for review, without a claim of priority or formal verification.
