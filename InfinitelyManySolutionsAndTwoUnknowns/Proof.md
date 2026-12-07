# Counting integer solutions without finite-fold representations, and equations in two unknowns

Written proof, not independently audited. Informal mathematics; no computation.

Conventions. A polynomial f ∈ Z[x_1, …, x_m] (m varying) is an instance; R-solutions are zeros in R^m for R = N or Z. A *Diophantine representation* of A ⊆ N^j over R is P with a ∈ A ⟺ ∃ z ∈ R^k P(a, z) = 0; it is *finite-fold* (*single-fold*) if for every a the number of such z is finite (at most one).

## Part A. "Infinitely many solutions"

Let INF_R = {f : f has infinitely many R-solutions}.

**A1. PROVED.** INF_N and INF_Z are Π⁰₂: f ∈ INF ⟺ ∀B ∃x (|x| > B ∧ f(x) = 0).

**A2. PROVED.** Both are Σ⁰₁-hard: f(x) = 0 is solvable iff f(x) + 0·t has infinitely many solutions in (x, t). Hence FIN_R (finitely many solutions) is not c.e. (the qualitative statement is attributed to M. Davis, Proc. Amer. Math. Soc. 35 (1972), in the secondary literature; we did not re-read the paper).

**A3. PROVED. INF_N ≡_m INF_Z, by single-fold and finite-fold substitutions.**
(Z to N) Replace each integer unknown x_i by u_i − v_i with u_i, v_i ∈ N and add (u_iv_i)²: the N-solutions of f(u − v)² + Σ(u_iv_i)² = 0 are in bijection with the Z-solutions of f (exactly one of u_i, v_i is nonzero unless x_i = 0). Single-fold.
(N to Z) Replace each natural unknown x_i by a_i² + b_i² + c_i² + d_i² (Lagrange). Each x ∈ N has r_4(x) representations, 1 ≤ r_4(x) < ∞, so the number of Z-solutions is Σ_{x} Π_i r_4(x_i) over the N-solutions x: infinite iff the N-count is infinite. Finite-fold, not single-fold. □

**A4. CONDITIONAL on finite-fold representations over N.** If the universal c.e. relation has a finite-fold Diophantine representation over N, then INF_N and INF_Z are Π⁰₂-complete.
*Proof.* {e : W_e infinite} is Π⁰₂-complete. If t ∈ W_e ⟺ ∃z ∈ N^k P(e, t, z) = 0 with finitely many z for each (e, t), then P(e, ·, ·) has infinitely many N-solutions iff W_e is infinite. Transfer to Z by A3. □
So for Π⁰₂-completeness over Z, **finite-fold over N suffices; nothing single-fold over Z is needed.** The single-fold theorem recently announced over N (not checked here) would therefore settle INF_Z as well.

**A5. PROVED from a KNOWN theorem.** For exponential Diophantine equations (terms built with +, ·, and a^b with exponents in N), INF over N and over Z is Π⁰₂-complete, unconditionally.
*Proof.* Every c.e. set has a single-fold exponential Diophantine representation (J. P. Jones and Y. Matiyasevich, *Register machine proof of the theorem on exponential Diophantine representation of enumerable sets*, J. Symbolic Logic 49 (1984) 818–829). Run A4 with it. For Z-unknowns that occur in exponents, keep them in N via the same Lagrange substitution; A3 goes through verbatim. □
(The over-N statement is attributed in the secondary literature to a paper of P. Raatikainen; we could not access it and give the derivation instead.)

**A6. What an integer single-fold definition of N would add.** The sets EX_k(R) = {f : exactly k R-solutions} are, over N, classified by Davis's argument once single-fold representations exist. Transfer to Z with exact counts needs a *single-fold* Diophantine definition of N in Z: then N-unknowns become Z-unknowns without changing counts, and every exact-count classification over N holds over Z. With only Lagrange, counts are multiplied by Π r_4(x_i), which preserves "infinite" and "nonzero" but not "exactly k".

**A7. Obstructions to defining N in Z.**

