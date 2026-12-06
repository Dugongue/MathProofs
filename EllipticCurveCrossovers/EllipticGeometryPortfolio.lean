import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.Tactic.Abel
import Mathlib.Data.ZMod.Basic
import Mathlib.GroupTheory.FreeAbelianGroup
import Mathlib.GroupTheory.QuotientGroup.Basic

/-! # Rigidity from incomplete elliptic secants -/
namespace EllipticSecantRigidity
open scoped Classical
variable {G H : Type*} [AddCommGroup G] [AddCommGroup H] [Fintype G]

/-- Three distinct members of a zero-sum triple. -/
def Genuine (x y : G) : Prop := x ≠ y ∧ x ≠ -(x + y) ∧ y ≠ -(x + y)

/-- Points killed by doubling. -/
noncomputable def twoTorsion (G : Type*) [AddCommGroup G] [Fintype G] : Finset G :=
  Finset.univ.filter fun x => x + x = 0

/-- Ordered secant partners whose image fails the zero-sum relation. -/
noncomputable def missed (f : G → H) (x : G) : Finset G :=
  Finset.univ.filter fun y => Genuine x y ∧ f x + f y ≠ -f (-(x+y))

private theorem mem_missed (f : G → H) (x y : G) :
    y ∈ missed f x ↔ Genuine x y ∧ f x + f y ≠ -f (-(x+y)) := by
  simp [missed]

private theorem distinct_failures (x : G) :
    (Finset.univ.filter fun y => ¬ Genuine x y).card ≤ 2 + (twoTorsion G).card := by
  classical
  let fiber := Finset.univ.filter fun y : G => y + y = -x
  have hf : fiber.card ≤ (twoTorsion G).card := by
    by_cases hn : fiber.Nonempty
    · obtain ⟨p, hp⟩ := hn
      have hp' : p + p = -x := (Finset.mem_filter.mp hp).2
      apply Finset.card_le_card_of_injOn (fun q => q - p)
      · intro q hq
        have hq' : q + q = -x := (Finset.mem_filter.mp hq).2
        change q - p ∈ Finset.univ.filter (fun t : G => t + t = 0)
        apply Finset.mem_filter.mpr
        refine ⟨Finset.mem_univ _, ?_⟩
        calc
          q - p + (q - p) = (q + q) - (p + p) := by abel
          _ = 0 := by rw [hq', hp', sub_self]
      · intro a _ b _ hab
        simpa using hab
    · simp [Finset.not_nonempty_iff_eq_empty.mp hn]
  have hsub : (Finset.univ.filter fun y => ¬ Genuine x y) ⊆ insert x (insert (-(x+x)) fiber) := by
    intro y hy
    have hy' := (Finset.mem_filter.mp hy).2
    by_cases hxy : x = y
    · simp [hxy]
    by_cases hthird : x = -(x+y)
    · have hz : x + (x+y) = 0 := eq_neg_iff_add_eq_zero.mp hthird
      have hh : y = -(x+x) := eq_neg_iff_add_eq_zero.mpr (by simpa [add_assoc, add_comm, add_left_comm] using hz)
      simp [hh]
    · have heq : y = -(x+y) := by
        by_contra h
        exact hy' ⟨hxy,hthird,h⟩
      have hz := eq_neg_iff_add_eq_zero.mp heq
      have hy2 : y+y = -x := eq_neg_iff_add_eq_zero.mpr (by simpa [add_assoc, add_comm, add_left_comm] using hz)
      simp [fiber, hy2]
  have ha := Finset.card_le_card hsub
  have hb := Finset.card_insert_le x (insert (-(x+x)) fiber)
  have hc := Finset.card_insert_le (-(x+x)) fiber
  omega

