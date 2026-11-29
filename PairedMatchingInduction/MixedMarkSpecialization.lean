import SpecializedAlternatingRank
import Mathlib.Algebra.MvPolynomial.Monad

/-!
# Removing extra edge marks by polynomial specialization
-/

open Finset Matrix MvPolynomial

namespace MatchingRank

variable {n F : Type*} [DecidableEq n] [Field F]

private theorem mixed_edge_cons_entry (A : Matrix n n F) (a b i j : n) (fs : List (n × n)) :
    mixedEdgeMatrix A ((a,b)::fs) i j =
      rename Option.some (mixedEdgeMatrix A fs i j) + X none * markedEdge _ a b i j := rfl

private theorem mapped_edge_entry (A : Matrix n n F) (a b i j : n) (fs : List (n × n))
    {τ : Type*} (ψ : MvPolynomial (Option (EdgeVariables fs)) F →ₐ[F] MvPolynomial τ F) :
    ψ (mixedEdgeMatrix A ((a,b)::fs) i j) =
      ψ (rename Option.some (mixedEdgeMatrix A fs i j)) +
        ψ (X none) * markedEdge _ a b i j := by
  rw [mixed_edge_cons_entry, map_add, map_mul]
  have hm : ψ (markedEdge _ a b i j) = markedEdge _ a b i j := by
    simp only [markedEdge, of_apply, map_sub]
    split <;> split <;> simp
  rw [hm]

/-- Set the omitted variables to zero and retain a fresh variable for each mark
in the chosen sublist. The same map works for every constant matrix. -/
theorem exists_mixedMarkSpecialization {es fs : List (n × n)} (h : es.Sublist fs) :
    ∃ φ : MvPolynomial (EdgeVariables fs) F →ₐ[F] MvPolynomial (EdgeVariables es) F,
      ∀ A : Matrix n n F, (mixedEdgeMatrix A fs).map φ = mixedEdgeMatrix A es := by
  induction h with
  | slnil =>
    exact ⟨AlgHom.id F _, fun A => rfl⟩
  | @cons es fs p h ih =>
    obtain ⟨φ,hφ⟩ := ih
    rcases p with ⟨a,b⟩
    let g : Option (EdgeVariables fs) → MvPolynomial (EdgeVariables es) F :=
      fun i => i.elim 0 (fun v => φ (X v))
    let ψ := bind₁ g
    have hcomp : ψ.comp (rename (Option.some : EdgeVariables fs → _)) = φ := by
      ext v
      simp [ψ,g]
    refine ⟨ψ,?_⟩
    intro A
    apply Matrix.ext
    intro i j
    have hval : φ (mixedEdgeMatrix A fs i j) = mixedEdgeMatrix A es i j :=
      congrArg (fun N : Matrix n n (MvPolynomial (EdgeVariables es) F) => N i j) (hφ A)
    have hc : ψ (rename Option.some (mixedEdgeMatrix A fs i j)) = φ (mixedEdgeMatrix A fs i j) :=
      AlgHom.congr_fun hcomp _
    have hz : ψ (X none) = 0 := by simp [ψ,g]
    change ψ (mixedEdgeMatrix A ((a,b)::fs) i j) = _
    simpa only [mapped_edge_entry, hc, hz, zero_mul, add_zero] using hval
  | @cons_cons es fs p h ih =>
    obtain ⟨φ,hφ⟩ := ih
    rcases p with ⟨a,b⟩
    let ρ := rename (Option.some : EdgeVariables es → Option (EdgeVariables es)) (R := F)
    let g : Option (EdgeVariables fs) → MvPolynomial (Option (EdgeVariables es)) F :=
      fun i => i.elim (X none) (fun v => ρ (φ (X v)))
    let ψ := bind₁ g
    have hcomp : ψ.comp (rename (Option.some : EdgeVariables fs → _)) = ρ.comp φ := by
      ext v
      simp [ψ,g]
    refine ⟨ψ,?_⟩
    intro A
    apply Matrix.ext
    intro i j
    have hval : φ (mixedEdgeMatrix A fs i j) = mixedEdgeMatrix A es i j :=
      congrArg (fun N : Matrix n n (MvPolynomial (EdgeVariables es) F) => N i j) (hφ A)
    have hc : ψ (rename Option.some (mixedEdgeMatrix A fs i j)) = ρ (φ (mixedEdgeMatrix A fs i j)) :=
      AlgHom.congr_fun hcomp _
    have hz : ψ (X none) = X none := by simp [ψ,g]
    change ψ (mixedEdgeMatrix A ((a,b)::fs) i j) = mixedEdgeMatrix A ((a,b)::es) i j
    rw [mapped_edge_entry, hc, hz, hval, mixed_edge_cons_entry]

end MatchingRank
