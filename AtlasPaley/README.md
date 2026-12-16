# Four questions on graphs, codes and geometry

Research drafts for independent review. The numbers follow [ProofAtlas, edition 36](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). Each draft proves a narrower statement. The four unrestricted questions remain unresolved here. Priority for these results has not been established.

## 275 · Shannon capacity

[Computing Shannon capacity near square Paley graphs](Paley.md) embeds the entire sequence of independence numbers of strong powers into regular self-complementary graphs. For a graph $G$, the new graph has capacity $q-1+t\Theta(G)$, with a known prime $q$ and multiplier $t$. Even a specified coarse approximation on graphs close to Paley graphs would suffice to compute arbitrary graph capacity. The reduction leaves the existence of that algorithm open.

## 343 · Ramsey numbers

[Uniform local growth of Ramsey numbers](Ramsey.md) bounds the relative increase from $R(s,t)$ to $R(s,t+1)$ by $(t/s)^{-1+o(1)}$ as $t/s$ tends to infinity, with a matching exponent. On the diagonal, the limiting upper ratio of consecutive Ramsey numbers is at most $250000/10059$, and jumps of at least two percent occur with lower density exceeding one tenth. The limit of the diagonal roots remains undetermined.

## 446 · The MDS conjecture

[The first determinant rank defect](Codes.md) expresses a necessary condition for a counterexample in characteristic three by a quotient by squares. [The general formula](Defects.md) computes the defect throughout the remaining rank range by two ranks of maps constructed from the linear relations among the columns. The argument does not exclude every hypothetical arc over its target finite field.

## 467 · Borsuk partitions

[Diameter bounds for regular simplex cells](Simplex.md) gives a five-part partition in four dimensions if the closed convex hull contains a regular simplex with edge at least $\sqrt{(37-\sqrt{585})/16}$ times the diameter. A change of labels near the extremal pairs handles equality. The hypothesis on the simplex restricts the result to a subclass of sets.

## Verification

[Reproducible checks](Checks.md) includes the six programs and their outputs. They test numerical estimates, finite instances and algebraic identities. The general proofs have not been formally verified or independently refereed.
