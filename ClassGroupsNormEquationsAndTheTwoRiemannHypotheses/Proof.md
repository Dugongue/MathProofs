# Class groups, integral norm equations and Hilbert's tenth problem over number fields under the two Riemann hypotheses: proofs

Written proof, not independently audited; conditional results depend on the cited GRH statements.

## 0. The two hypotheses and the conventions

**(DGRH)** *Lean-verified Dirichlet GRH* (L. Alpöge with Claude, Lean proof of RH and GRH for Dirichlet L-functions,
November 2026; not human-checked). For every Dirichlet character χ, of any modulus, primitive or not, every zero of
L(s, χ) with 0 < Re s < 1 has Re s = 1/2.

**(ERH)** *Announced ERH* (L. Alpöge and coauthor, announced statements, December 2026, statement released without
proof). For every number field F there is an entire function Z_F with Z_F(s) = (s − 1)ζ_F(s) for Re s > 1, and every
zero of Z_F with Re s > 0 has Re s = 1/2.

Fidelity remarks on (ERH). (i) The statement only constrains zeros in Re s > 0; the zeros of ζ_F in Re s ≤ 0 are the
trivial ones, so (ERH) is exactly GRH for ζ_F in the critical strip, which is all that the explicit formulas below use.
(ii) s = 1 is removed through the factor s − 1. (iii) Nothing is stated about Hecke L-functions, Artin L-functions as
such, L(E, s) or automorphic L-functions; every use of such an L-function below is derived (Lemma 1.1) or flagged.

Notation. F a number field of degree n, Δ = |disc F|, r = r₁ + r₂ − 1, h = h_F, R = R_F, w = w_F, H the Hilbert class
field (wide, i.e. unramified at all places), Cl = Cl_F. Input size: F is given by a monic defining polynomial f ∈ Z[x];
s denotes the bit size of f, and log Δ ≤ poly(s). Computing O_F from f needs the largest square factor of disc f; in
the certificate statements below the certificate supplies the factorisation of disc f (primes with Pratt or AKS
verification), after which O_F, Δ, r₁, r₂, w are computed deterministically in polynomial time (round-two algorithm
given the factorisation; Buchmann–Lenstra). In deterministic statements we say "given O_F".

"Prime ideals of small norm" always means N𝔭 ≤ B_Δ := 12 (log Δ)².

## 1. What each hypothesis supplies

**Lemma 1.1 (ERH ⇒ GRH for finite-order Hecke L-functions; PROVED, no Artin holomorphy needed).** Assume (ERH). Let
χ be a nontrivial character of a ray class group Cl_𝔪(F) (a finite-order Hecke character). Then every zero of L(s, χ)
with 0 < Re s < 1 has Re s = 1/2.

*Proof.* Let K = F_𝔪 be the ray class field and χ* the primitive character inducing χ. By class field theory and the
Artin formalism for the abelian extension K/F, ζ_K(s) = ∏_ψ L(s, ψ*) over the characters ψ of Gal(K/F) ≅ Cl_𝔪(F),
with ψ* primitive (the Euler factor of ζ_K at 𝔭 equals the product of the Euler factors of the primitive characters:
this is the local statement that the inertia invariants of the regular representation of a finite abelian group are
the sum of the unramified characters). For ψ ≠ 1, L(s, ψ*) is entire (Hecke) and L(1, ψ*) ≠ 0; L(s, 1) = ζ_F(s) has
only the pole at 1. Let ρ be a zero of L(s, χ*) with 0 < Re ρ < 1. Every other factor is holomorphic at ρ, so
Z_K(ρ) = (ρ − 1)ζ_K(ρ) = 0 and by (ERH) for K, Re ρ = 1/2. Finally L(s, χ) = L(s, χ*) ∏_{𝔭 | 𝔪} (1 − χ*(𝔭)N𝔭^{−s}),
and the extra factors vanish only on Re s = 0. ∎

The same argument applied to ζ_F alone gives GRH for ζ_F. Note the lemma uses (ERH) for K, which is generally not
abelian over Q, even when F is: for F imaginary quadratic, H is a generalised dihedral extension of Q.

