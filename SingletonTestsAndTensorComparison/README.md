# Singleton tests and tensor comparison

These are informal mathematical proofs for review. The main complexity target is ordinary and special-linear comparison of dense finite-field three-tensors under independent changes on named slots. **The unrestricted placements in $\mathsf{UP}\cap\mathsf{coUP}$ remain open here**, including when both $M$ placements are taken as premises.

## Results directly about tensors

[One-slot comparison](Projection.md) proves a sufficient condition independent of $M$. A linear relaxation gives a matrix algebra on one source slot. In the ordinary case take its unit group. In the special-linear case take the determinant-one units. If the projection of the actual stabilizer has polynomial index in this group, then over arbitrary explicit finite fields the exact transporter count, including zero, is in total $\mathsf{FUP}$ on the promise. Both decisions are therefore in $\mathsf{UP}\cap\mathsf{coUP}$ on their respective domains. Only one tested slot or relaxation needs to work. No target promise is needed.

Ordinary decision is deterministic polynomial time under the same condition. Over polynomial-size fields the counts and the index tests are deterministic for both actions. [Units](Units.md) proves the finite algebra tools, including how to obtain the full permutation action on a promised small orbit without generating an entire large multiplicative group.

[Local orders](Scores.md) gives a different marked-chain criterion, using the stronger divisor and full-order record properties explicitly specified there. Its local factor-two inequalities allow exponential aggregate loss.

## Singleton versus one extra affine flat

Assume $M$ in the following sense. There is a polynomial-time relation on polynomial-length words with polynomially bounded integer scores. A negative input has no word, a positive input has exactly one highest-scoring word, and lower scores can have arbitrary ties. [The score reduction](Scores.md) explains how to use a test for one supplied point versus that point and a disjoint affine flat. The flat is in first-row coordinates of a rank-one chart. A guessed optimizer needs unique singleton proofs only on rows above it. An erroneous guess runs into the true top row.

Each of the following gives a sufficient method with explicit additional bounds.

| Method | Proven domain or time bound |
| --- | --- |
| [Parity by a determinant](Parity.md) | Time $2^{O(\max(0,e))}\operatorname{poly}(N)$ for parity and first moments with excess $e$ defined there. For an affine circuit with $w$ inputs and $g$ binary AND gates, $e=g+1-w$. Just the winning row needs $g\le w+O(\log N)$ for polynomial-time recovery. |
| [Support recovery](Support.md) | Given at most $2^d$ solutions, recover the entire set as a union of affine cosets in time $2^{O(\max(0,e+d))}\operatorname{poly}(N)$. The direction need not be given. |
| [Weighted offset recovery](Offset.md) | A deterministic subspace calculation pins a common part of the unknown offset of all near-extremal solution flats. With known direction, time $2^{2\delta}\operatorname{poly}(N)$ suffices. |
| [Independent polar pairs](Pairs.md) | For supplied rank-two generators of the polar space, an unknown direction is allowed in time $2^{O(\delta^2)}(n+2)^{O(\delta)}\operatorname{poly}(N)$. Extra density conditions remove the parameter from the input-size exponent. |
| [Learning an inverse](Inverses.md) | A deterministic procedure finds a solution, proves emptiness, or produces a rank obstruction to its specified representation budget. Either an inverse bound on higher empty rows or a partial-inverse bound at the winning row suffices. |

Here $N$ is explicit input length. For a binary quadratic system on $n$ variables with noncommutative polar rank $r$ and requested flat dimension $d$, the deficiency is $\delta=n-r/2-d$. Negative deficiency excludes the flat. These results extend the [equality case](../RankOnePopulationsAndUniqueMaxima/BlockRank.md). They do not require a bound on an algebra dimension in the independent-pair case.

For arbitrary circuits, singleton against one additional flat already expresses the zero side of zero-versus-one satisfiability. Large padding by itself does not give the required parameter bounds. No unrestricted tester, formal verification or claim of priority is asserted.
