# General and special linear tensor isomorphism

**Research notes.** For ordinary three-tensors with independent changes in the three modes, the worst-case decision problem under general linear maps reduces to the one under special linear maps. The converse remains open over general finite fields. Thus these results address one direction of [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/pdf/2306.03135#page=10).

[Determinant correction](DeterminantPadding.md) answers the decision reduction asked for in [Joux and Narayanan, Question 5.4](https://eccc.weizmann.ac.il/report/2024/122/revision/1/download/#page=15). Adding one unused coordinate per mode works even for singular inputs. For concise outputs we give a direct-sum construction and determine the smallest concise summand that can correct every determinant triple. We also give a separate same-dimension reduction for fixed fields that keeps the first input unchanged.

[Hyperdeterminant degrees](Hyperdegree.md) proves a divisibility theorem for arbitrary three-way formats. In particular the degree for side $m$ is divisible by $m^2$. This supplies infinitely many pairs in the arithmetic condition of Remark 5.5 of the same report. It gives no guarantee of anti-concentration for the proposed random-pair distinguisher.

[Checks](DeterminantChecks.md) contains two reproducible finite tests. The proofs are mathematical arguments and have not been formally certified.
