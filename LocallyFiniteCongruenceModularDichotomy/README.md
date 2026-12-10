# Bounded equations in congruence-modular algebras: affine slices or NP-complete

Status: **informal, not independently audited.** Full proofs in [Proof.md](Proof.md).

## Context

Bounded existential problems in general have no P/NP-complete dichotomy unless P = NP (NoDichotomyForBoundedExistentialProblems). This package proves a dichotomy for the algebras that carry most of mathematics' equations: groups, rings, modules, quasigroups, loops, lattices, Boolean algebras, and anything else in a **congruence-modular** variety. The dividing line is the commutator-theoretic notion "abelian", which in a congruence-modular variety means "affine": polynomially equivalent to a module (Herrmann; Gumm). It extends the finite-algebra dichotomy of Larose and Zádori (IJAC 16, 2006, Corollary 3.14) in two directions: to infinite locally finite algebras with growing finite subalgebras as the device, and to box devices on finitely generated abelian groups, where the device itself destroys the affine structure.

## Setting

M is an algebra of finite signature. A device D = (M_N) is an increasing chain of finite subsets with union M, with operation tables (restricted to M_N) computable in time poly(N), so |M_N| ≤ poly(N). BEX(M, D): given a finite system of polynomial equations p_j = q_j over M (terms with parameters from M_N) and N in unary, is there a solution with every variable, and every intermediate subterm value, in M_N? For a subalgebra device the subterm condition is automatic.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Locally finite dichotomy.** Let M be locally finite in a congruence-modular variety and let D be a device of finite subalgebras. Then BEX(M, D) is in P if M is abelian (equivalently affine), and NP-complete otherwise. In the non-abelian case one fixed slice M_{N_0} is already NP-complete. | PROVED (hard side: Larose–Zádori Cor. 3.14 applied to one slice; easy side: uniform Smith normal form, using Gumm's difference term) |
| 2 | **The line is intrinsic.** Whether BEX(M, D) is in P does not depend on the subalgebra device D: it is decided by the term condition in M, a property of finitely many elements | PROVED |
| 3 | **Box devices destroy the Mal'cev operation.** Let G be a finitely generated abelian group of rank r ≥ 1, G = Z^r ⊕ T, with the box device M_N = [−N, N]^r ⊕ T. Then BEX(G, D) is NP-complete, already for N = 1, while the unbounded existential problem over G is in P. The same holds for every finitely generated module of positive rank over Z and for every device that contains a coordinate box [−1,1]·e ⊕ H for a direct decomposition G = Ze ⊕ H | PROVED |
| 4 | **Partial-slice criterion.** For an arbitrary device on a congruence-modular algebra, BEX is NP-complete as soon as one slice, viewed as the relational structure of restricted operation graphs and singletons, has no Taylor polymorphism; in the box case of 3 the slice loses exactly the operation x − y + z | PROVED (the criterion is Larose–Zádori Thm 2.4 / Bulatov–Jeavons–Krokhin, applied to a slice) |

## Corollary table

| Prior result | Special case |
|---|---|
| Goldmann–Russell (Inf. Comput. 2002): equations over a finite group are in P if abelian, NP-complete otherwise | Thm 1 with M finite (Larose–Zádori Cor. 3.15) |
| Larose–Zádori Cor. 3.16: finite rings, P iff zero ring; Cor. 3.4: every nontrivial finite lattice NP-complete | Thm 1, M finite |
| Larose–Zádori Cor. 3.17: finite quasigroups, P iff x·y = a(x) + b(y) + c | Thm 1, M finite |
| BooleanGadgetTransferLaw, 5671756, mechanism (L): an ℓ∞ box on a lattice coset of unbounded dimension; the unbounded problem is in P | Thm 3 is mechanism (L) as a theorem, with the reason: the box slice is not closed under x − y + z, the compatible Mal'cev operation that makes the unbounded problem easy |
| The bounded nilpotent group equations package (053d102): bounded group equations NP-complete for every infinite f.g. nilpotent group | consistent with Thm 3 through an infinite cyclic central subgroup; the hard side uses an undistorted element and a box in Mal'cev coordinates (not reproved here) |
| Box TI over Z NP-complete (02ac9e5), box B-systems NP-complete for every B ≠ 0 (0eaa0f3) | these contain additive structure under a box and are on the hard side of the partial-slice criterion; their own proofs use a self-bounding gadget instead (see UnitalHardnessForBoundedEquations) |
| **New** | Bounded equations over an infinite locally finite group are in P iff the group is abelian: e.g. NP-complete over the finitary symmetric group, over Hall's universal locally finite group, over every infinite locally finite simple group; in P over Q/Z and the Prüfer groups, with growing finite subgroups as the device |
| **New** | Over an infinite locally finite ring (the algebraic closure of F_p, the countable Boolean ring, the ring of all eventually constant sequences over a finite field) bounded equations are NP-complete unless multiplication is zero |
| **New** | Over an infinite locally finite loop or quasigroup: P iff it is an affine isotope of an abelian group |

## What is new

The finite case is Larose–Zádori plus Bulatov–Zhuk. New are: the uniform polynomial algorithm for growing affine slices (Smith normal form after reading off the module structure with a fixed difference term), the observation that the line does not depend on the subalgebra device, and the explanation of the lattice-box mechanism (L) as loss of the compatible Mal'cev operation in the slice.

## Open questions

1. Succinct devices: if |M_N| is exponential but elements have polynomial codes, the affine side requires computing the module structure of an exponentially large group, which can be as hard as discrete logarithms. Is there a dichotomy there, or does the affine side split?
2. Non-modular varieties: semigroups (Klima–Tesson–Thérien show that SysPol over finite left normal bands is as general as all finite CSPs), semilattices, semirings. Which locally finite semirings have P bounded problems?
3. Box devices on nilpotent and polycyclic groups: is BEX NP-complete for every infinite f.g. group with a word-metric ball device? Known for infinite f.g. nilpotent groups (053d102); for virtually abelian groups the word-metric ball is not a coordinate box and Thm 3 does not apply directly; open for infinite torsion groups.

## Credits

B. Larose and L. Zádori; M. Goldmann and A. Russell; C. Herrmann and H. P. Gumm (abelian ⇒ affine in congruence-modular varieties, difference term); A. Bulatov, P. Jeavons and A. Krokhin; A. Bulatov and D. Zhuk (CSP dichotomy); R. Kannan and A. Bachem (Smith normal form in polynomial time).
