# Hilbert's tenth problem over Q^ab: local data, a local–global transfer law, and what it would imply

Status: written proof, not independently audited.

Notation. Q^ab is the maximal abelian extension of Q, equal to Q(μ_∞) (Kronecker–Weber). H10(K) is the set of
existential sentences of the ring language without parameters true in K; equivalently, the set of finite systems of
integer polynomial equations solvable in K. For a prime p fix an embedding Q̄ ⊂ Q̄_p and put

  A_p := Q̄ ∩ Q_p(μ_∞) = Q̄ ∩ Q_p^ab   (local Kronecker–Weber: Q_p^ab = Q_p(μ_∞)).

"Variety" means a separated scheme of finite type over a field; points are taken in the field named.

## 1. The local fields of Q^ab (proved)

**Proposition 1.** Let v be a place of Q^ab above the prime p. The henselization of (Q^ab, v) is isomorphic over Q^ab
to A_p (with the valuation induced from Q̄_p). Its residue field is F̄_p and its value group (normalised v(p) = 1) is
Γ_p = (1/(p−1))·Z[1/p]. Every archimedean completion of Q^ab is C; Q^ab has no orderings.

*Proof.* Choose the embedding Q̄ ⊂ Q̄_p inducing v. The henselization is the compositum Q^ab·H where H = Q̄ ∩ Q_p is
the henselization of Q at p. Each element of A_p lies in Q̄ ∩ Q_p(ζ_n) for some n, and Q̄ ∩ Q_p(ζ_n) = H(ζ_n) because
Q_p(ζ_n) is the completion of the henselian field H(ζ_n) and H(ζ_n) is algebraically closed in it (a henselian
field is relatively algebraically closed in its completion in characteristic 0). Hence A_p = ∪_n H(ζ_n) = H·Q^ab.
Residue field: ζ_m for p ∤ m gives every F_{p^k}. Value group: the ramification index of Q_p(ζ_{p^k m}) over Q_p is
(p−1)p^{k−1} for p ∤ m, so Γ_p = ∪_k (1/((p−1)p^{k−1}))Z. Q^ab contains i, so it is not formally real, and its
archimedean completions are C. ∎

**Proposition 2 (explicit local obstruction; in the spirit of Frey and Clark).** Let p be a prime and ℓ a prime with
ℓ ∤ p(p−1). The smooth plane curve C_{p,ℓ}: x^ℓ + p·y^ℓ + p²·z^ℓ = 0, of genus (ℓ−1)(ℓ−2)/2, has no A_p-point, hence
no Q^ab-point. Example: x³ + 2y³ + 4z³ = 0 (p = 2, ℓ = 3), a genus-one curve over Q with no Q^ab-point.

*Proof.* Γ_p/ℓΓ_p ≅ Z/ℓ because ℓ ∤ (p−1)p, and the class of 1 = v(p)
generates it. If (x:y:z) were a point with coordinates in A_p, not all zero, the three terms have valuations in the
classes 0, 1, 2 of Γ_p/ℓΓ_p (for nonzero coordinates), which are pairwise distinct since ℓ ≥ 3 (for ℓ = 2 the condition
ℓ ∤ p(p−1) never holds). The minimum valuation among the nonzero terms is attained once, so the sum is nonzero, unless
all coordinates vanish. ∎

Remarks. Frey proved that Q^ab is not PAC; Clark (arXiv math/0604263) gave curves over Q of every genus g ≥ 4 and genus
one with no Q^ab-points. Proposition 2 is a valuation-theoretic example of the same phenomenon and is likely folklore.
In the other direction, Q^ab has cohomological dimension 1 (class field theory; Serre, *Galois Cohomology* II.3.3,
used as cited), so Br of every finite extension vanishes, every conic and every quadric of dimension ≥ 1 has a
Q^ab-point, and every homogeneous space of a connected linear group has a point (Steinberg, used as cited).

**Proposition 3 (almost all places are free).** Let F ⊂ Q^ab be a number field and V a geometrically integral
F-variety. There is a finite set S(V) of primes, computable from equations for V, such that V has a smooth A_p-point at
every embedding F → A_p for p ∉ S(V).

