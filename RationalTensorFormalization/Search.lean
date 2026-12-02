import Mathlib.Computability.RE

namespace RationalTensorComputability

/-- Search encoded witnesses in code order and halt precisely on positive instances. -/
theorem re_exists_witness {α β : Type} [Primcodable α] [Primcodable β]
    {valid : α × β → Bool} (hvalid : Computable valid) :
    REPred (fun x => ∃ w, valid (x, w) = true) := by
  let test (x : α) (n : ℕ) : Bool :=
    Option.casesOn (Encodable.decode (α := β) n) false fun w => valid (x, w)
  have hbranch : Computable₂ (fun p : α × ℕ => fun w : β => valid (p.1, w)) := by
    exact hvalid.comp ((Computable.fst.comp Computable.fst).pair Computable.snd)
  have htest : Computable₂ test := by
    unfold Computable₂ test
    exact Computable.option_casesOn (Computable.decode.comp Computable.snd)
      (Computable.const false) hbranch
  have search : Partrec (fun x => Nat.rfind (fun n => Part.some (test x n))) :=
    Partrec.rfind htest.partrec
  apply search.dom_re.of_eq
  intro x
  rw [@Nat.rfind_dom (fun n => Part.some (test x n))]
  simp only [Part.mem_some_iff, Part.some_dom, implies_true, and_true]
  constructor
  · rintro ⟨n, hn⟩
    cases he : Encodable.decode (α := β) n with
    | none => simp [test, he] at hn
    | some w => exact ⟨w, by simpa [test, he] using hn.symm⟩
  · rintro ⟨w, hw⟩
    exact ⟨Encodable.encode w, by simp [test, hw]⟩

/-- Two complementary computable witness verifiers give a total decision. -/
theorem computable_of_complementary_witnesses {α β γ : Type}
    [Primcodable α] [Primcodable β] [Primcodable γ]
    {yes : α × β → Bool} {no : α × γ → Bool} (hy : Computable yes) (hn : Computable no)
    {p : α → Prop} (hp : ∀ x, p x ↔ ∃ y, yes (x, y) = true)
    (hnot : ∀ x, ¬ p x ↔ ∃ y, no (x, y) = true) : ComputablePred p :=
  ComputablePred.computable_iff_re_compl_re'.2
    ⟨(re_exists_witness hy).of_eq fun x => (hp x).symm,
      (re_exists_witness hn).of_eq fun x => (hnot x).symm⟩

end RationalTensorComputability