**Lemma 1.2 (DGRH ⇒ GRH for ζ_F and for genus characters, F abelian; PROVED).** Let F/Q be abelian and let G be the
genus field of F: the largest subfield of H that is abelian over Q (the compositum of all such fields; it is abelian
over Q). Assume (DGRH). Then (a) ζ_F satisfies GRH in the strip; (b) for every character χ of Cl that factors
through the Artin map Cl ↠ Gal(G/F), L_F(s, χ) satisfies GRH in the strip.

*Proof.* (a) ζ_F(s) = ∏ L(s, ψ) over the characters ψ of Gal(F/Q), each identified (Kronecker–Weber) with a primitive
Dirichlet character; the Artin Euler factor of a one-dimensional ψ at p is 1 exactly when ψ is ramified at p, which is
exactly when the primitive Dirichlet character vanishes at p, so the Artin L-function and the primitive Dirichlet
L-function coincide. Zeros in the strip of the product are zeros of a factor, because L(s, ψ) is entire for ψ ≠ 1 and
ζ(s) has only its pole at 1. (b) χ is a character of A = Gal(G/F) ⊆ Gal(G/Q), an abelian group. By Frobenius
reciprocity Ind_A^{Gal(G/Q)} χ = ⊕ ψ over the [F : Q] characters ψ of Gal(G/Q) restricting to χ, and Artin
L-functions are invariant under induction, so L_F(s, χ) = ∏_ψ L(s, ψ), a product of Dirichlet L-functions. Conclude
as in (a). ∎

**Limits.** For F abelian with Cl ≠ ker(Cl → Gal(G/F)), the characters of Cl not factoring through Gal(G/F) have
L-functions that are Artin L-functions of non-abelian (over Q) extensions; (DGRH) says nothing about them. For
quadratic F these are the dihedral (non-genus) class group characters, and Gal(G/F) ≅ Cl/Cl² for imaginary F (Gauss's
genus theory). So under (DGRH) alone the "class group" GRH input is available exactly on the genus quotient.

## 2. Small generators

**Theorem 2.1 (Bach 1990; KNOWN-IMPLICATION, now CONDITIONAL on ERH).** Assume (ERH). For every number field F, Cl is
generated by the classes of prime ideals of norm ≤ B_Δ.

*Proof.* Bach proves: if ζ_F and L(s, χ) satisfy GRH, then χ(𝔭) ≠ 1 for some 𝔭 with N𝔭 ≤ 12 (log Δ_χ)², where Δ_χ
= Δ · N(cond χ) (the explicit-formula positivity argument applied to Σ Λ(𝔞)(1 − Re χ(𝔞)) with a Fejér-type weight). For
an unramified χ (a character of Cl) the conductor is 1. A subgroup of Cl is proper iff some nontrivial character of
Cl is trivial on it. Lemma 1.1 supplies the hypothesis for all χ. ∎

**Proposition 2.2 (PROVED; CONDITIONAL on DGRH; routine).** Let F be abelian over Q. Assume (DGRH). Then the images
of the prime ideals of norm ≤ B_Δ generate Gal(G/F) (the genus quotient of Cl). In particular, for imaginary
quadratic F they generate Cl/Cl², and if Cl is 2-elementary they generate Cl.

*Proof.* Bach's argument for a single character χ uses GRH for ζ_F and L(s, χ) only. Lemma 1.2 gives both for every
χ factoring through Gal(G/F). The rest is as in 2.1. ∎

*Remark (value of 2.2).* The genus quotient is explicit without any hypothesis: the Artin symbol in Gal(G/F) ⊂ Gal(G/Q)
of an ideal 𝔞 prime to the conductor is determined by N_{F/Q}𝔞 modulo the conductor of G. So 2.2 adds only the
polylogarithmic generation range; genus obstructions to norm equations (Section 4) are unconditional.

## 3. Class numbers: which half needs which hypothesis