private theorem bridge (f : G → H) (bad : G → Finset G) {n : ℕ}
    (bound : ∀ x, (bad x).card ≤ n)
    (ok : ∀ x y, y ∉ bad x → f x + f y = -f (-(x+y)))
    (size : 4*n < Fintype.card G) (x d : G) :
    f (x+d) - f x = f d - f 0 := by
  classical
  let shift := fun (s : Finset G) => s.image (fun z => z-d)
  let first := bad (x+d) ∪ bad d
  let second := shift (bad x) ∪ shift (bad 0)
  have ha : first.card ≤ 2*n := (Finset.card_union_le ..).trans (by have := bound (x+d); have := bound d; omega)
  have hb (s : Finset G) : (shift s).card ≤ s.card := Finset.card_image_le
  have hc : second.card ≤ 2*n := (Finset.card_union_le ..).trans (by have := hb (bad x); have := hb (bad 0); have := bound x; have := bound 0; omega)
  have hh : (first ∪ second).card < (Finset.univ : Finset G).card := by
    have := Finset.card_union_le first second
    rw [Finset.card_univ]
    omega
  obtain ⟨z, _, hout⟩ := Finset.exists_mem_notMem_of_card_lt_card hh
  have h1 : z ∉ bad (x+d) ∧ z ∉ bad d ∧ z ∉ shift (bad x) ∧ z ∉ shift (bad 0) := by
    simpa [first, second, not_or, and_assoc] using hout
  have hs (s : Finset G) (h : z ∉ shift s) : z+d ∉ s := by
    intro hin
    apply h
    exact Finset.mem_image.mpr ⟨z+d, hin, by simp⟩
  have move (u : G) (hu : z ∉ bad (u+d)) (hv : z+d ∉ bad u) :
      f (u+d) - f u = f (z+d) - f z := by
    apply sub_eq_sub_iff_add_eq_add.mpr
    calc
      f (u+d) + f z = -f (-((u+d)+z)) := ok (u+d) z hu
      _ = -f (-(u+(z+d))) := by rw [show (u+d)+z = u+(z+d) by abel]
      _ = f u + f (z+d) := (ok u (z+d) hv).symm
      _ = _ := by abel
  have hx := move x h1.1 (hs _ h1.2.2.1)
  have hz := move 0 (by simpa using h1.2.1) (hs _ h1.2.2.2)
  simpa using hx.trans hz.symm

/-- A per-point error bound forces a map to equal a homomorphism translated
by its value at zero. The translation is killed by three. -/
theorem robust_secants (f : G → H) (e : ℕ)
    (errors : ∀ x, (missed f x).card ≤ e)
    (size : 4*(e+2+(twoTorsion G).card) < Fintype.card G) :
    ∃ L : G →+ H, (∀ x, f x = L x + f 0) ∧ 3 • f 0 = 0 := by
  classical
  let b := fun x : G => (missed f x) ∪ (Finset.univ.filter fun y => ¬ Genuine x y)
  have hb (x : G) : (b x).card ≤ e+2+(twoTorsion G).card :=
    (Finset.card_union_le ..).trans (by have := errors x; have := distinct_failures x; omega)
  have good (x y : G) (hy : y ∉ b x) : f x + f y = -f (-(x+y)) := by
    by_contra h
    apply hy
    by_cases hp : Genuine x y
    · exact Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hp,h⟩)
    · exact Finset.mem_union_right _ (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hp⟩)
  have move := bridge f b hb good size
  let L : G →+ H := {
    toFun := fun x => f x - f 0
    map_zero' := sub_self _
    map_add' := by
      intro x d
      calc
        f (x+d) - f 0 = (f (x+d) - f x) + (f x - f 0) := by abel
        _ = _ := by rw [move x d]; abel }
  have representation (x : G) : f x = L x + f 0 := by
    change f x = f x - f 0 + f 0
    simp
  refine ⟨L, representation, ?_⟩
  have hsmall : (b 0).card < (Finset.univ : Finset G).card := by
    rw [Finset.card_univ]
    have := hb 0
    omega
  obtain ⟨y, _, hy⟩ := Finset.exists_mem_notMem_of_card_lt_card hsmall
  have hz := eq_neg_iff_add_eq_zero.mp (good 0 y hy)
  simp only [zero_add] at hz
  rw [representation y, representation (-y), map_neg] at hz
  calc
    3 • f 0 = f 0 + (L y + f 0) + (-L y + f 0) := by abel
    _ = 0 := hz

/-- Robust secant rigidity on a finite subgroup of nonsingular Weierstrass points. -/
theorem elliptic_secant_rigidity {K : Type*} [Field K] (W : WeierstrassCurve.Affine K)
    (S : AddSubgroup W.Point) [Fintype S] (f : S → H) (e : ℕ)
    (errors : ∀ x, (missed f x).card ≤ e)
    (size : 4*(e+2+(twoTorsion S).card) < Fintype.card S) :
    ∃ L : S →+ H, (∀ x, f x = L x + f 0) ∧ 3 • f 0 = 0 :=
  robust_secants f e errors size


/-- The row of a zero-sum triple in the integral incidence matrix. -/
def secantRow (x y : G) : FreeAbelianGroup G :=
  FreeAbelianGroup.of x + FreeAbelianGroup.of y + FreeAbelianGroup.of (-(x+y))

/-- Integral lattice generated by the retained rows. -/
def rowLattice (keep : G → G → Prop) : AddSubgroup (FreeAbelianGroup G) :=
  AddSubgroup.closure {v | ∃ x y, keep x y ∧ v = secantRow x y}

