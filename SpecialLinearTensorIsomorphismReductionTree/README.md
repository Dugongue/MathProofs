# The reduction tree of special-linear tensor isomorphism (OQ 1.9)

Status: **informal, not independently audited.** Written proofs for the new edges. Cited edges are rechecked at the level of the statement used. **Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135) remains open.** It asks whether special-linear 3-tensor isomorphism TI_SL reduces in polynomial time to ordinary tensor isomorphism TI over the same field.

## The problem and its status

TI_SL asks whether T′ = (g_1, g_2, g_3)·T with every det g_i = 1. TI ≤ TI_SL holds by zero padding, so "equal" is the same as "TI_SL ≤ TI". No 2025–2026 source settles the question or a special case.

This repository already has:
- barriers: Theorem G (model S), Theorem M5 (algebraic covariants), the containment and covariant-mark models;
- a conditional form: charge pseudorandomness;
- positive classes: torus and two-commutative-mode classes;
- the algebraic side: gcd D_n = 1.

This package arranges all of it, plus new edges, into one explicit decomposition tree. Each edge carries a theorem. The tree ends in a residual "speck".

## The tree

```
OQ 1.9 (all formats, all q)
├─ q = 2 ............................................ CLOSED (SL = GL)
├─ T = 0 or a mode of dimension 1 .................... CLOSED (rank + det ratio, P)
├─ non-concise .............. ≡ partial-SL TI^{S′} on the concise core (exact, P)
│   └─ partial SL (S ≠ all) ......... pure Kummer ∏ F*/F*^{n_i};
│                                     CLOSED if gcd(n_i, q−1) = 1 on S
├─ concise cube of minimal rank n .... CLOSED (Jennrich + Kruskal, Las Vegas, no oracle)
├─ search + algebraic stabiliser classes; cited torus / two-mode / char-p classes .. CLOSED
├─ Kummer-free formats (cube with gcd(n,q−1)=1; pairwise coprime) ≡ GEO (all inputs)
└─ everything else ≡ GEO ∧ KUM                         (splitting theorem, all inputs)
     │  measure node (n ≥ 8): non-rigid orbits are negligible
     └─ rigid core: TI_SL = TI ∧ [π = 1] ∧ [d₁ ∈ F*ⁿ] ∧ [d₂ ∈ F*ⁿ]
          ├─ GEO_ae: π(g₀) = 1;  for q ≫ deg f: f(T′) = f(T), f of weight prime to q−1
          │     small q: bounded character group (q = 3: one bit)
          ├─ KUM_ae (only if γ = gcd(n,q−1) > 1): d₁ an n-th power; q ≤ poly: one character
          ├─ sufficient: rigid search-to-decision ⟺ TI_⊆|rigid ≤ TI ⇒ both leaves
          └─ separations: KUM ↛ GEO by algebraic constructions (Kummer conservation);
                          neither leaf in model S (Thm G) / S+_alg (Thm M5);
                          no oracle-free GEO under PRA; a "no" answer ⇒ P ≠ NP
```

## Results

| Edge / theorem | Statement | Status |
|---|---|---|
| Routing lemma | Branches combine only if they are routable or self-certifying. Rigidity is not known to be routable, so it is a measure node. | proved |
| F2 | Over F_2, TI_SL = TI. | proved |
| Z | A mode of dimension 1: TI^S in deterministic polynomial time. Conditions: rank, and det N′/det N ∈ F*^r or = 1. | proved |
| C | Non-concise modes are free: TI^S(T,T′) ⟺ TI^{S′} on the concise cores. | proved (ScalarAbsorptionLawForSpecialLinearOrbitProblems) |
| P | Partial SL is pure Kummer; equals TI when gcd(n_i, q−1) = 1 on S. | proved (same) |
| M | Concise n×n×n tensors of F_q-rank n: Aut(⟨n⟩) = diagonal triples with ABC = I, extended by S_n. det Aut = {XYZ = ±1}. TI_SL ⟺ π(h) = ±1 for the computed transporter h. Las Vegas polynomial time, recognisable, no oracle. | proved |
| A | Classes with computable transporter and algebraic stabiliser are closed. The cited torus, two-mode and char-p classes are closed or self-certifying. | proved / cited |
| K | Kummer-free formats: TI_SL ⟺ ∃ transporter with π_fmt = 1, for every tensor. | proved |
| **Splitting theorem 3.1** | For every format and q: OQ 1.9 ⟺ [GEO ≤ TI] ∧ [KUM ≤ TI]. GEO is "∃ transporter with π_fmt = 1". KUM is TI_SL under that promise. PSL ≤ TI_SL with gcd(n,q−1)² queries on the same first tensor. | proved |
| R, CP | n ≥ 8: non-rigid tensors are negligible. On the rigid core, OQ_ae ⟺ ¬CP. | cited |
| RS | Rigid core: TI_SL = TI ∧ π = 1 ∧ d₁, d₂ ∈ F*ⁿ. KUM_ae reduces to the single test on d₁ by mode transposition. | proved |
| F | GEO_ae ⟺ f(T′) = f(T) for an invariant of weight prime to q−1, valid only where f(T) ≠ 0. That set is almost everything only for q ≫ dn (Schwartz–Zippel), so the invariant form of GEO is a large-field statement. | proved, given CoprimeInvariantDegreesOfCubeTensors Thm 2 |
| 6.1 | For q ≤ poly(n): C = Q^ ⟺ (κ₀,1,1) ∈ C ∧ G^ ⊆ C. The Kummer symbol of d₁ already yields π mod F*^γ. KUM is one character; GEO is the ℓ-primary parts of π above v_ℓ(γ). | proved, given CP Thm 3 |
| S2D | Rigid search-to-decision (⟺ TI_⊆\|rigid ≤ TI) implies both leaves. No discrete logarithm is needed. | cited (ContainmentConstrainedTensorIsomorphism) |
| Separations | Kummer conservation; Theorem G; Theorem M5; PRA ⇒ no oracle-free GEO; CP ⇒ P ≠ NP. | cited |

