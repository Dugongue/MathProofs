# D05 • Correction to the Rota argument

**Do not use the final asymptotic inference in the original.** With bₜ = b in its deterministic criterion, μ is of order n for fixed α>0. Its ratio does not converge to a constant. The matching estimates and stated sufficient criterion with fixed bounds survive but cannot yield the proposition by this substitution. The repair below uses a cumulative bound which holds on each history. It was found on separate review, and checked back by the author of D05.

## Corrected proof of the hyperplane theorem

Use occurrence labels, the uniform legal matching process, the threshold L and integer k in D05. Assume every hyperplane has at most n−1+b occurrences. Every proper flat then has nullity at most b by independent extension. Set d=n−b−L−k>0. The row graph has at most b missing edges per column and fewer than L per element, hence satisfies Hall as stated. After fewer than k disjoint edges are prescribed in a row, any further disjoint edge has probability ≤1/d by the injective two-edge switching in D05. A set of j≤k specified disjoint edges has probability ≤d^(−j).

Fix future occurrence y. At the start of row t for column j, write S for the current independent column and define
\[
 D_{tj}=\text{row}_t\cap(\operatorname{cl}(S+y)\setminus\operatorname{cl}(S)).
\]
Use the empty set if y is already blocked there, the process has stopped, or t is at or past y's row. A legal match to this set is precisely a new blockage by exchange. Crucially for each j, on **each realized history**, the sum of |D_{tj}| over t is at most b. Indeed take the last active step with nonempty set. Before its draw the column S is independent and does not yet span y. All earlier dangerous occurrences in this column were avoided, since otherwise it would already be blocked. They are distinct by row labels and outside S and {y}. All these sets up to and including the last one lie in cl(S+y) by nesting. That flat is proper since |S|≤n−2. Its nullity is at most b, proving the claim. Nothing here requires predicting the stopping row.

Let Xₜ count new blockages of y at row t. Put wₜ=Σⱼ |Dₜⱼ|/d, Rₜ=nb/d−Σᵢ<ₜ wᵢ. Both wₜ and Rₜ₊₁=Rₜ−wₜ are known just before the draw, with Rₜ₊₁ nonnegative. For 0≤a≤k the conditional expectation of binom(Xₜ,a) is ≤ wₜ^a/a! by summing over a distinct columns and using the matching estimate. By backward induction simultaneously for r≤k, the conditional expectation of binom(Σᵢ≥ₜ Xᵢ,r) is ≤Rₜ^r/r!. Expand the binomial of a sum by Vandermonde, condition first on the history after this draw, and bound the future term by Rₜ₊₁^(r−a)/(r−a)!. Then sum wₜ^a Rₜ₊₁^(r−a)/(a!(r−a)!) over a. This treats the adaptive budget explicitly.

Thus failure probability is at most
\[
 n^2 \left(\frac{n b}{d(L-k+1)}\right)^k .
\]
With b=floor(αn), L=floor((1−α)n/2), k=ceil(C log n) this ratio now tends to 4α/(1−α)². For fixed 0<α<3−2√2 choose C large enough to give positive probability of a full arrangement. The independent columns have size n, proving the stated restricted result. The girth-three example and the rank-three support obstruction in the original were checked separately.

## Grade
Initial F0 P0 T1 full. After repair F0 P1 T1 full, with P for the restricted hyperplane theorem only. No unrestricted rounding conclusion. Checks against [girth assumptions](https://arxiv.org/abs/1908.01216), [dimension and characteristic](https://arxiv.org/abs/2612.11136), [saturation](https://arxiv.org/abs/2612.11180) and hyperplane-size searches found no direct earlier theorem covering this class. This is an internal proof check and tentative novelty assessment.
