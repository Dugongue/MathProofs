# Complementarity search and hardness of estimating the handicap

[ProofAtlas 309, December 13 edition](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) asks whether every rational linear complementarity problem with a promised P-matrix can be solved in polynomial bit time. Given $M,q$ the task is to find $z,w\ge0$ with $w=Mz+q$ and $z_iw_i=0$ for each $i$. All principal minors of a P-matrix are positive. **The unrestricted question remains open in these notes.**

The main distinction is between solving for a specific right-hand side and estimating a quantity that controls behavior over all vectors. We give matrix families where the former is strongly polynomial even though the latter is NP-hard to estimate within an exponential factor.

## What is proved

* [Scalar elimination](root/Proof.md) gives strongly polynomial total search at fixed directed cycle rank, and a quasipolynomial bit bound at fixed undirected treewidth. Total search permits a nonpositive principal minor on inputs outside the promise. A separate rank-one reduction transfers algorithms through any fixed chain of changes with the intermediate P promises.
* [Shooting through coupled blocks](graph/Proof.md) solves a family with a scalar interface between successive stages. Combining this with scalar elimination removes a second local solver assumption and gives a strongly polynomial version for suitable base algorithms. A family of examples has exponentially many slopes in the response of one variable to its own offset, even on unweighted oriented graphs of maximum degree three and bounded pathwidth. Explicitly tabulating all these slopes would be expensive.
* [Parametric paths](path/Proof.md) gives an algorithm when a direction from a known start admits a small cover by faces on which the free variables move monotonically. Even positive definite symmetric part allows examples requiring exponentially many faces for **every** nonzero direction. The proof bounds the cost of this certificate, not the number of pivots actually made.
* [Hardness of the handicap](metric/Proof.md) gives exponential-factor inapproximability for both ordinary and optimally rescaled handicap on promised P-matrices. The constructions use unweighted oriented graphs of maximum degree three and arbitrarily large fixed girth. Removing three prescribed vertices leaves only singletons and directed cycles as strongly connected components, so the first algorithm applies. A related construction gives coNP-completeness of testing sufficiency under the weaker promise of nonnegative principal minors.
* [Hardness for the logarithm](metric/Logarithms.md) addresses the question in [Ma, Végh and Vladu, p. 5](https://arxiv.org/pdf/2611.07815#page=5). For matrix order $N$, even on upper triangular unit-diagonal matrices we obtain NP-hardness of a one-sided $N^{1-\delta}$ approximation to $\log_2(2+\widehat\kappa)$ for each fixed $0<\delta<1$. The two-sided factor is $N^{(1-\delta)/2}$. The sparse graph construction gives separate bounds for the logarithm after optimal rescaling.

## What remains to do

In scalar elimination, each probe of one unknown can require a new solve on the remaining coordinates. The number of nested solves grows with the height of the decomposition. A general algorithm would need to control that cost or exploit some other structure. The two exponential examples restrict particular approaches. Neither excludes a general polynomial algorithm. The inapproximability results apply to the parameters, with no NP-hardness conclusion for the promised solution task.

## Verification

These are informal research arguments with internal cross-checks. They have not been formally verified or externally reviewed. For the finite checks use Python 3.10 or later with assertions enabled. The standalone scripts cover [scalar elimination](root/Check.py), [shooting and slopes](graph/Check.py), [monotonicity](path/Check.py) and [handicap reductions](metric/Check.py). The [recorded output](Results.txt) documents the examples tested. Complexity and asymptotic claims depend on the written proofs.