*Proof.* Choose a dense open U ⊂ V smooth over F and a model 𝒰 over O_F[1/N] that is smooth with geometrically integral
nonempty fibres (generic smoothness and generic geometric integrality, EGA IV 9.7.7; N is computable by standard
constructive algebra: Jacobian minors and effective Noether irreducibility forms). Put S(V) = primes dividing N. For
p ∉ S(V) and any prime 𝔭 | p of O_F, the fibre 𝒰_𝔭 is a nonempty smooth variety over a finite field, so it has an
F̄_p-point; Hensel's lemma lifts it to a point over the henselization of the maximal unramified extension of F_𝔭, which
lies in A_p (Proposition 1: unramified roots of unity give the maximal unramified extension). ∎

**Proposition 4 (local H10 is uniformly c.e.).** The set {(p, φ) : φ ∈ H10(A_p)} is computably enumerable.

*Proof.* φ holds in A_p iff it holds in some H(ζ_n) iff it holds in Q_p(ζ_n) (a henselian field of characteristic 0 is
existentially closed in its completion). The existential theory of a finite extension of Q_p, given by a defining
polynomial, is decidable uniformly (Prestel–Roquette, theory of p-adically closed fields of given p-rank; used as cited).
Enumerate n and run the decision procedure. ∎

Also, H10(Q^ab) itself is c.e.: Root(Q^ab) is decidable (a number field is abelian iff its Galois closure has abelian
group, computable), and solvability in some abelian number field is enumerable.

## 2. The local–global hypothesis and the transfer law

**Hypothesis LGP_ab.** Every geometrically integral Q^ab-variety that has a smooth point over every henselization of
Q^ab (equivalently: over A_p at every embedding, for every p, and over C) has a Q^ab-point.

LGP_ab is the analogue, for the infinite family of local fields A_p, of the pseudo-S-adically closed property (Pop's
fields of totally S-adic numbers). Proposition 2 shows that the local conditions are genuinely restrictive, so LGP_ab
is strictly weaker than "Q^ab is PAC", which is false (Frey).

**Theorem 5 (transfer law, conditional on LGP_ab).** Assume LGP_ab. Then H10(Q^ab) ≤_T ⊕_p H10(A_p), the uniform join of
the local parameter-free existential theories. In particular, if the existential theories of the fields A_p are
decidable uniformly in p, then H10(Q^ab) is decidable.

*Proof.* Algorithm R(W, F): input a closed subscheme W of affine space defined over an abelian number field F; output
whether W(Q^ab) ≠ ∅. Compute the geometrically irreducible components C_1, …, C_r of W_Q̄ with their fields of definition
(number fields, computable). For each C = C_i:

(a) If the field of definition F_C of C is abelian (decidable), test the local condition for C over F_C: archimedean
places are automatic; for p ∉ S(C) it is automatic by Proposition 3; for each p ∈ S(C), ask the oracle the
parameter-free existential sentence
  ∃a [ g(a) = 0 ∧ ⋀_{σ ∈ Gal(F_C/Q)} ∃x_σ ( x_σ ∈ C^{σ}_{a} and some (n − d)-minor of the Jacobian is nonzero at x_σ ) ],
where F_C = Q(a), g is the minimal polynomial of a, the Galois conjugates of a are r_σ(a) with r_σ ∈ Q[t] (F_C/Q is
Galois), C^{σ}_{a} denotes C with a replaced by r_σ(a), d = dim C, and the Jacobian clause uses fixed generators of the
ideal of C (smoothness of a point of a geometrically integral variety is a finite disjunction of minor conditions).
Because F_C ⊂ Q^ab ⊂ A_p, the embeddings F_C → A_p are exactly the conjugates, so the sentence says that C has a smooth
A_p-point at every place above p. If the local condition holds, output YES (LGP_ab).
(b) Recurse on Sing(C) (if F_C abelian) and, if F_C is not abelian, on the intersection Z_C of the Gal(Q̄/Q^ab)-conjugates
of C. With F̃ the Galois closure of F_C over Q, these conjugates are the finitely many images of C under
Gal(F̃/F̃ ∩ Q^ab); F̃ ∩ Q^ab (the fixed field of the commutator subgroup of Gal(F̃/Q)) is computable, and Z_C is a
proper closed subset of C (C is not defined over Q^ab, so some conjugate differs from C) defined over the abelian
number field F̃ ∩ Q^ab.
Output YES iff some branch outputs YES.

