# Sparse slice charts and negation complexity

These four research notes investigate P versus NP. The question remains open. The closest direct equivalence is a one-bit circuit selection problem. The strongest unconditional lower bound concerns a tensor question that can encode exponential-space computations. The proofs are proposals for independent review. No priority claim is intended.

## What survives the change of representation

Start with an explicit verifier. One can keep all its equations, project away the witnesses, or retain a signed count. The three operations ask for different information. The construction of a universal family lets us track exactly where a lower bound applies.

| Question | Result with the stated encoding |
|---|---|
| Does a specified optimal slice chart have a field point? | For binary tensors over a fixed finite field, polynomial time at two entries per third-mode matrix and NP-complete at three. |
| What is the dimension of one graded piece at a supplied point? | It can be any nonnegative polynomial-space function of polynomial output length, even at a unique geometric point. |
| Is a marked coordinate zero in the local ring at that point? | PSPACE-complete for an isolated point. EXPSPACE-complete in general, even with reduced chart an affine space. |
| Can a single algorithm predict the first NOT output of a correct implementation on one prescribed input? | For the promise and budget in [the synthesis note](structure.md#2-predicting-one-gate-on-one-input), polynomial-time solvability is equivalent to P = NP. |
| How many NOT gates does polynomial-size uniform-hypergraph CLIQUE need? | For fixed edge size, superlogarithmic clique size up to half the vertices and $N$ input bits, at least $\log_2 N-\log_2\log_2 N-O(1)$ using the sparse matching bound cited in the circuit note. |
| Can signed counting decide existence in a noisy union of binary affine spaces? | Yes with polynomially many translates and errors and a fixed number of directions. The proof also gives a quasipolynomial signed time bound for polynomially many directions. |

### 1. Where the exponential lower bound lives

[The algebraic note](algebra.md) realizes every finitely presented affine scheme over the integers on one pivot chart of optimal slice tuples. The unrestricted tensor slice rank is known over every field. Every pair of indices determines at most one supported position, and the per-index support bounds are four, four and three.

[Theorem 6](algebra.md#7-zero-in-the-local-ring-versus-zero-at-a-point) encodes a bounded counter machine in a square-zero extension of a polynomial ring. Accepting kills one designated coordinate. If it survives, it can lie in a doubly exponentially high power of the maximal ideal. Even evaluations over truncated polynomial rings in arbitrarily many variables and at every order miss it. [Theorem 9](algebra.md#8-two-bounds-on-how-far-to-truncate) gives finite local Gorenstein tests of doubly exponential dimension that suffice in general.

The linear size of the construction lets a truth-table diagonalization give an unconditional $2^{\Omega(N)}$ lower bound for ordinary Boolean circuits on a sequence of formats of maximum side $N$. This measures side length. Dense input length is of order $N^3$. The hard instances come with a field point. Field-point existence, which is the NP question in the table, is therefore automatic on them.

### 2. Where the SAT equivalence lives

[The circuit synthesis note](structure.md) asks for one fewer negation than the general bound $\lceil\log_2(n+1)\rceil$. At the exceptional lengths, computing a suitable implementation is equivalent up to polynomial overhead to producing a successor-closed separator in a succinct acyclic graph. For the one-bit version the target can be an OR of width-three CNFs. Two candidate circuits are supplied and at least one is correct. The output bit may come from any correct implementation within the budget.

In the SAT reduction, when exactly one branch is satisfiable the bit is forced. With two satisfiable branches the promise may fail, but either choice extends to a witness. Verification at the end gives a decision algorithm if the bit procedure is efficient. For fixed families the note separately relates size at this budget to ordinary separator size for disjoint NP pairs.

### 3. Limits of two further approaches

[The CLIQUE note](circuits.md) packs independent matching instances into a single hypergraph. Its strongest numerical bound uses the externally stated sparse matching lower bound identified in Section 1. We did not independently verify that proof. [Section 5](circuits.md#5-independent-fallback-and-general-verifiers) gives a separate derivation from Rao's matching bound with a loss of $4\log_2\log_2 N$ in place of $\log_2\log_2 N$. The disjoint-copy method has a quantitative ceiling. Neither estimate reaches unrestricted circuits.

[The signed counting note](counting.md) uses a sum over chains of candidate unions. A successful scale suffices even when other scales return arbitrary integers. It removes the earlier intersection condition for a bounded number of binary directions. In the associated witness module, binary-index Fitting membership is PP-complete even on explicit separated lists, while unary indices admit signed bits under an affine-cut hypothesis. These are results about signed sums and a specific presentation of the module. They yield no deterministic polynomial-time algorithm for general SAT.

## Relation to earlier constructions

[Boolean complexity and symmetry](../BooleanComplexityAndSymmetry/README.md) encodes Boolean witnesses by coordinate covers. [Optimal slice subspaces and witness complexity](../OptimalSliceSubspacesAndWitnessComplexity/README.md) recovers witnesses in the local algebra at fixed rank and gives signed algorithms under additional geometric hypotheses. Here the sparse chart realizes all polynomial equations, so it retains far more than the witness set. The field-point projection and the one-bit selection criterion return directly to NP. A full resolution still requires an efficient general selector or a proof excluding all such procedures.
