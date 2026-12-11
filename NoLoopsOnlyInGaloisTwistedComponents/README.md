# No loops only in Galois-twisted components

**Summary.** The strong no loop conjecture (a simple module of finite projective dimension has no self-extension) is a theorem over algebraically closed fields (Igusa–Liu–Paquette 2011) and was refuted over F_2 in Hexagon 2612.01270 (Tang). We prove the exact law that separates the two. For a simple module S over a finite-dimensional k-algebra whose endomorphism centre F is separable over k, Ext¹(S, S) splits canonically into an *untwisted* part (where the left and right actions of F agree) and a *twisted* part. The untwisted part is precisely the k-form of the loops at the Galois conjugates of S over k̄, and the twisted part is the k-form of the arrows between distinct conjugates. Hence finite projective dimension kills the untwisted part, always; every counterexample is a Galois-twisted self-extension, lives on a simple with non-central endomorphism ring, and becomes an oriented cycle (never a loop) over k̄. The law recovers the algebraically closed theorem, the elementary-algebra case, the commutative-corner criterion and the shape of Tang's counterexample, and predicts new cases over finite fields and over R.

## The law

Let A be a finite-dimensional algebra over a field k, S a simple A-module, D = End_A(S), F = Z(D), and assume F/k separable (automatic for perfect k). Let e ∈ F ⊗_k F be the separability idempotent, acting on Ext¹_A(S, S) through the target and source actions of F.

1. **(Identity, Thm 2.1.)** (e·Ext¹_A(S,S)) ⊗_k k̄ ≅ ⊕_ρ Ext¹(T_ρ, T_ρ)^{m²} and ((1−e)·Ext¹_A(S,S)) ⊗_k k̄ ≅ ⊕_{ρ≠ρ′} Ext¹(S_ρ′, S_ρ), where S ⊗_k k̄ = ⊕_{ρ: F→k̄} S_ρ, S_ρ ≅ T_ρ^m.
2. **(Law, Thm 3.1.)** If pd_A S < ∞, then e·Ext¹_A(S, S) = 0. For F/k Galois with group G: Ext¹_A(S, S) = ⊕_{σ≠1} E_σ, E_σ = {ξ : ξ·b = σ(b)·ξ}.
3. **(Shape, Thm 3.3.)** If moreover Ext¹_A(S, S) ≠ 0, then F ≠ k and the conjugates of S over k̄ carry an oriented cycle of length ≥ 2 (length ord σ for E_σ ≠ 0) of simples of finite projective dimension.

## Instance table (recovered results)

| # | Result | Reference | How it follows |
|---|---|---|---|
| 1 | Strong no loop over algebraically closed fields | Igusa–Liu–Paquette, Adv. Math. 228 (2011) | k = k̄: F = k, e = 1 (Cor 3.2(1)); this is also the input |
| 2 | No loop over algebraically closed fields for finite global dimension | Igusa, JPAA 69 (1990); Lenzing's trace method, Math. Z. 108 (1969) | special case of 1 |
| 3 | Strong no loop for elementary (split) algebras over any perfect field | Igusa–Liu–Paquette (any field) | End(S) = k, so e = 1 (Cor 3.2(1)) |
| 4 | Strong no loop when the radical-square corner at S is commutative | method of Igusa–Liu–Paquette §2, as recorded in 2612.01270 §1 | F acts centrally on Ext¹, so Ext¹ = untwisted (Cor 3.2(2)); field case with (Sep) |
| 5 | Tang's counterexample: End(L) = F_8, Frobenius-twisted radical layer, three conjugates joined by a 3-cycle over F̄_2 | Hexagon 2612.01270, Thm 1.1 and §6 | forced by Thm 3.1 + Thm 3.3(3): only twisted pieces survive, cycle length ord σ = 3 |
| 6 | Commutative finite-dimensional algebras of finite global dimension have no self-extensions of simples | classical | Cor 3.2(3) |

## New cases predicted and proved

- **Finite fields (Cor 3.4).** Over F_q, a self-extension of a simple module of finite projective dimension forces End(S) = F_{q^n} with n ≥ 2 and lies in ⊕_{0<j<n} E_{Frob^j}. Every simple with End = F_q satisfies strong no loop, whatever the algebra.
- **Real field (Cor 3.5).** Over R, simples with End ≅ R or H never have self-extensions when pd < ∞; for End ≅ C every self-extension is complex-antilinear and becomes a 2-cycle T ⇄ T̄ over C.
- **Reformulation (Cor 3.6).** Over a perfect field the strong no loop property is equivalent to the nonexistence of finite-pd simples with nonzero twisted self-extensions.

## Results

| Statement | Status |
|---|---|
| Thm 2.1: untwisted part ⊗ k̄ = loops at conjugates; twisted part ⊗ k̄ = arrows between distinct conjugates | PROVED |
| Thm 3.1: pd S < ∞ ⇒ untwisted part of Ext¹(S,S) = 0 (F/k separable) | PROVED (uses Igusa–Liu–Paquette) |
| Cor 3.2: F = k, central F-action, or commutative A ⇒ no self-extension | PROVED |
| Thm 3.3: counterexamples have F ≠ k and become oriented cycles of length ≥ 2 over k̄ | PROVED |
| Cor 3.4: finite fields — only Frobenius-twisted loops; End = F_q ⇒ no loop | PROVED |
| Cor 3.5: real field — only antilinear loops at End = C | PROVED |
| Consistency with 2612.01270 (Frobenius 3-cycle) | PROVED, conditional on the construction as claimed in Hexagon 2612.01270 |
| Existence of a counterexample with [F : k] = 2 (e.g. over R) | OPEN |
| Counterexample with F/k purely inseparable | OPEN |
| Untwisted part of Ext^i for i ≥ 2 | OPEN (identity 2.1 holds for all i) |

Status: written proof, not independently audited.

**Score: 5/10.** The law settles exactly which part of the no loop question survives over non-closed fields (a named specialist question, now refuted in general) and gives a sharp new statement over finite fields and R; its reach outside representation theory is limited to the general principle that a vanishing theorem over k̄ descends only to the untwisted Galois component.

## Not-a-renaming check

None of the instances implies the law alone: ILP over k̄ says nothing about k; Tang's example exhibits one twist; the commutative-corner criterion needs the whole Ext¹ untwisted. The law gives a vanishing statement for the untwisted *component* even when twisted components are nonzero, and the finite-field and real corollaries are new consequences.

## Open questions

1. Is there a counterexample with a quadratic endomorphism field, in particular over R (is strong no loop true for real algebras)?
2. Purely inseparable centres over imperfect fields.
3. Does the untwisted part of Ext^i(S, S), i ≥ 2, vanish whenever pd S < ∞?

## Credits

- Hexagon 2612.01270, Q. Tang, *A counterexample to the no loop and strong no loop conjectures* (construction used as claimed there).
- K. Igusa, S. Liu, C. Paquette, *A proof of the strong no loop conjecture*, Adv. Math. 228 (2011).
- K. Igusa, *Notes on the no loops conjecture*, JPAA 69 (1990); H. Lenzing, Math. Z. 108 (1969); E. L. Green, W. H. Gustafson, D. Zacharia, J. Algebra 92 (1985).
