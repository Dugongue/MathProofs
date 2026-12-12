import Mathproof.DegreeSynthesisProfiles
import Mathlib.GroupTheory.FiniteAbelian.Basic
import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Approximating exact profiles by genuine integral zeros

Every translated unit profile admits one coherent system of representatives
with all labels exact. Each of its residue classes contains genuine integral
cone points with arbitrarily large positive multiples of that profile.
Consequently every finite residue test on the whole ambient lattice sees
actual integral points in these classes. Nevertheless the existence of an
integral point with the exact profile at three fixed marks can realize any
recursively enumerable predicate.

The underlying compactness lemma applies to arbitrary decreasing families
of subsets of a finitely generated abelian group.
-/

namespace IntegralApproximation

open Filter ManinBilinear.FixedImage ManinBilinear.FixedMarks

section Compactness
variable {V : Type*} [AddCommGroup V] [AddGroup.FG V]

private theorem stabilize (x : ℕ → V) (f : Ultrafilter ℕ) (m : ℕ) :
    ∃ i : ℕ, 0 < m → ∀ᶠ j in (f : Filter ℕ), ∃ z, x i - x j = (m : ℤ) • z := by
  by_cases hm : 0 < m
  · let H : AddSubgroup V := (nsmulAddMonoidHom (α := V) m).range
    have : H.FiniteIndex := AddSubgroup.finiteIndex_range_nsmulAddMonoidHom_of_fg V hm.ne'
    have : Finite (V ⧸ H) := AddSubgroup.finite_quotient_of_finiteIndex
    let q (j : ℕ) : V ⧸ H := QuotientAddGroup.mk (x j)
    obtain ⟨a,ha⟩ := (Ultrafilter.map q f).eq_pure_of_finite
    have h : ∀ᶠ j in (f : Filter ℕ), q j = a := by
      have hh : ({a} : Set (V ⧸ H)) ∈ Ultrafilter.map q f := by
        rw [ha,Ultrafilter.mem_pure]
        exact Set.mem_singleton a
      exact Ultrafilter.mem_map.mp hh
    obtain ⟨i,hi⟩ := h.exists
    refine ⟨i,fun _ => h.mono fun j hj => ?_⟩
    have he : x i - x j ∈ H :=
      QuotientAddGroup.eq_iff_sub_mem.mp (hi.trans hj.symm)
    obtain ⟨z,hz⟩ := he
    refine ⟨z,?_⟩
    rw [natCast_zsmul]
    exact hz.symm
  · exact ⟨0,fun h => (hm h).elim⟩

/-- Independent congruence witnesses at each modulus can be made coherent
while retaining arbitrarily deep approximants in the decreasing family. -/
theorem coherent_closure (A : V → Prop) (B : ℕ → V → Prop)
    (mono : ∀ i j, i ≤ j → ∀ y, B j y → B i y) :
    (∀ m : ℕ, 0 < m → ∀ N : ℕ, ∃ x y : V, A x ∧ B N y ∧
      ∃ z, x - y = (m : ℤ) • z) ↔
    ∃ X : ℕ → V,
      (∀ m : ℕ, 0 < m → A (X m)) ∧
      (∀ m l : ℕ, 0 < m → 0 < l → m ∣ l → ∃ z, X l - X m = (m : ℤ) • z) ∧
      ∀ m : ℕ, 0 < m → ∀ N : ℕ, ∃ y : V, B N y ∧ ∃ z, X m - y = (m : ℤ) • z := by
  constructor
  · intro h
    choose x y hxy using fun i => h (Nat.factorial i) (Nat.factorial_pos _) i
    let f := Ultrafilter.of (atTop : Filter ℕ)
    choose r hr using stabilize x f
    refine ⟨fun m => x (r m),fun m _ => (hxy (r m)).1,?_,?_⟩
    · intro m l hm hl hd
      obtain ⟨j,⟨u,hu⟩,⟨v,hv⟩⟩ := ((hr l hl).and (hr m hm)).exists
      obtain ⟨q,hq⟩ := Int.natCast_dvd_natCast.mpr hd
      refine ⟨q • u - v,?_⟩
      rw [smul_sub,smul_smul,← hq,← hu,← hv,sub_sub_sub_cancel_right]
    · intro m hm N
      have large : ∀ᶠ j in (f : Filter ℕ), max m N ≤ j :=
        (eventually_ge_atTop (max m N)).filter_mono (Ultrafilter.of_le _)
      obtain ⟨j,⟨u,hu⟩,hj⟩ := ((hr m hm).and large).exists
      obtain ⟨_,hy,v,hv⟩ := hxy j
      obtain ⟨q,hq⟩ := Int.natCast_dvd_natCast.mpr
        (Nat.dvd_factorial hm (le_trans (le_max_left _ _) hj))
      refine ⟨y j,mono N j (le_trans (le_max_right _ _) hj) _ hy,u + q • v,?_⟩
      rw [smul_add,smul_smul,← hq,← hu,← hv,sub_add_sub_cancel]
  · rintro ⟨X,hx,_,hy⟩ m hm N
    obtain ⟨y,hb,hz⟩ := hy m hm N
    exact ⟨X m,y,hx m hm,hb,hz⟩