/-- The two simultaneous checks on an integral incidence vector. -/
noncomputable def syndrome (G : Type*) [AddCommGroup G] :
    FreeAbelianGroup G →+ G × ZMod 3 :=
  FreeAbelianGroup.lift fun x => (x, 1)

omit [Fintype G] in
private theorem syndrome_row (x y : G) : syndrome G (secantRow x y) = 0 := by
  simp [secantRow, syndrome, Prod.ext_iff]
  decide

/-- Retaining all but at most e genuine secant partners per vertex preserves
the full integral lattice, the kernel of the point sum and the coefficient sum modulo three. -/
theorem rowLattice_eq_ker (keep : G → G → Prop) (e : ℕ)
    (budget : ∀ x, (Finset.univ.filter fun y => Genuine x y ∧ ¬ keep x y).card ≤ e)
    (size : 4*(e+2+(twoTorsion G).card) < Fintype.card G) :
    rowLattice keep = (syndrome G).ker := by
  classical
  let S := rowLattice keep
  let q := QuotientAddGroup.mk' S
  let f := fun x : G => q (FreeAbelianGroup.of x)
  have good (x y : G) (h : keep x y) : f x + f y = -f (-(x+y)) := by
    apply eq_neg_iff_add_eq_zero.mpr
    have hm : secantRow x y ∈ S := AddSubgroup.subset_closure ⟨x,y,h,rfl⟩
    have hz := (QuotientAddGroup.eq_zero_iff (N := S) (secantRow x y)).mpr hm
    change q (secantRow x y) = 0 at hz
    simpa [secantRow, f] using hz
  have bound (x : G) : (missed f x).card ≤ e := by
    apply (Finset.card_le_card ?_).trans (budget x)
    intro y hy
    obtain ⟨hg, hb⟩ := (mem_missed f x y).mp hy
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,hg,fun h => hb (good x y h)⟩
  obtain ⟨L, rep, ht⟩ := robust_secants f e bound size
  let mult := zmultiplesHom (FreeAbelianGroup G ⧸ S) (f 0)
  have three : mult (3 : ℤ) = 0 := by
    change (3 : ℤ) • f 0 = 0
    rw [ofNat_zsmul]
    exact ht
  let T : ZMod 3 →+ FreeAbelianGroup G ⧸ S := ZMod.lift 3 ⟨mult, three⟩
  have t1 : T 1 = f 0 := by
    have hh := ZMod.lift_coe 3 (⟨mult,three⟩ : {h : ℤ →+ FreeAbelianGroup G ⧸ S // h (3 : ℕ) = 0}) (1 : ℤ)
    simpa [T,mult,zmultiplesHom_apply] using hh
  let R := (L.comp (AddMonoidHom.fst G (ZMod 3))) + (T.comp (AddMonoidHom.snd G (ZMod 3)))
  have hq : q = R.comp (syndrome G) := by
    apply FreeAbelianGroup.lift_ext
    intro x
    change f x = R ((syndrome G) (FreeAbelianGroup.of x))
    simpa [R, syndrome, t1] using rep x
  apply le_antisymm
  · apply (AddSubgroup.closure_le _).mpr
    rintro _ ⟨x,y,_,rfl⟩
    exact syndrome_row x y
  · intro v hv
    apply (QuotientAddGroup.eq_zero_iff (N := S) v).mp
    change q v = 0
    change syndrome G v = 0 at hv
    rw [hq, AddMonoidHom.comp_apply, hv, map_zero]

omit [Fintype G] in
private theorem syndrome_surjective : Function.Surjective (syndrome G) := by
  rintro ⟨g, z⟩
  obtain ⟨k, rfl⟩ := ZMod.intCast_surjective z
  refine ⟨FreeAbelianGroup.of g - FreeAbelianGroup.of (0 : G) + k • FreeAbelianGroup.of (0 : G), ?_⟩
  simp [syndrome, zsmul_eq_mul]

/-- The integral cokernel of the retained incidence rows explicitly
recovers the point group together with a single cyclic group of order three. -/
noncomputable def secantCokernelEquiv (keep : G → G → Prop) (e : ℕ)
    (budget : ∀ x, (Finset.univ.filter fun y => Genuine x y ∧ ¬ keep x y).card ≤ e)
    (size : 4*(e+2+(twoTorsion G).card) < Fintype.card G) :
    (FreeAbelianGroup G ⧸ rowLattice keep) ≃+ G × ZMod 3 := by
  rw [rowLattice_eq_ker keep e budget size]
  exact QuotientAddGroup.quotientKerEquivOfSurjective _ syndrome_surjective

end EllipticSecantRigidity