**Theorem A7.1. PROVED (uses Siegel's theorem).** Every set S = {u ∈ Z : ∃z ∈ Z, Q(u, z) = 0} with one auxiliary unknown is the union of a finite set, finitely many residue classes (each infinite in both directions), and a set with O(√X) elements in [−X, X]. In particular N is not Diophantine over Z with one auxiliary unknown, and neither is any set of nonnegative integers with positive upper density.

*Proof.* If Q has a factor h(z) with an integer root, S = Z. Factors g(u) contribute finitely many u. A factor irreducible over Q but not absolutely irreducible has finitely many integer points (they lie on the intersection of distinct conjugate components). For an absolutely irreducible factor defining a curve C with infinitely many integer points, Siegel's theorem gives: genus 0 and at most two places at infinity. One place: it is Galois-stable, so the normalisation is A¹ over Q, and integer points are (U(t), Z(t)) with U, Z ∈ Q[t] and t in a set of rationals with bounded denominator. If deg U = 0, C is a vertical line (one u). If deg U = 1, u determines t, and {u : Z(t(u)) ∈ Z, t(u) admissible} is a finite union of residue classes (integer-valuedness of a rational polynomial is periodic). If deg U ≥ 2, at most O(√X) values with |u| ≤ X. Two places: if both are rational the integer points are finite (they come from units ±1 of Z up to bounded data); if they are conjugate over an imaginary quadratic field the integer points are finite (bounded unit group); if they are conjugate over a real quadratic field, integer points form finitely many orbits of a Pell unit, along which u is either constant or grows exponentially: O(log X) values. Residue classes are infinite in both directions, so S ⊆ N forces no residue classes, and then |S ∩ [0, X]| = O(√X). □

Known positive results for comparison: u ≥ 0 iff u = a² + b² + c² + d² (four auxiliaries, finite-fold), or u = a² + b² + c² + c (three, finite-fold; Gauss–Legendre). With two auxiliary unknowns: OPEN (not found in the literature we searched).

**Proposition A7.2 (symmetry obstruction). PROVED.** If Q(u, z) = Q(u, σz) for an integral automorphism σ of Z^k of finite order, the solutions over each u fall into σ-orbits, so a single-fold representation must have its unique witness σ-fixed for every u. For definitions u = F(z) with F a quadratic form, or a norm form, the substitution z ↦ −z fixes only z = 0; so such definitions are never single-fold (except at u = 0). Pell and Vieta families are infinite-fold (orbits of an infinite group). A single-fold definition of N in Z therefore needs an equation with no integral symmetry over u and finite fibres: OPEN; no such definition was found.

## Part B. Equations in two unknowns

Let D_2 = {f ∈ Z[x, y] : f(x, y) = 0 has an integer solution}.

**Theorem B1 (the two-unknown theorem; assembled from KNOWN results).** Decompose f over Q. Univariate and non-absolutely-irreducible factors contribute finitely many computable points. For each absolutely irreducible component C (affine plane curve), with normalisation of genus g and places at infinity P_1, …, P_s:
(a) g = 0: decidable (Siegel's classification; for s ≥ 3 Baker's method; D. Poulakis and E. Voskos, J. Symbolic Comput. 30 (2000), and P. Alvanos, Yu. Bilu, D. Poulakis, J. Théor. Nombres Bordeaux 21 (2009), for the explicit treatment).
(b) g = 1: decidable (A. Baker and J. Coates, Proc. Cambridge Philos. Soc. 67 (1970)).
(c) g ≥ 2 and the places at infinity form at least two Galois orbits over Q (Runge's condition): effective bound (C. Runge 1887; P. G. Walsh, Acta Arith. 62 (1992)).
(d) g ≥ 2 and some cover C′ → C unramified outside infinity has a unit group of rank ≥ 2 (Yu. Bilu, Israel J. Math. 90 (1995)); this contains Thue equations F(x, y) = m and superelliptic equations y^m = P(x) (A. Baker 1968, 1969).
(e) Every other component: decidable if effective Siegel ES(C) holds (a computable bound on the integer points of C). ES(C) follows from effective Mordell for C, which follows from the abc conjecture with explicit constants (N. Elkies, *ABC implies Mordell*, Int. Math. Res. Notices 1991).
Consequently: **D_2 is decidable if ES holds for plane curves of genus ≥ 2 outside (c)–(d); in particular under effective abc. Unconditionally, D_2 is decidable on all instances whose components fall under (a)–(d).**

**Corollary B2. PROVED from B1.** H10 for equations in two unknowns of degree ≤ 3 is decidable: every component has degree ≤ 3, hence genus ≤ 1. Degree 4 is the first open degree (a smooth plane quartic has genus 3, and its four points at infinity generically form one Galois orbit, so (c) and (d) fail).

**Proposition B3 (what decidability of D_2 gives back). PROVED.** If D_2 is decidable, then for every plane curve C, every modulus M and every residue class (r, s) mod M, it is decidable whether C has an integer point ≡ (r, s) (mod M): substitute x = Mx′ + r, y = My′ + s, which keeps two unknowns. Whether decidability of D_2 implies ES (computing all integer points) is OPEN: with two unknowns one cannot express "a point other than the ones found", because excluding a point needs an extra unknown.

**Remark B4 (degree three in many unknowns).** H10 for degree ≤ 2 is decidable (Siegel; Grunewald–Segal), for degree 4 undecidable (DPRM plus Skolem's reduction), and for degree 3 OPEN; degree 3 contains x³ + y³ + z³ = k. At fixed number n of unknowns, cubic equations are generically decidable for n ≥ 17 (package GenericDecidabilityOfStandardEncodings, Theorem 4.1).

## Weakest steps and what was not checked

1. Theorem A7.1 uses Siegel's theorem and the standard description of integral points on genus-0 curves with one or two places at infinity; the case split is written once.
2. B1 assembles cited theorems; Bilu's criterion is quoted from secondary statements, not re-read.
3. A5 quotes the Jones–Matiyasevich single-fold exponential representation.
4. Not checked: whether N is Diophantine over Z with two auxiliary unknowns; the announced single-fold theorem over N.
