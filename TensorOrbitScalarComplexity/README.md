# Computing the special-linear orbit scalar

The [universal scalar](../SpecialLinearOrbitLifts/OrbitLift.md) separates special-linear orbits inside every complex ordinary orbit. How much of it must we compute to compare two inputs?

* [Eliminating two modes](ScalarComparison.md) computes the relative scalar and decides both equivalences in deterministic polynomial bit time for **all** tensors of bounded smallest dimension. This includes singular matrix nets. A height-controlled castling algorithm extends the result to additional growing formats.
* [Contraction algebras](ScalarFrames.md) compute the scalar and recover ordinary transporters on a recognizable dense open subset of the full space of format $n\times\binom n2\times n$ for every $n\ge5$. The algorithm uses tensor entries alone. It extends the full-algebra approach of [Random tensor isomorphism](../AverageTensorIsomorphism/README.md).
* [Exponential periods](ScalarCompression.md) gives a universal upper bound and sparse closed-orbit binary examples. Even writing the universal scalar ratio as an expanded integer can require exponentially many bits. Section 5 separates that issue from the cost of equality testing.
* [Prescribing exact periods](ScalarGeometry.md) realizes **every** determinant stabilizer period $m\ge2$ on a closed-orbit binary cube of side $O(\log m)$. This dimension order is optimal. The covering construction has large fixed constants.

In the finite case the determinant character image has order $m$ and the scalar period is $lm$, where $l$ is the least common multiple of the three dimensions. A transporter of character $d$ gives scalar ratio $d^m$. Both algorithms compare actual complex orbits on Gaussian rational input.

The degree and output-size obstructions leave compressed comparison open. These results do not give an unrestricted polynomial-time reduction in [Question 1.9 of Chen, Grochow, Qiao, Tang and Zhang](https://arxiv.org/abs/2306.03135). These are written proofs without formal verification or a claim of priority.
