# The alternating two-edge path interprets divisibility arithmetic: proofs

Status: informal, not independently audited. Everything here is elementary. The decidability of positive existential (ℤ; +, |) (Bel'tyukov 1976; Lipshitz, Trans. AMS 1978) is cited by name, not opened, and is used only in remarks, never in a proof.

## 0. Setting

Rows x and columns y are vectors in ℤ³. The two observations are the Plücker coordinates

  ω12(x, y) = x1y2 − x2y1,  ω23(x, y) = x2y3 − x3y2.

An instance has unknown rows, unknown columns, constant rows and columns, and one-term equations ω(x, y) = κ (ω ∈ {ω12, ω23}, κ ∈ ℤ). This is Example 3.2 of DualPairingCriterionForRankTwoBlocks: coordinate 2 is readable on both sides, coordinates 1 and 3 are trapped, and the dual pairing of the readable functionals vanishes (λ*(e2*, e2*) = 0), so the universality theorem of that package does not apply. Its status was open.

Write det(a, b) = a1b2 − a2b1 for a, b ∈ ℤ². For a vector x put x^{12} = (x1, x2) and x^{23} = (x2, x3). Then ω12(x, y) = det(x^{12}, y^{12}) and ω23(x, y) = det(x^{23}, y^{23}). The common coordinate x2 is the *register* of x.

## 1. World splitting

### Proposition 1.1
An instance is solvable iff there are integers r_z (one for each unknown z) such that both of the following rank-two determinant systems are solvable: the *12-world*, consisting of the ω12-equations with every unknown z replaced by a vector (t_z, r_z) ∈ ℤ² with t_z unknown; and the *23-world*, consisting of the ω23-equations with z replaced by (r_z, t′_z), t′_z unknown.

*Proof.* ω12 and its constant-vector equations involve only coordinates 1, 2; ω23 only coordinates 2, 3. So x1 occurs only in the 12-world and x3 only in the 23-world. Given the common values x2 = r_x the two worlds are independent. ∎

So the alternating path is the problem of *gluing two rank-two determinant completions along their registers* (second coordinates in one world, first coordinates in the other). Each world alone is integer rank-two completion, decidable and NP-complete (RankLawForIntegralBilinearForms Thm 1.1; prior art ManinAIFrontiers/completion). The registers are what the gluing exposes.

## 2. Gadgets

All gadget vectors are fresh unknowns unless stated. "Register of z" means z2.

**Pins.** A constant column c = (0, 0, 1) gives ω23(x, c) = x2, and c = (0, 1, 0) gives ω23(x, c) = −x3. So x2 and x3 of a row can be pinned to any integer. For columns, the constant rows (0, 0, 1) and (0, 1, 0) give ω23((0,0,1), y) = −y2 and ω23((0,1,0), y) = y3.

**Ports.** A *port* is an unknown vector whose coordinate 3 is pinned to 1. Its coordinate 1 is not touched by any pin, so it is free for 12-world gadgets.

### Lemma 2.1 (links)
For a row port x and a column port y, ω23(x, y) = x2 − y2. If instead y3 is pinned to −1, ω23(x, y) = −x2 − y2. So the equation ω23(x, y) = κ forces y2 = x2 − κ, or y2 = −x2 − κ. Chains of links copy a register, add a constant to it and negate it, from rows to columns and back, any number of times (a column port may be linked to several row ports).

*Proof.* Direct. ∎

### Lemma 2.2 (divisibility)
Let x, z be row ports and y a column port, with z2 pinned to 1. The two equations

  ω12(x, y) = 0,  ω12(z, y) = 1

are solvable (in the free coordinates x1, y1, z1) iff y2 | x2.

*Proof.* Put a = (x1, x2), b = (y1, y2), c = (z1, 1). If det(c, b) = 1 then b is primitive. If det(a, b) = 0 and b is primitive then a = t b for an integer t, so y2 | x2 (with 0 | x2 meaning x2 = 0). Conversely, if x2 = t·y2, take b = (−1, y2) (primitive), z1 = 0 (det((0, 1), (−1, y2)) = 0·y2 − 1·(−1) = 1), and a = t b (det(a, b) = 0); a has second coordinate t y2 = x2. ∎

### Lemma 2.3 (the block identity for ω12)
Let R1, R2 be row ports and C1, C2 column ports, with 12-views (X_i, s_i) and (Y_j, σ_j). Let K be an integer 2×2 matrix with det K = 1. Then the four equations ω12(R_i, C_j) = K_ij are solvable in the free coordinates X_i, Y_j iff gcd(s1, s2) = 1, and in every solution

  (σ1, σ2) = ε·(s2, −s1)K  for some ε ∈ {1, −1}.

Moreover, for every coprime (s1, s2) and each sign ε there is a solution.

*Proof.* Let ℛ be the matrix with columns (X_1, s_1), (X_2, s_2) and 𝒞 the matrix with columns (Y_1, σ_1), (Y_2, σ_2). With J = (0 1; −1 0), det(a, b) = aᵀJb, so the equations say ℛᵀJ𝒞 = K. Taking determinants (det J = 1): det ℛ · det 𝒞 = 1, so δ := det ℛ = ±1. Hence gcd(s1, s2) divides δ, so gcd(s1, s2) = 1. Then 𝒞 = J^{−1}ℛ^{−T}K, and ℛ^{−T} = δ^{−1}(s2 −s1; −X2 X1), J^{−1} = (0 −1; 1 0), so

  J^{−1}ℛ^{−T} = δ^{−1}(X2 −X1; s2 −s1),

whose second row is δ^{−1}(s2, −s1). The second row of 𝒞 is (σ1, σ2) = δ^{−1}(s2, −s1)K, and δ^{−1} = δ = ε.

Conversely, given coprime s1, s2 and ε, choose integers X1, X2 with X1s2 − X2s1 = ε, and put 𝒞 := J^{−1}ℛ^{−T}K. Since δ = ε = ±1, ℛ^{−T} is integral, so 𝒞 is integral, and ℛᵀJ𝒞 = K. ∎

### Lemma 2.4 (coprime addition)
There is a fixed gadget with three distinguished registers u, v (rows) and w (column) that is solvable iff gcd(u, v) = 1 and w = u + v.

*Proof.* Use two blocks of Lemma 2.3, with K = (1 1; −1 0) and K′ = (1 0; −1 1) (both of determinant 1). Their row registers are linked copies of u, v (Lemma 2.1: two links through a fresh column port, shift 0). For K: (s2, −s1)K = (s1 + s2, s2), so the block outputs (σ1, σ2) = ε(u + v, v). For K′: (s2, −s1)K′ = (s1 + s2, −s1), so it outputs (σ′1, σ′2) = ε′(u + v, −u). Add the links σ2 = v (copy of v), σ′2 = −u (negated copy of u, Lemma 2.1), and σ1 = σ′1, and let w be a copy of σ1.

Soundness: gcd(u, v) = 1, so u and v are not both 0. If v ≠ 0, σ2 = εv = v forces ε = 1 and σ1 = u + v. If u ≠ 0, σ′2 = −ε′u = −u forces ε′ = 1 and σ′1 = u + v. In either case w = σ1 = u + v (using σ1 = σ′1 when v = 0).
Completeness: take ε = ε′ = 1 in both blocks. ∎

## 3. General addition from coprime addition

### Lemma 3.1
Let A(u, v, w) mean gcd(u, v) = 1 and w = u + v. For all integers x, y, z:

  z = x + y  ⟺  ∃a, p, q: A(x, a, p) ∧ A(q, a, y) ∧ A(p, q, z).

*Proof.* (⇐) p = x + a, y = q + a, z = p + q = x + a + y − a = x + y.

(⇒) Given x, y, put S = x + y; we need a with gcd(x, a) = gcd(y, a) = 1 (note gcd(q, a) = gcd(y − a, a) = gcd(y, a)) and gcd(x + a, y − a) = 1; then p = x + a, q = y − a work.

*Case x = 0:* a = 1. *Case y = 0:* a = 1 (then gcd(x + 1, −1) = 1). *Case S = 0, x ≠ 0:* a = −1 − x: gcd(x, −1 − x) = 1, gcd(y, a) = gcd(−x, −1 − x) = 1, x + a = −1.
*Case x, y, S ≠ 0:* take a = 1 − x + mS with m to be chosen. Then x + a = 1 + mS and y − a = (1 − m)S − 1; their sum is S, so any common divisor divides S and 1 + mS, hence 1. Next, gcd(a, x) = gcd(1 + my, x) (as S ≡ y mod x) and gcd(a, y) = gcd(1 − (1 − m)x, y). For a prime p dividing both x and y both expressions are ≡ 1 mod p. For p | x, p ∤ y, the condition p | 1 + my holds for exactly one residue of m mod p; for p | y, p ∤ x, the condition p | 1 − (1 − m)x holds for exactly one residue of m mod p. Each of the finitely many primes dividing xy excludes at most one residue class of m modulo p (leaving at least one class even for p = 2), so by the Chinese remainder theorem some m avoids all of them. ∎

## 4. The interpretation

### Theorem 4.1
There is a linear-time translation φ ↦ I_φ from positive existential sentences of (ℤ; +, |, 0, 1) to instances of the alternating two-edge path such that φ is true iff I_φ is solvable.

*Proof.* Write φ (after the usual flattening, linear in size) as ∃x̄ ⋀ atoms of the forms x = c (c ∈ ℤ), x + y = z, x | y. Disjunctions are not needed for "positive existential" in prenex conjunctive form after distributing; if φ contains disjunctions, translate each disjunct (this is the standard reduction; for the hardness statement conjunctions suffice). Give every variable a home row port. Translate:
- x = c: pin the register of the home port to c.
- x | y: Lemma 2.2 with fresh ports: the lemma's column port carries a linked copy of the divisor x, its row port a linked copy of the dividend y (the lemma reads "column register divides row register").
- x + y = z: Lemma 3.1, introducing fresh variables a, p, q with home ports, and three coprime-addition gadgets (Lemma 2.4), whose distinguished registers are linked copies.
Every gadget uses fresh vectors; every vector is a port; the 12-world coordinates of every vector belong to exactly one gadget, and the 23-world is used only for pins and links (Lemma 2.1), whose third coordinates are pinned to ±1. By Lemmas 2.1–2.4 and 3.1, a solution of I_φ restricts on the home registers to a satisfying assignment of φ, and every satisfying assignment extends to a solution (each gadget's completeness clause provides the free coordinates, and links are satisfied by construction). ∎

### Corollary 4.2
(a) The alternating two-edge path is NP-hard (integer linear feasibility is the fragment with + and constants).
(b) It pp-defines non-semilinear relations on registers: {(x, y) : x | y} is not definable in Presburger arithmetic. So no decision procedure that keeps answer sets semilinear (Presburger, finite automata on registers) can work; any decision procedure must contain a decision procedure for positive existential (ℤ; +, |).
(c) Pulling back along surjections and restricting to realisable subspaces (the lifting argument of PortNumberOfBilinearInterfaces Thm 2.1, not re-proved here) transfers Theorem 4.1 to every one-term family that contains the alternating two-edge path as such a minor; for instance the separate observation of the three Plücker coordinates in a sub-configuration where the third coordinate ω13 is never used.

## 5. What this says about the necessity theorem

1. **λ* = 0 is not "linear".** The isotropic block of DualPairingCriterion Prop. 1.1 with K = κI only copies. With other right sides K (det K = ±1), the same block adds coprime registers (Lemma 2.3), and an isotropic gate with a constant partner divides (Lemma 2.2). So the isotropic side carries addition and divisibility at once.

2. **What it cannot carry, conjecturally, is multiplication.** The companion package IsotropicBlocksAreLocallyTame proves that every single isotropic gate and every isotropic block defines on registers only relations that are positive existentially definable in (ℤ; +, |) (finite unions of linear maps with gcd side conditions), while every anisotropic block (λ* ≠ 0) defines the bilinear product relation. Theorem 4.1 shows that this local upper bound is attained globally.

**Tameness conjecture (corrected necessity).** For a one-term family over ℤ in which every readable pair of every rank-two form is isotropic (λ* = 0), no carrier has two readable directions on one side, and which is untwisted: every pp-definable relation on registers is positive existentially definable in (ℤ; +, |), uniformly and effectively. Consequently such families are decidable (Bel'tyukov–Lipshitz).

Evidence: proved for split untwisted families (no registers at all: UntwistedSplitInterfacesAreDecidable Thm 3.1); proved locally (companion package); the lower bound is attained (Theorem 4.1). By Proposition 1.1, for the alternating path the conjecture is equivalent to: *the set of register tuples of a rank-two integer completion instance is effectively positive existentially definable in (ℤ; +, |)* (the "register shadow"). We could not prove this: shared trapped coordinates along cycles of the instance produce, over ℚ, polynomial relations of higher degree among registers, which integrality collapsed in every case we checked but for which we have no general argument.

3. **The boundary must look like this.** If the conjecture fails, the failure is a pp-definition of multiplication on registers from glued rank-two completions; since each world is decidable and each local gadget is tame, it would have to come from a global cycle effect. If it holds, the law becomes a sharp trichotomy on the readable side: no registers (split; rational constraints in GL_2(ℤ)), isotropic registers (divisibility arithmetic), anisotropic registers (the ring).

4. **The one-sided cell.** For u·(v1, v2), u·(v3, v2) on ℤ² × ℤ³ the same world splitting holds when the rows used with the two forms are disjoint (each world is then rank-two completion and the columns share the register v2). We did not find three-register addition there: rows have no readable functional, so blocks with free rows constrain registers only through a hidden row functional, and blocks with pinned rows force a bounded determinant. The registers there carry divisibility x | κ − s but, as far as we found, no 3-variable linear relation. Whether the one-sided cell interprets ∃(ℤ; +, |) is open.