**Theorem 3.1 (Bach's Euler-product approximation; KNOWN-IMPLICATION).** If ζ_F satisfies GRH, then for every
0 < ε ≤ 1 the truncated Euler product of the residue κ_F = 2^{r₁}(2π)^{r₂} hR / (w√Δ) over the primes p ≤ X
approximates κ_F within a factor 1 + ε, for some X ≤ poly(log Δ, n, 1/ε) explicitly given (Bach, "Improved
approximations for Euler products", 1995; earlier Buchmann–Williams, Lenstra). The Euler factors for p ≤ X are
computable in deterministic polynomial time given O_F (factor f mod p by Berlekamp, p ≤ X small; p-maximal orders at
index divisors). Hence hR is computed within factor 1 + ε in time poly(s, 1/ε), given O_F.

For abelian F the hypothesis holds under (DGRH) (Lemma 1.2(a)); for general F under (ERH).

**Theorem 3.2 (lower bounds on h are certifiable under GRH for ζ_F alone; PROVED).** Assume GRH for ζ_F. There is a
deterministic verifier which, on input (f, m) with m in unary and a certificate of size poly(s), runs in time
poly(s, m) and accepts for some certificate iff h_F ≥ m. Hence:
(a) for abelian F, under (DGRH): "h_F ≥ m" ∈ NP (m unary); in particular "h_F = 1" ∈ coNP;
(b) for every F, under (ERH) for F itself (no Hecke L-function used) the same.

*Certificate.* The factorisation of disc f (to get O_F), and units u₁, …, u_r in compact representation (Thiel): each
u = ∏_{j=0}^{k} β_j^{2^{k−j}} with β_j ∈ F of polynomial size, presented together with the integral ideals
𝔟_j = (x_j), x_j = x_{j−1}² β_j, which Thiel's construction makes reduced (norm ≤ √Δ).

*Verifier.* (1) Check 𝔟_j = 𝔟_{j−1}² (β_j) for all j (ideal arithmetic in Hermite normal form, polynomial size since
the 𝔟_j are reduced) and 𝔟_k = O_F; this proves each u_i is a unit. (2) Compute the matrix (log|σ_ℓ(u_i)|), using
log|σ(u)| = Σ_j 2^{k−j} log|σ(β_j)| with σ(β_j) to polynomially many bits, and its regulator R′ within relative error δ;
reject if R′ is below an absolute positive lower bound for regulators (Zimmert; Friedman), i.e. if the units are
dependent. (3) Compute A with hR ∈ [A/(1 + ε), A(1 + ε)] (Theorem 3.1). (4) Accept iff
A / ((1 + ε)(1 + δ) R′) > m − 1.

*Soundness.* If the u_i are independent then R′_true = k R with k = [O_F^× : ⟨μ_F, u_i⟩] ≥ 1 an integer, so R ≤ R′_true.
Acceptance gives h = hR/R ≥ A/((1 + ε)R) ≥ A/((1 + ε)R′_true) > m − 1 (after absorbing δ), so h ≥ m since h is an integer.

*Completeness.* Take a system of fundamental units; Thiel proved unconditionally that it has a compact representation
of size (log Δ)^{O(1)} (polynomial in s). Then k = 1 and A/((1 + ε)(1 + δ)R′) ≥ h/((1 + ε)²(1 + δ)²) > m − 1 as soon as
(1 + ε)²(1 + δ)² < m/(m − 1); take ε, δ = 1/(8m). By Theorem 3.1 the cost is poly(s, m). ∎

*What is not reached.* The reverse half ("h ≤ m", hence exact h, PIP, and the class group) needs a certificate that
some explicit set of ideals generates Cl, i.e. Theorem 2.1, i.e. GRH for the non-genus Hecke L-functions. Without it,
the relation lattice exhibited by a prover bounds only |⟨S⟩|, and the ratio of h′R′ to hR is
[Λ_S : Λ′][O^× : U′]/[Cl : ⟨S⟩], which cannot be pinned to 1 (an index-2 subgroup with complete relations and a
compensating unit index 2 is indistinguishable). So under (DGRH) alone, for abelian F, the class number is certified
from below only. For imaginary quadratic F the precision needed to compute h exactly from Theorem 3.1 alone is
ε < 1/(2h), i.e. X polynomial in h ≈ √Δ, which is exponential.

**Theorem 3.3 (Thiel 1994/95; Hafner–McCurley 1989; Buchmann 1990; KNOWN-IMPLICATION, now CONDITIONAL on ERH).**
Assume (ERH). For every number field F: verifying the class number, the class group structure, discrete logarithms in
Cl, and principality of an ideal are in NP ∩ coNP (Thiel; principal ideal testing is in NP unconditionally). For
imaginary quadratic fields the class group is computable in rigorous expected subexponential time L_Δ[1/2, √2 + o(1)]
(Hafner–McCurley). The GRH inputs used are exactly Theorem 2.1 (Hecke characters of Cl, via Lemma 1.1 applied to H) and
Theorem 3.1 (ζ_F), both supplied by (ERH).

*Proof of the reduction.* Thiel's certificate: S = primes of norm ≤ B_Δ, relations ∏𝔭^{e} = (α) with α compact,
units compact; the verifier computes h′R′ = |Z^S/Λ′|·R′ ≥ |⟨S⟩| R = hR (Theorem 2.1 gives ⟨S⟩ = Cl), and compares
with A of Theorem 3.1 at ε < 1/3: the integer ratio h′R′/(hR) is then < 2, hence 1, so Λ′ and U′ are complete.
Thereafter discrete logarithms and principality follow by linear algebra over Z (Smith normal form) on certified
relations. ∎

## 4. Integral norm equations: a decidable fragment of H10(O_F)

NORM: given f (defining F) and a ∈ Z∖{0}, decide whether there is x ∈ O_F with N_{F/Q}(x) = a.
This is a positive-existential single-equation problem over Z (in n unknowns, the coordinates of x in an integral basis);
it is decidable (Siegel; class group and units), whereas H10(O_F) is undecidable for every F (Koymans–Pagano;
Alpöge–Bhargava–Ho–Shnidman), unconditionally.

**Theorem 4.1 (NORM ∈ NP; KNOWN for quadratic F by Lagarias 1979–80, general case follows from Thiel; unconditional).**
*Certificate:* the factorisation of disc f; an integral ideal 𝔞 of norm |a| in Hermite normal form; a generator x of 𝔞
in compact representation with intermediate reduced ideals; if needed a compact unit u of norm −1. *Verification*: as
in step (1) of Theorem 3.2 with final ideal 𝔞 instead of O_F, plus the sign of N(x) = ∏_{real σ} sign σ(x) · |a|.
*Existence:* every principal ideal 𝔞 has a generator with compact representation of size poly(log Δ, log N𝔞) (Thiel;
Buchmann–Thiel–Williams), and units of norm −1, if any exist, appear among the fundamental units or their products
with −1, which have compact representations. ∎

**Theorem 4.2 (co-certificates for NORM; PROVED, CONDITIONAL on ERH).** Assume (ERH). For fixed n and k, the
restriction of NORM to fields of degree n and integers a with ω(a) ≤ k is in NP ∩ coNP.

*Proof.* NP: Theorem 4.1. coNP certificate for a no-instance: (i) the factorisation of a and of disc f with primality
certificates; (ii) for each p | a, the prime ideals above p with ramification indices and residue degrees (factor f
mod p, irreducibility of each factor checked by Rabin's deterministic gcd test; at index divisors use the p-maximal
order); (iii) Thiel's certificate of Cl, units and their norms (Theorem 3.3, needs ERH); (iv) for each 𝔭 | a a relation
expressing 𝔭 in the certified generators (an NP-type relation with a compact α). The verifier enumerates all ideals 𝔞
of norm |a|: for each p | a with v = v_p(a), the solutions of Σ_{𝔭|p} f_𝔭 e'_𝔭 = v, at most C(v + n − 1, n − 1)
≤ (v + n)^n many, so ≤ (log₂|a| + n)^{nk} = poly in total. For each it computes the class of 𝔞 from (iv) and checks
that either the class is nontrivial, or it is trivial and every generator has norm of the wrong sign (the sign of
N(generator) is determined up to the norms of units, which (iii) lists). Correctness: x exists iff some 𝔞 of norm |a|
is principal with a generator of norm a. ∎

*Remarks.* (1) Without the bound on ω(a): NORM is equivalent, given the data (i)–(iv), to a signed knapsack in the
finite abelian group Cl: for quadratic F, choose for each split p | a an integer t_p ∈ {−v_p, −v_p + 2, …, v_p} with
Σ t_p [𝔭_p] = c₀ (inert primes impose parity, ramified primes contribute a fixed class c₀), plus the sign
condition. Whether this restricted knapsack is NP-hard (for D part of the input) is OPEN; we found no reference
settling it. (2) Under (DGRH) alone and F abelian, the genus part of the obstruction is decided unconditionally by
the norm residue of a modulo the conductor of G, and the remaining obstruction lives in ker(Cl → Gal(G/F)); no coNP
certificate for that part is available from (DGRH). (3) The rational version (x ∈ F) is decided by local
conditions and a finite Brauer–Manin computation (Hasse norm theorem for cyclic F; Sansuc for norm-one tori); no
GRH is involved, only factorisation, which a certificate supplies.

## 5. Definability: neither hypothesis moves anything

**5.1 (KNOWN; unconditional).** Z is Diophantine in O_F for every number field F (Koymans–Pagano 2024; Alpöge–Bhargava–
Ho–Shnidman), so H10(O_F) is Σ₁-complete. The earlier conditional routes assumed the finiteness of 2-primary
Tate–Shafarevich groups (Mazur–Rubin 2010), automorphy and the rank part of BSD for L(E, s) (Murty–Pasten 2018), or
other elliptic-curve hypotheses; none assumed GRH for Dedekind or Dirichlet L-functions. So no H10(O_F) statement
is upgraded by either hypothesis.

**5.2 (H10 over number fields as fields).** The project's open case is H10(F) for number fields F other than Q.
The available route (Pasten–Vidaux, using Bhargava–Burungale and abc over F; the abc input is announced) needs an
elliptic curve E over Q (or over subfields) with 0 < rank E(Q) = rank E(F). For abelian F, rank E(F) − rank E(Q) =
Σ_{χ ≠ 1} rank E(F)^χ, and Kato's theorem makes E(F)^χ ⊗ Q = 0 when L(E, χ, 1) ≠ 0. The missing input is therefore
**non-vanishing at the centre** of twisted L-functions L(E ⊗ χ, s) for one suitable E and the fixed characters χ of F.
Neither (DGRH) nor (ERH) concerns these L-functions; and even GRH for L(E ⊗ χ, s) itself would place zeros on the
critical line, which contains the centre, so it does not exclude L(E ⊗ χ, 1/2) = 0. GRH-based one-level density results
give non-vanishing on average over families, but the families available vary χ (hence F) for fixed E, or vary E
without control of a fixed χ; neither is supplied here. Conclusion: no field-law open case (number fields of
degree ≥ 3 without a rank-stable curve, Q^ab, F_p(t)) moves under either hypothesis. For F_p(t) the relevant Riemann
hypothesis (Weil) is already a theorem.

**5.3 (where GRH genuinely enters H10-type questions over number fields).** Only in complexity: the decidable
fragments whose decision procedures need class groups and units (integral norm-form equations, principal-ideal
questions, unit equations of norm type), Sections 3–4; and in deterministic root extraction modulo primes, used by the
point-finding versions of Hasse-principle procedures (quadrics and conics over Q: least quadratic non-residue bound of
Ankeny–Bach, which uses GRH for the real Dirichlet character and so holds under (DGRH)).

## 6. Self-check (adversarial, once)

- Lemma 1.1: the product formula for ζ_K is over primitive characters; checked. Holomorphy of the other factors at ρ:
  only ζ_F has a pole, at s = 1, and ρ ≠ 1 since 0 < Re ρ < 1. Uniformity: (ERH) is quantified over all number fields,
  so K = ray class field is covered.
- Theorem 3.2: the verifier never needs to know h or the index k; soundness uses only R ≤ R′_true and the upper half of
  Theorem 3.1. Effectivity: Theorem 3.1 gives explicit X. The unit check is exact (ideal arithmetic), the regulator is
  numerical but only needs relative precision δ = 1/(8m) and the absolute lower bound to exclude dependence.
  Weakest step: Thiel's unconditional polynomial bound for compact representations of a fundamental system (cited,
  not re-derived).
- Theorem 4.2: the enumeration bound (log|a| + n)^{nk} is polynomial only for fixed n and k; with n growing it is
  not, so the theorem is stated for fixed n only.
- Section 5.2: the claim is about the known route, not an impossibility theorem.
