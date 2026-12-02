import RawTensorSearch
import Geometry
import GaloisTransport

namespace RationalTensorComputability

open RationalTensorTI RationalTensorFormal RationalTensorGeometry

noncomputable section

private instance finiteVar (n m l : ℕ) : Finite (Var n m l) := by
  let f : ((Fin n × Fin n) ⊕ ((Fin m × Fin m) ⊕ ((Fin l × Fin l) ⊕ Fin 3))) →
      Var n m l
    | .inl (i, j) => .first i j
    | .inr (.inl (i, j)) => .second i j
    | .inr (.inr (.inl (i, j))) => .third i j
    | .inr (.inr (.inr i)) =>
      if i = 0 then .invFirst else if i = 1 then .invSecond else .invThird
  apply Finite.of_surjective f
  intro v
  cases v with
  | first i j => exact ⟨.inl (i, j), rfl⟩
  | second i j => exact ⟨.inr (.inl (i, j)), rfl⟩
  | third i j => exact ⟨.inr (.inr (.inl (i, j))), rfl⟩
  | invFirst => exact ⟨.inr (.inr (.inr 0)), rfl⟩
  | invSecond => exact ⟨.inr (.inr (.inr 1)), rfl⟩
  | invThird => exact ⟨.inr (.inr (.inr 2)), rfl⟩

private instance fintypeEqIndex (n m l : ℕ) : Fintype (EqIndex n m l) :=
  Fintype.ofList (equationIndices n m l) mem_equationIndices

/-- An exact rational polynomial identity excluding every geometric transporter. -/
def geometricRefutation : RawInput → Prop
  | (n, m, l, T, U) => NegativeCertificate (equations (decodeTensor n m l T) (decodeTensor n m l U))

/-- A finite Galois transporter whose cocycle has no trivializer in the full stabilizer. -/
def arithmeticObstruction : RawInput → Prop
  | (n, m, l, T, U) =>
      ∃ (E : FiniteGaloisIntermediateField ℚ (AlgebraicClosure ℚ)) (g : TensorGL n m l E)
        (hg : g • mapTensor (algebraMap ℚ E) (decodeTensor n m l T) =
          mapTensor (algebraMap ℚ E) (decodeTensor n m l U)),
        ¬ ∃ b : MulAction.stabilizer (TensorGL n m l E)
            (mapTensor (algebraMap ℚ E) (decodeTensor n m l T)),
          ∀ σ : Gal(E/ℚ), tensorTransporterCocycle hg σ =
            b⁻¹ * tensorStabilizerGaloisMap (decodeTensor n m l T) σ b

theorem geometricRefutation_iff (n m l : ℕ) (T U : RawTensor) :
    geometricRefutation (n, m, l, T, U) ↔
      ¬ Isomorphic (baseChange (K := AlgebraicClosure ℚ) (decodeTensor n m l T))
        (baseChange (K := AlgebraicClosure ℚ) (decodeTensor n m l U)) := by
  rw [geometricRefutation, ← not_geometricSolvable_iff_negativeCertificate,
    ← exists_equations_solution_iff (K := AlgebraicClosure ℚ)]
  rfl

private theorem intermediate_isGalois
    (E : FiniteGaloisIntermediateField ℚ (AlgebraicClosure ℚ)) : IsGalois ℚ E := by
  have transfer (a b : Algebra ℚ E) (h : @IsGalois ℚ _ E _ a) : @IsGalois ℚ _ E _ b :=
    Eq.mp (congrArg (fun c : Algebra ℚ E => @IsGalois ℚ _ E _ c) (Subsingleton.elim a b)) h
  exact transfer _ _ E.isGalois

/-- Every negative instance has exactly one of these two kinds of obstruction. -/
theorem not_rational_tensor_isomorphism_iff (x : RawInput) :
    ¬ rationalTensorIsomorphism x ↔ geometricRefutation x ∨ arithmeticObstruction x := by
  rcases x with ⟨n, m, l, T, U⟩
  rw [geometricRefutation_iff]
  let t := decodeTensor n m l T
  let u := decodeTensor n m l U
  have lift (h : Isomorphic t u) :
      Isomorphic (baseChange (K := AlgebraicClosure ℚ) t) (baseChange (K := AlgebraicClosure ℚ) u) := by
    obtain ⟨g, hg⟩ := (tensor_isomorphic_iff_orbit t u).mp h
    apply (tensor_isomorphic_iff_orbit _ _).mpr
    exact ⟨mapTensorGL (algebraMap ℚ (AlgebraicClosure ℚ)) g,
      (mapTensor_smul (algebraMap ℚ (AlgebraicClosure ℚ)) g t).symm.trans
        (congrArg (mapTensor (algebraMap ℚ (AlgebraicClosure ℚ))) hg)⟩
  constructor
  · intro h
    by_cases geom : Isomorphic (baseChange (K := AlgebraicClosure ℚ) t)
      (baseChange (K := AlgebraicClosure ℚ) u)
    · right
      obtain ⟨E, he⟩ := (rational_tensor_isomorphic_over_closure_iff_finite_galois t u).mp geom
      obtain ⟨g, hg⟩ := (tensor_isomorphic_iff_orbit _ _).mp he
      haveI := intermediate_isGalois E
      exact ⟨E, g, hg, fun b => h ((tensor_isomorphic_iff_stabilizer_coboundary hg).mpr b)⟩
    · exact Or.inl geom
  · rintro (h | ⟨E, g, hg, h⟩)
    · exact fun sol => h (lift sol)
    · haveI := intermediate_isGalois E
      exact fun sol => h ((tensor_isomorphic_iff_stabilizer_coboundary hg).mp sol)

theorem geometricRefutation_excludes_arithmeticObstruction (x : RawInput) :
    geometricRefutation x → ¬ arithmeticObstruction x := by
  rcases x with ⟨n, m, l, T, U⟩
  rw [geometricRefutation_iff]
  rintro no ⟨E, g, hg, -⟩
  apply no
  apply (rational_tensor_isomorphic_over_closure_iff_finite_galois _ _).mpr
  exact ⟨E, (tensor_isomorphic_iff_orbit _ _).mpr ⟨g, hg⟩⟩

private theorem re_or {α : Type} [Primcodable α] {p q : α → Prop}
    (hp : REPred p) (hq : REPred q) : REPred (fun x => p x ∨ q x) := by
  classical
  obtain ⟨k, hk, h⟩ := Partrec.merge' hp hq
  apply hk.dom_re.of_eq
  intro x
  rw [(h x).2]
  simp [Part.assert]

/-- A proof of the two uniform negative semidecisions suffices for total rational TI. -/
theorem rational_tensor_isomorphism_computable_of_obstruction_searches
    (hg : REPred geometricRefutation) (ha : REPred arithmeticObstruction) :
    ComputablePred rationalTensorIsomorphism :=
  rational_tensor_isomorphism_computable_iff.mpr
    ((re_or hg ha).of_eq fun x => (not_rational_tensor_isomorphism_iff x).symm)

end
end RationalTensorComputability
