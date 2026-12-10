# Proofs

## 0. Background used

- **Term condition.** An algebra A is *abelian* if for every term t(x, ȳ) and all a, b ∈ A, c̄, d̄ ∈ A^k: t(a, c̄) = t(a, d̄) ⇒ t(b, c̄) = t(b, d̄). A failure is witnessed by finitely many elements, and subalgebras of abelian algebras are abelian.
- **Herrmann's theorem / Gumm's difference term.** A congruence-modular variety V has a ternary term d (a *difference term*) such that on every abelian algebra A ∈ V the operation d(x, y, z) equals x − y + z for an abelian group structure (A, +) on A, and every abelian A ∈ V is affine: polynomially equivalent to a module, with every basic operation of the form f(x_1, …, x_k) = Σ α_i(x_i) + c, α_i ∈ End(A, +).
- **Larose–Zádori** (IJAC 16 (2006) 563–581). Theorem 2.2: SysPol(A) for a finite algebra A (all elements available as constants) is logspace-equivalent to CSP of the structure T_A whose relations are the graphs of the basic operations and the singletons. Theorem 2.4: if A has no compatible Taylor operation, SysPol(A) is NP-complete. Corollary 3.14: for finite A in a congruence-modular variety, SysPol(A) is in P if A is polynomially equivalent to a module and NP-complete otherwise.

## 1. Theorem 1

Let M be locally finite in a congruence-modular variety V with difference term d, and let D = (M_N) be a device of finite subalgebras with poly(N)-time tables.

**Hard side.** Suppose M is not abelian. Choose a term t and elements a, b, c̄, d̄ witnessing failure of the term condition. They lie in a finite set, hence in some slice M_{N_0} (the slices increase and exhaust M). M_{N_0} is a finite algebra in V that fails the term condition, so it is not abelian, hence not affine (affine algebras are abelian), hence not polynomially equivalent to a module. By Larose–Zádori Corollary 3.14, SysPol(M_{N_0}) is NP-complete. Since M_{N_0} is a subalgebra, every polynomial with parameters from M_{N_0} takes values in M_{N_0}, so an instance of SysPol(M_{N_0}) together with N = N_0 is exactly an instance of BEX(M, D). Thus BEX(M, D) is NP-hard; it is in NP because solutions and subterm values are written with poly(N)-size tables. The same argument works with every N ≥ N_0.

**Easy side.** Suppose M is abelian. Every slice S = M_N is a finite abelian algebra in V, hence affine, with group operation read off from the fixed term d:
x + y := d(x, o, y), −y := d(o, y, o), for any fixed o ∈ S taken as zero.
Evaluating the fixed term d costs time polynomial in |S|. For each basic operation f of arity k compute c_f = f(o, …, o) and α_{f,i}(x) = f(o, …, x, …, o) − c_f (x in place i); affineness gives f(x̄) = Σ_i α_{f,i}(x_i) + c_f, and each α_{f,i} is an endomorphism of (S, +).

Given an instance (system of polynomial equations with parameters from S), introduce a new variable for every subterm occurrence. The system becomes a conjunction of equations y = Σ_i α_{f,i}(x_i) + c_f, x = a (parameters), and y = y' (from p_j = q_j). This is a linear system over the finite abelian group (S, +) with coefficients in End(S, +).

Compute a decomposition (S, +) ≅ ⊕_{j ≤ ℓ} Z/q_j: present (S, +) by generators g_s (s ∈ S) and relations g_s + g_t − g_{s+t}, compute the Smith normal form of this |S|² × |S| integer relation matrix (Kannan–Bachem, polynomial time), and read off a basis and coordinates of every element. Each endomorphism α becomes an integer ℓ × ℓ matrix acting on coordinates (well defined modulo the q_j). The system becomes Σ_j A_{ij} X_j ≡ b_i (mod q), i.e. an integer system A X + Diag(q) Y = b in integer unknowns X, Y, which is solvable iff the original is. Its size is polynomial in the instance size and in log |S| ≤ ℓ log max q, and solvability over Z is decided by Smith normal form in polynomial time. Total time poly(|S|, instance size) = poly(N, instance size). ∎

## 2. Theorem 2 (independence of the device)

The proof of Theorem 1 shows: if M is abelian, BEX(M, D) ∈ P for every subalgebra device; if M is not abelian, BEX(M, D) is NP-complete for every subalgebra device, because every device eventually contains the finitely many witnesses of the term-condition failure. The answer depends only on M. ∎