## The speck

> On almost every orbit (n ≥ 8), Open Question 1.9 is equivalent to two statements about generic tensors, given a TI oracle:
> - **GEO:** decide whether a transporter's determinant product d₁d₂d₃ equals 1. Over large fields this is one invariant-equality test f(T′) = f(T), with f of weight prime to q − 1.
> - **KUM:** only when gcd(n, q−1) > 1, decide under d₁d₂d₃ = 1 whether d₁ is an n-th power.
>
> Every other branch is closed, equivalent to one of these, or negligible.

In the worst case the same two problems, GEO and KUM, are the whole question (splitting theorem), but there they still range over all concise tensors outside the closed routable classes.

## Honest scope

- **Not solved.** No leaf is closed: GEO and KUM are open on the generic core. An unconditional negative answer would prove P ≠ NP (ChargePseudorandomnessForSpecialLinearTI, Proposition 5).
- **Worst case.** The worst-case tree does not shrink to the generic core. Non-rigid tensors cannot be rigidified by equivariant constructions, and rigidity is not known to be recognisable.
- **Not examined.** Fixed n ≤ 7 with q → ∞ was not examined. No prime-power-to-prime edge is proved here.
- **Small fields.** For small q the invariant form of GEO may be void, because f can vanish on every F_q-tensor. There, GEO is a bounded hidden character instead.

## Prior art

CGQTZ (OQ 1.9 and the TI_G framework). The companion packages listed above supply the cited edges:
- TensorStructureQueriesSeeOnlyDeterminants (Lemma R, Theorem G, Theorem M5);
- ChargePseudorandomnessForSpecialLinearTI (Theorems 2–3, Proposition 5);
- RigidChargeSplittingAndKummerConservation (Proposition 1, Theorem 2);
- RigidTensorSpecialLinearCharge;
- CoprimeInvariantDegreesOfCubeTensors;
- ContainmentConstrainedTensorIsomorphism;
- CovariantMarkQueriesForTensorSearch;
- GeometricChargeInvariantsOfThreeTensors;
- the torus and two-mode packages.

Background: Jennrich's simultaneous-diagonalisation algorithm (Harshman 1970), Kruskal's uniqueness theorem (1977); a self-contained proof of the case used is included. Average-case TI algorithms: T. Li, Y. Li, Y. Qiao, D. Tao, Y. Wang, arXiv 2604.00591 (opened; Theorems 1.1–1.4; no three-mode SL statement).

New here:
- the routable/measure distinction;
- the splitting theorem in every format;
- the closed leaves F2, Z, M;
- the Schwartz–Zippel caveat on the invariant form of GEO;
- the character-lattice refinement;
- the assembled tree.

## Open questions

1. GEO_ae or KUM_ae with a TI oracle: the speck.
2. A routable test for rigidity (strong rigidity with a TI oracle), which would let the worst-case tree reach the generic core.
3. Fixed n ≤ 7 over large q.
4. A field-transfer edge (larger field ⇒ GEO over F_q) moving GEO to a field where it is known.
5. n × n × 2 formats (pencils with GL₂ on the pencil mode). Kronecker theory should close this leaf; not written here.

## Credits

X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang (Open Question 1.9); Z. Ji, Y. Qiao, F. Song, A. Yun (pseudorandom actions); R. A. Harshman, J. B. Kruskal (tensor decomposition uniqueness); E. R. Berlekamp, M. O. Rabin, D. G. Cantor, H. Zassenhaus (root finding); J. T. Schwartz, R. Zippel.

Proofs: [Proof.md](Proof.md).
