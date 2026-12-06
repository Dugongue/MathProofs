# Projective vector orbit counts determine finite residue profiles

For a finite commutative ring $R$ of known order $M>1$, let $O_n$ count the orbits of unimodular vectors in $R^n$ under scalar units. Such orbits are free rank-one summands with free complements. In a finite local factor the nonunimodular vectors are exactly those with all entries in the maximal ideal. Unimodularity globally is equivalently this condition in each factor, and the scalar action is free since a unimodular vector has a linear functional taking value one. Thus, writing $u=|R^\times|$ and $q_i$ for the residue field sizes with multiplicities,
$$
 O_n=\frac{M^n}{u}\prod_i(1-q_i^{-n}).
$$

One query at $n_0=4\lceil\log_2(M+1)\rceil+4$ determines $u$ by taking the floor of $M^{n_0}/O_{n_0}$. The normalized product differs from one by at most $\log_2 M\,2^{-n_0}$, so $u\le M$ ensures the floor is correct. Each remaining rank count gives the same normalized product used in [the stable reconstruction algorithm](StableReconstruction.md). Its elementary symmetric rounding recovers the full multiset of $q_i$ with $O(\log M)$ ranks. In $\mathbb Z/N$, after small-prime trial division the exactly known primary factors can be removed multiplicatively from all scalar orbit counts. One can then use the improved sublogarithmic ranks throughout, including a smaller reference rank $n_0=O(\log N/\log\log N)$ for the floor formula: choose it so the unknown minimum prime to power $n_0$ exceeds $4N\log_2N$. Thus counting projective vector orbits on cyclic rings is deterministically Turing-equivalent to factoring. The reverse reduction is the local formula.

These counts determine $u$ and the full residue multiset, and together with $M$ the total radical order. The radical algebra need not be determined: $\mathbb F_p[x]/(x^3)$ and $\mathbb F_p[x,y]/(x,y)^2$ have identical values for all ranks. The separate [constructive local reconstruction](OneQuadraticCount.md) uses a richer selected counting problem.
