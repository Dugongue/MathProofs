# Tensor extension degrees and group factor algorithms

This packet records the results of working on problems 5 through 8 of the Grochow research list.

## 5. Tensor factors of modular group algebras

Every factorization with one commutative factor comes from a group direct product over any field of characteristic \(p\). This extends the prime-field theorem. For class-two groups a tensor factorization descends through the quotient by any power of the derived subgroup. It follows that every factorization comes from a group direct product when \(G/(G')^p\) has at most one nonabelian directly indecomposable factor. The general derived-exponent-\(p^2\) question remains open. [Proof](GroupAlgebraFactors.md) · [Lean direct-product identities](CentralRetraction.lean) · [Finite controls](check_group_algebra.py)

## 6. Epimorphism counts with a central radical

For an arbitrary Cayley-table source and a binary central quotient of a power of \(\operatorname{SL}_2(\mathbb F_5)\), one obstruction code determines the exact epimorphism count by an explicit formula. Counting epimorphisms on this family in polynomial table time is equivalent to single-exponential counting for binary permutation subcode containment. A component decomposition gives such a bound on a new sufficient class of code instances. For general targets with an elementary abelian central radical, a dynamic program counts epimorphisms in \(N^{O(1)}p^d\), where \(d\) is the dimension of a computable space of local lifting obstructions. The unrestricted count remains open. [Proof](EpiCentral.md) · [Finite controls](check_central.py)

## 7. Epimorphisms of abelian Sylow towers

For two-prime towers with mixed exponents, the dual relations of the target action kernel give exact decision, search, and counting algorithms. Polynomial table time holds when the relation subgroup has bounded generator rank, even if the nonsplit kernel and the action quotient have unbounded ranks. Source splitting at every candidate lower quotient gives another polynomial case. Elementary kernels or elementary action quotients give additional polynomial cases when the relevant subspaces or flags have bounded dimension gaps. General mixed-exponent two-prime towers remain open. [Proof](SylowTowers.md) · [Finite controls](check_sylow.py)

## 8. Binary-specified extension degrees for tensor isomorphism

For every fixed slice count, a deterministic polynomial-time algorithm computes a list of periods such that ordinary general-linear isomorphism over \(\mathbb F_{q^e}\) holds exactly when a listed period divides \(e\). It handles arbitrary dense tensors in those formats, including singular and rectangular inputs. Chow forms encode the slice transporter components, and the degrees of their irreducible factors over the input field identify the Frobenius cycle lengths. This gives a polynomial-time decision in the tensor input length and \(\log(e+1)\) and gives the minimum accepting degree. [Proof](ThreeSlice.md) · [Finite controls](check_three_slice.py)

The main results are written proofs. Lean checked the two direct-product identities, with no axiom dependencies for the unique-coordinate lemma and only \(\mathrm{propext}\) for the multiplication identity. The four exact replay scripts exercise individual constructions and count formulas.
