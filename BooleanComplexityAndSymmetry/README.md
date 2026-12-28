# Boolean complexity, sparse tensor ranks and symmetry

Four research notes on P versus NP. The original decision problem remains open. The results below are proposed proofs for review, with no claim of historical priority. All complexity bounds on oracle machines are relative to the stated oracles.

## What the reductions preserve

Consider a Boolean verifier with $N(x)$ accepting witnesses. [Theorem 4 of the algebraic note](algebra.md#5-a-version-preserving-the-number-of-witnesses) constructs a three-tensor section and an integer $k$ with
$$
 \operatorname{GR}=\operatorname{SR}=\operatorname{PR}
 =\tau_{\mathrm{coord}}=k+[N(x)=0],
 \qquad
 \#\{\text{size-}k\text{ coordinate covers}\}=N(x).
$$
Here $\tau_{\mathrm{coord}}$ is the fewest slices in the **given coordinate bases** covering the support. A cover is a subset of basis indices, and the displayed count does not enumerate general slice decompositions. Only a partial superdiagonal varies. Every flattening has full row rank, each coordinate occurs at most three times, and all field characteristics are allowed.

In particular there are polynomial-time constructible families with an NP-complete lower-rank test and a parsimonious #P-complete cover count. The same one-unit gap is possible for an easy decision with a unique cover on positive encoded inputs. This distinction is why witness preservation matters in the finite feasibility method of the Universal Engine.

The [algebraic note](algebra.md) also gives a compiler for converting an arithmetic circuit representing a Boolean function into a formal multilinear polynomial. Its overhead depends on the dimension of the span of the output's partial Boolean interpolations. One application exhibits rank sections with easy decisions whose canonical sum of minimum-degree monomial equations projects to the Hamiltonian-cycle polynomial.

## Two lower bounds tested together

[The circuit note](circuits.md) forces a gate of relabelling matrix rank at least
$$
 \exp(\Omega(r\log(n/r))),\qquad r=\min(k,n-k),
$$
in every fan-in-two Boolean circuit for CLIQUE, even on a single negative orbit. This implies an exponential **size** lower bound when the span of all gate functions on that orbit is closed under the indicated action. A nilpotent group of class two suffices. Sections 8–10 address constant-factor gaps, smaller groups and the transfer to sparse tensor rank tests.

[Section 11](circuits.md#11-both-circuit-obstructions-occur-for-a-single-property-in-p) gives one polynomial-time, isomorphism-invariant sufficient condition for a clique exhibiting **both** the internal rank obstruction and the interpolation obstruction. It follows that even their conjunction cannot by itself establish large unrestricted circuit size. The quantitative superpolynomial interpolation conclusions use the formal arithmetic lower bound in [OpenAI, Theorem 1.1](https://github.com/openai/math/tree/main/preprints/Circuit-lower-bounds-for-Hamiltonian-cycle-and-the-permanent-November-24-2026). Its proof has not been independently audited here. The compiler, reductions and relabelling bounds are independent of it.

## What signed counting recovers

[The counting note](counting.md) gives signed bits for recovering witnesses, their exact count and a canonical description when the witness set differs by polynomially many points from polynomially many cosets of one hidden subgroup. It includes permutation groups, specified quotients, additive spaces and certain groups with efficient series coordinates. Applying this to a Boolean verifier with the parallel-flat promise covers every partial assignment in a single tensor section.

Two oracle results distinguish this recovery from unrestricted NP search. In one, a single affine flat suffices to separate signed recovery from randomized polynomial time with any fixed finite tower of globally polynomially bounded accepting-path counts. In another, permitting superpolynomially many deletions even from a whole space can defeat signed recovery.

## What canonization permits

[The structure note](structure.md) gives, for each fixed rational $0<a<1$, an oracle where every polynomially balanced polynomial-time equivalence relation has a polynomial-time canonical form, yet a unary UP language is outside $\mathsf{coNTIME}(2^{n^a})$. A second construction allows unbounded length disparities for complete invariants under a restriction on oracle queries, with a deterministic time separation. These are two distinct assertions. The unrestricted complete-invariant question of [Fortnow and Grochow, Question 5.11](https://arxiv.org/pdf/0907.4775#page=16) remains open in this analysis.

## Dependencies and limits

The graph-tensor equality and long-anchor technique are credited and proved where used. The four notes may be read separately except for the explicit transfers between them. The constant-factor clique argument uses a distribution of negative orbits. The exact clique argument fixes one orbit before the circuit is chosen. Neither a large intermediate rank, a large interpolation dimension, an exact signed bit nor an oracle separation establishes an unrestricted deterministic lower bound for SAT. No polynomial-time algorithm for general SAT is given.