end Compactness

private theorem multiply_profile (G : Program) (n : ℕ)
    (m : ℕ) (hm : 0 < m) (N : ℕ) :
    ∃ x y : Ambient G,
      (∀ r : ℤ, mark G r x = 1+(r-n)^2) ∧
      (∃ d : ℤ, (N : ℤ) < d ∧ system G y y = 0 ∧
        ∀ r : ℤ, mark G r y = d * (1+(r-n)^2)) ∧
      ∃ z, x - y = (m : ℤ) • z := by
  let d := 1 + (m : ℤ)*(N+1)
  have hd : (N : ℤ) + 2 ≤ d := by
    unfold d
    have hm' : (1 : ℤ) ≤ m := by omega
    nlinarith
  obtain ⟨v,hv⟩ := full G (d^2) (by nlinarith) (d*d,d*(d*n),0)
  refine ⟨(1,n,(n : ℤ)^2,(n : ℤ)^4,v),(d,d*n,d*(n : ℤ)^2,d*(n : ℤ)^4,v),
    ?_,⟨d,by omega,?_,?_⟩,?_⟩
  · intro r
    change (1+r^2)*1 - 2*r*n + (n : ℤ)^2 = _
    ring
  · change equations G _ _ = _
    simp [equations,hv,sq]
    constructor <;> ring
  · intro r
    change (1+r^2)*d - 2*r*(d*n) + d*(n : ℤ)^2 = _
    ring
  · let q := -((N : ℤ)+1)
    refine ⟨(q,q*n,q*(n : ℤ)^2,q*(n : ℤ)^4,0),?_⟩
    simp only [Prod.mk_sub_mk,Prod.smul_mk,smul_eq_mul,sub_self,smul_zero,
      Prod.mk.injEq,and_true,d,q]
    repeat' apply And.intro
    all_goals first | trivial | ring

theorem integral_approximation {R : ℕ → Prop} (h : REPred R) :
    ∃ G : Program, ∀ n : ℕ,
      (∃ X : ℕ → Ambient G,
        (∀ m : ℕ, 0 < m → ∀ r : ℤ, mark G r (X m) = 1+(r-n)^2) ∧
        (∀ m l : ℕ, 0 < m → 0 < l → m ∣ l → ∃ z, X l - X m = (m : ℤ) • z) ∧
        ∀ m : ℕ, 0 < m → ∀ N : ℕ, ∃ (y : Ambient G) (d : ℤ),
          (N : ℤ) < d ∧ system G y y = 0 ∧
          (∀ r : ℤ, mark G r y = d * (1+(r-n)^2)) ∧
          ∃ z, X m - y = (m : ℤ) • z) ∧
      ∀ S : Set ℤ, ∀ {i j k : ℤ}, i ∈ S → j ∈ S → k ∈ S →
        i ≠ j → i ≠ k → j ≠ k →
        ((∃ x, system G x x = 0 ∧ ∀ r ∈ S, mark G r x = 1+(r-n)^2) ↔ R n) := by
  obtain ⟨G,hG⟩ := universal_fixed_marks h
  refine ⟨G,fun n => ?_⟩
  let A (x : Ambient G) := ∀ r : ℤ, mark G r x = 1+(r-n)^2
  let B (N : ℕ) (y : Ambient G) := ∃ d : ℤ, (N : ℤ) < d ∧ system G y y = 0 ∧
    ∀ r : ℤ, mark G r y = d * (1+(r-n)^2)
  have mono : ∀ i j, i ≤ j → ∀ y, B j y → B i y := by
    rintro i j hij y ⟨d,hd,e,h⟩
    exact ⟨d,by omega,e,h⟩
  obtain ⟨X,hX,hc,ha⟩ := (coherent_closure A B mono).mp (multiply_profile G n)
  refine ⟨⟨X,hX,hc,?_⟩,fun S _ _ _ hi hj hk hij hik hjk =>
    (hG S hi hj hk hij hik hjk n).2⟩
  intro m hm N
  obtain ⟨y,⟨d,hd,hz,he⟩,hc'⟩ := ha m hm N
  exact ⟨y,d,hd,hz,he,hc'⟩

end IntegralApproximation
