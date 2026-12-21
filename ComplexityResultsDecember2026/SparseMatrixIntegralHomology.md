# Integral homology of bounded-zero matrix sublevel sets

**Status:** Informal proof, for review. This strengthens the finite-field Betti calculation to all integral torsion; it is an application of standard polynomial-time Smith normal form, with no novelty claim.

Let $C$ be a binary $a\times b$ matrix, and let
\[
Y(C)=\{(p,q)\in\Delta_{a-1}\times\Delta_{b-1}:p^{\mathsf T}Cq=0\}.
\]
Fix a constant $s$ and assume every column has at most $s$ zero entries.

**Theorem.** There is a deterministic polynomial-time algorithm, in the bit size of $C$, that outputs every integral homology group $H_i(Y(C);\mathbb Z)$ in invariant-factor form, including all torsion coefficients. It also decides whether $Y(C)$ is acyclic over $\mathbb Z$ or has the integral homology of a sphere of specified dimension. The same algorithm works for any fixed $s$, including those at which contractibility is algorithmically undecidable.

**Proof.** Let $F_j=\{i:C_{ij}=0\}$. Discard columns with $F_j=\varnothing$, because no point of $Y(C)$ can assign them positive $q$-weight. If none remain, $Y(C)=\varnothing$, and the algorithm reports zero ordinary homology groups. Otherwise define the simplicial complex $K(C)$ on row vertices with faces $\sigma\subseteq F_j$ for at least one remaining column $j$.

Cover $Y(C)$ by the sets $U_j=\{(p,q)\in Y(C):q_j>0\}$. A nonempty finite intersection $\bigcap_{j\in J}U_j$ exists exactly when $\bigcap_{j\in J}F_j\ne\varnothing$. It is contractible: linearly move $q$ to the uniform law on $J$, then linearly move $p$ inside $\Delta(\bigcap_{j\in J}F_j)$ to a chosen vertex. The simplex cover $\{\Delta(F_j)\}$ of $|K(C)|$ has the same nerve and nonempty intersections are simplices. The nerve theorem yields $Y(C)\simeq|K(C)|$. (The sets $U_j$ are open in $Y(C)$; the simplex cover may be replaced by open vertex-star neighborhoods or handled by the finite closed good-cover version.)

The displayed facet list has at most $b2^s$ distinct faces. Enumerate all subsets of each $F_j$, deduplicate, orient them canonically, and build the integer boundary matrices $\partial_i$. Their dimensions are at most $b2^s$, and entries are in $\{0,\pm1\}$. Use polynomial-time Smith and Hermite algorithms with unimodular multipliers to find an integer basis of $\ker\partial_i$, restrict $\partial_{i+1}$ to that basis, and take its Smith form. Its nonzero invariant factors give the torsion cyclic summands of $H_i=\ker\partial_i/\operatorname{im}\partial_{i+1}$; the remaining dimension gives the free rank. Kannan and Bachem proved that these normal forms and multipliers can be computed in deterministic polynomial bit complexity. Since $s$ is fixed, all matrices and output integers have polynomial bit length. Comparing the resulting groups with the desired pattern decides integral acyclicity and integral homology-sphere recognition. ∎

This result does **not** decide contractibility or simple connectivity: integral homology can vanish for noncontractible complexes. The missing ingredient in those cases is a procedure deciding the relevant fundamental-group triviality, and no Smith-form computation supplies it.

Source for the bit-complexity claim: R. Kannan and A. Bachem, [*Polynomial algorithms for computing the Smith and Hermite normal forms of an integer matrix*](https://doi.org/10.1137/0208040), SIAM Journal on Computing 8 (1979), 499–507.