## 3. Theorem 3 (box devices)

Let G = Ze ⊕ H and let some slice be M_{N_1} = {ke + h : k ∈ {−1, 0, 1}, h ∈ H'} with 0 ∈ H' ⊆ H (for G = Z^r ⊕ T with the box device, take N_1 = 1, e = first basis vector, H' = [−1,1]^{r−1} ⊕ T). Let π: G → Z be the projection onto the e-coordinate. The language is (+, −, 0) with parameters; the instance must have all variables and subterm values in the slice.

Reduction from positive 1-in-3 SAT (NP-complete, Schaefer). For every Boolean variable X take unknowns x, x̄ and the equation x + x̄ = e. For every clause (X, Y, Z) take an unknown w and the equations x + y = w, w + z = e. Set N = N_1.

- If σ is a 1-in-3 assignment, put x = σ(X)e, x̄ = e − x, w = x + y. All values lie in {0, e} ⊆ M_{N_1}, and all subterm values (x + x̄ = e, x + y = w, w + z = e) also lie in the slice.
- Conversely, given a solution, apply π, which is additive: π(x) + π(x̄) = 1 with π(x), π(x̄) ∈ {−1, 0, 1} forces π(x) ∈ {0, 1}. For a clause, π(x) + π(y) + π(z) = 1 with all three in {0, 1}, so exactly one is 1. Hence X ↦ π(x) is a 1-in-3 assignment.

So BEX(G, D) is NP-hard; it is in NP because the slices are polynomially coded. The unbounded existential problem over G (linear systems with integer coefficients and parameters in Z^r ⊕ T) is decided in polynomial time by Smith normal form, as in §1.

The same proof applies to any f.g. module over Z of positive rank (take e a generator of a free direct summand) and to any device that has such a slice. ∎

## 4. Theorem 4 (partial-slice criterion)

For any device, BEX restricted to a fixed N is CSP(T_N), where T_N is the relational structure on M_N whose relations are the graphs of the basic operations restricted to M_N (tuples whose arguments and value all lie in M_N) and all singletons. T_N is a core because of the singletons. If T_N has no Taylor polymorphism, CSP(T_N) is NP-complete by the Bulatov–Jeavons–Krokhin hardness theorem (Larose–Zádori Thm 2.3), so BEX is NP-complete.

In the box case of Theorem 3, the reduction above is a primitive positive construction of positive 1-in-3 SAT from T_{N_1}; since 1-in-3 SAT has no Taylor polymorphism and pp-constructions preserve height-one identities, T_{N_1} has none either, unconditionally. In particular the compatible Mal'cev operation m(x, y, z) = x − y + z of G, which is a polymorphism of the unbounded template, does not preserve the slice: m(e, −e, e) = 3e. This is the precise content of mechanism (L) of BooleanGadgetTransferLaw (5671756): the box removes the one polymorphism responsible for tractability. ∎

## 5. The new corollaries

- *Locally finite groups.* Groups form a congruence-permutable, hence congruence-modular, variety. An infinite locally finite group with a device of finite subgroups: P iff abelian. Non-abelian examples (finitary symmetric group on ℕ, Hall's universal locally finite group, any infinite locally finite simple group) are NP-complete; Q/Z and the Prüfer groups Z(p^∞), with the finite cyclic subgroups as device, are in P.
- *Locally finite rings.* A ring is abelian in the commutator sense iff it has zero multiplication (abelian ⇒ affine ⇒ multiplication bilinear and affine in each variable jointly ⇒ xy = 0). So every locally finite ring with nonzero multiplication (algebraic closure of F_p with a chain of finite subfields F_{p^{k_1}} ⊂ F_{p^{k_2}} ⊂ … as device, M_N the largest member of size ≤ N; the countable atomless Boolean ring with finite Boolean subrings, eventually constant sequences over F_q) is NP-complete.
- *Quasigroups and loops.* These have Mal'cev terms; abelian means x·y = a(x) + b(y) + c with automorphisms a, b of an abelian group (Larose–Zádori Cor. 3.17 for the finite case; the infinite locally finite case follows from Theorem 1 because each slice is a finite subquasigroup).
- *Lattices and Boolean algebras.* Congruence-distributive, so abelian only when trivial: every nontrivial locally finite lattice is NP-complete for every subalgebra device (Larose–Zádori Cor. 3.6 for the finite case).
