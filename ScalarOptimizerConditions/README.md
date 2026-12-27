# Necessary conditions for the scalar Grothendieck optimum

These research notes address [Atlas problem 203](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). The exact unrestricted real constant $K$ remains undetermined.

The [Gaussian duality theorem](https://arxiv.org/pdf/2610.10477) gives $I=1/K$ as the minimum of the scalar game value over odd Hermite multipliers $q_1=1$, $|q_j|\le1$. The value of a game is the supremum of $\langle f,Q_q g\rangle$ over scalar tests of absolute value at most one. A matching primal certificate would be an odd Gaussian correlation with $c_1-\sum_{j>1}|c_j|$ equal to that game value.

## Restrictions on the full problem

* [A two-dimensional obstruction](Sphere10.md) applies Borsuk–Ulam to random sphere restrictions. Every minimizing profile must depart from every nonzero constant by a quantitative amount summed over scales. In particular convergence to a nonzero constant at rate $O(\sqrt{\log j/j})$ is impossible.
* [Noise sensitivity and shifted multipliers](Dual10.md) gives perturbation inequalities at every optimum. If a signed summable combination of shifted profiles isolates the first position, both signs of an exact linear mixture have Hermite tail mass $O(N^{-1/2})$. This improves the exclusion in the first note to convergence at rate $o(j^{-1/4})$ under that additional hypothesis.
* [Alternating components](Period10.md) transfers selected cubic sign changes to alternating averages of a profile. A test on those averages gives a scalar value above $0.60007$ for every normalized antiperiodic profile. Positive periods obey additional inequalities.
* [Fixed vector dimension](Rank10.md) connects a finite-dimensional value gap to the deficit in the scalar correlation problem. Equality $K(d)=K$ would imply a minimizing profile uniformly separated from both endpoints above degree one.

## A game evaluated exactly

[The negative cubic game](Moment10.md) has value $2(1-a/6)/\pi$ for $0\le a\le5/8$ in arbitrary Gaussian input dimension. At the new endpoint the value is $43/(24\pi)$. This entire family lies above the unrestricted minimum. Profiles tending to zero and many oscillatory profiles remain possible.

## Finite checks

Run the [cubic certificate](moment10.py) and [alternating test](period10.py) with Python 3.10 or later and assertions enabled.

~~~sh
python moment10.py
python period10.py
~~~

The standard-library scripts check the finite inequalities and selected combinatorial identities. The analytic proofs have not been formally verified.