Correctness. If a branch outputs YES, a point exists: by LGP_ab in (a), or by recursion since the subsets are inside W.
Conversely, let x ∈ W(Q^ab), x ∈ C. If C is not defined over Q^ab, x is fixed by Gal(Q̄/Q^ab), so x lies in every
conjugate of C, i.e. x ∈ Z_C. If C is defined over Q^ab and x is a singular point of C, then x ∈ Sing(C). Otherwise x is
a smooth Q^ab-point of C, which gives smooth points over every henselization, so the test in (a) succeeds. Termination:
each recursion strictly lowers dimension. ∎

**Corollary 6.** Under LGP_ab, H10(Q^ab) is decidable whenever the A_p are
uniformly existentially decidable. Since each H10(A_p) is c.e. (Proposition 4), what is missing is only the
co-enumerability of the local theories. Kartas (Decidability via the tilting correspondence, Algebra & Number Theory
2024) proves existential decidability of Q_p^ab relative to the existential theory of the perfect hull of F_p((t))
(used as cited; we did not check uniformity in p or the exact language). Thus: LGP_ab + Kartas's relative input with its
base case + uniformity in p ⇒ H10(Q^ab) decidable.

Contrapositive (unconditional dichotomy). An undecidability proof for H10(Q^ab) must either refute LGP_ab, i.e. exhibit
geometrically integral varieties with local points everywhere but no Q^ab-point, or show that the local existential
theories of the A_p are not uniformly decidable.

## 3. What LGP_ab would imply (reductions of known open problems to it)

**Theorem 7.** LGP_ab implies:
1. Q^ab is large (ample). [Open problem listed by Bary-Soroker–Fehm.]
2. Every smooth hypersurface of degree d in P^n over Q^ab with n ≥ d has a Q^ab-point (the smooth case of Lang's
   question whether Q^ab is C_1).
3. Z is not Diophantine in Q^ab, and Q^ab has no infinite proper Diophantine subfield.

*Proof.* (1) Let X be a smooth geometrically integral curve over Q^ab with a point P and Σ ⊂ X(Q^ab) finite. Each
henselization is henselian nontrivially valued, hence large (Pop), so P gives infinitely many local points, all smooth,
and X ∖ Σ still has smooth local points at every place; LGP_ab gives a point outside Σ.
(2) A_p is C_1: the henselian maximal unramified extension of Q_p is C_1 (Lang; isotropy is existential, and a
henselian field of characteristic 0 is existentially closed in its completion), and algebraic extensions of C_1 fields
are C_1 (Lang). C is C_1. On a smooth hypersurface every point is smooth; if n ≥ 2 and the hypersurface is smooth it is
geometrically integral. LGP_ab applies. (For n = 1, d = 1 trivial.)
(3) By (1) Q^ab is large and perfect; Fehm (arXiv 0811.2895) shows that a perfect large field has no infinite proper
existentially definable subfield; in characteristic 0 a Diophantine Z gives a Diophantine Q (quotients), contradiction. ∎

So LGP_ab is at least as hard as the largeness question for Q^ab and the smooth part of Lang's C_1 question; it is the
natural single hypothesis under which Q^ab joins the tame side (decidable H10, Z not Diophantine).

## 4. Status

- Propositions 1–4: proved (with cited standard inputs).
- Theorem 5 and Corollary 6: conditional on LGP_ab (and, for decidability, on uniform local existential decidability).
- Theorem 7: proved implications from LGP_ab.
- H10(Q^ab): open. LGP_ab: open; consistent with every obstruction we know (Frey, Clark, Ribet's finiteness of torsion
  over Q^ab, cd(Q^ab) = 1, infinite ranks over Q^ab).
