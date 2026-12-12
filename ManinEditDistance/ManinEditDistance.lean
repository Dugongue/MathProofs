import Mathproof.ManinUnitEdits

/-!
# Exact unit-edit distance and witness size

We continue the Manin lattice version of the Myrisiotis edit graph question
(arXiv:2611.09020, Open Math target myrisiotis-2611.09020-edit-graph).
The minimum number of moves is two plus twice the minimum sum of absolute
values of the integer witness coordinates. The formula also applies to
larger solution sets if all points off the diagonal provide witnesses.
-/

namespace ManinBilinear.EditDistance

open UnitEdit

variable {I : Type}

inductive Trip (P : Node I → Prop) : Node I → Node I → ℕ → Prop
  | stay {x} : P x → Trip P x x 0
  | step {x y} : P x → P y → Edge x y → Trip P x y 1
  | rev {x y k} : Trip P x y k → Trip P y x k
  | join {x y z k l} : Trip P x y k → Trip P y z l → Trip P x z (k+l)

theorem walk_iff {P : Node I → Prop} {x y : Node I} :
    Walk P x y ↔ ∃ k, Trip P x y k := by
  constructor
  · intro w
    induction w with
    | stay h => exact ⟨_,.stay h⟩
    | step h g e => exact ⟨_,.step h g e⟩
    | rev _ ih =>
      obtain ⟨_,t⟩ := ih
      exact ⟨_,t.rev⟩
    | join _ _ ih jk =>
      obtain ⟨_,t⟩ := ih
      obtain ⟨_,u⟩ := jk
      exact ⟨_,t.join u⟩
  · rintro ⟨_,t⟩
    induction t with
    | stay h => exact .stay h
    | step h g e => exact .step h g e
    | rev _ ih => exact ih.rev
    | join _ _ ih jk => exact ih.join jk

private theorem crossing {P : Node I → Prop} {x y : Node I} {k : ℕ} (w : Trip P x y k) :
    x.1 = y.1 ∨ ∃ (u : Node I) (i j : ℕ),
      u.1 ≠ u.2.1 ∧ P u ∧ Trip P x u i ∧ Trip P u y j ∧ i+j = k := by
  induction w with
  | stay _ => exact .inl rfl
  | @step x y hx hy e =>
    by_cases a : x.1 = x.2.1
    · by_cases b : y.1 = y.2.1
      · left
        rcases e with ⟨_,h⟩ | ⟨h,_⟩ | ⟨h,_⟩
        · exact a.trans ((congrArg Prod.fst h.symm).trans b.symm)
        · exact h.symm
        · exact h.symm
      · exact .inr ⟨y,1,0,b,hy,.step hx hy e,.stay hy,rfl⟩
    · exact .inr ⟨x,0,1,a,hx,.stay hx,.step hx hy e,rfl⟩
  | rev _ ih =>
    rcases ih with h | ⟨u,i,j,hn,hu,a,b,he⟩
    · exact .inl h.symm
    · exact .inr ⟨u,j,i,hn,hu,b.rev,a.rev,by omega⟩
  | join a b ih jk =>
    rcases ih with h | ⟨u,i,j,hn,hu,c,d,he⟩
    · rcases jk with g | ⟨u,i,j,hn,hu,c,d,he⟩
      · exact .inl (h.trans g)
      · exact .inr ⟨u,_,_,hn,hu,a.join c,d,by omega⟩
    · exact .inr ⟨u,_,_,hn,hu,c,d.join b,by omega⟩

variable [Fintype I]

def mass (z : I → ℤ) : ℕ := ∑ i, (z i).natAbs

def potential (x : Node I) : ℕ := mass x.2.2 + if x.1 = x.2.1 then 0 else 1

private theorem edge_bound {x y : Node I} (e : Edge x y) :
    potential y ≤ potential x + 1 ∧ potential x ≤ potential y + 1 := by
  classical
  unfold potential
  rcases e with ⟨_,h⟩ | ⟨_,_,h⟩ | ⟨h,g,i,hi,hj⟩
  · rw [h]; split_ifs <;> omega
  · rw [h]; split_ifs <;> omega
  · have hi' : i ∈ Finset.univ := Finset.mem_univ _
    have he : ∑ j ∈ Finset.univ.erase i, (y.2.2 j).natAbs =
        ∑ j ∈ Finset.univ.erase i, (x.2.2 j).natAbs := by
      refine Finset.sum_congr rfl fun j hj' => ?_
      rw [hj j (Finset.mem_erase.mp hj').1]
    unfold mass
    rw [h,g,← Finset.sum_erase_add _ (fun j => (y.2.2 j).natAbs) hi',
      ← Finset.sum_erase_add _ (fun j => (x.2.2 j).natAbs) hi',he,hi]
    omega

theorem trip_bound {P : Node I → Prop} {x y : Node I} {k : ℕ} (w : Trip P x y k) :
    potential y ≤ potential x + k ∧ potential x ≤ potential y + k := by
  induction w with
  | stay _ => simp
  | step _ _ e => exact edge_bound e
  | rev _ ih => exact ih.symm
  | join _ _ ih jk => omega

omit [Fintype I] in
private theorem writeOne [DecidableEq I] {P : Node I → Prop} {a : ℤ}
    (h : ∀ z, P (a,a,z)) (x : I → ℤ) (i : I) (hx : x i = 0) (v : ℤ) :
    Trip P (a,a,x) (a,a,Function.update x i v) v.natAbs := by
  have step (t : ℤ) :
      Trip P (a,a,Function.update x i t) (a,a,Function.update x i (t+1)) 1 := by
    refine .step (h _) (h _) (.inr (.inr ⟨rfl,rfl,i,?_,?_⟩))
    · simp
    · intro j hj
      simp [Function.update_of_ne hj]
  refine Int.inductionOn' (motive := fun t =>
    Trip P (a,a,x) (a,a,Function.update x i t) t.natAbs) v 0 ?_ ?_ ?_
  · rw [show Function.update x i 0 = x from by rw [← hx,Function.update_eq_self]]
    exact .stay (h _)
  · intro k hk ih
    rw [show (k+1).natAbs = k.natAbs + 1 by omega]
    exact ih.join (step k)
  · intro k hk ih
    have w := step (k-1)
    rw [sub_add_cancel] at w
    rw [show (k-1).natAbs = k.natAbs + 1 by omega]
    exact ih.join w.rev

theorem writeAll {P : Node I → Prop} {a : ℤ} (h : ∀ z, P (a,a,z)) (y : I → ℤ) :
    Trip P (base I a) (a,a,y) (mass y) := by
  classical
  have fill (s : Finset I) :
      Trip P (a,a,0) (a,a,fun i => if i ∈ s then y i else 0)
        (∑ i ∈ s, (y i).natAbs) := by
    induction s using Finset.induction_on with
    | empty =>
      simp only [Finset.notMem_empty, if_false, Finset.sum_empty]
      exact .stay (h _)
    | @insert i s hi ih =>
      have e : (fun j => if j ∈ insert i s then y j else 0) =
          Function.update (fun j => if j ∈ s then y j else 0) i (y i) := by
        funext j
        by_cases hj : j = i
        · subst j; simp
        · simp [hj]
      rw [e,Finset.sum_insert hi,Nat.add_comm]
      exact ih.join (writeOne h _ i (by simp [hi]) _)
  simpa [mass,base] using fill Finset.univ

/-- A short path exists precisely when a small witness exists. -/
theorem budget (P : Node I → Prop) (W : (I → ℤ) → Prop)
    (sheets : ∀ a : ℤ, a = 0 ∨ a = 1 → ∀ z, P (a,a,z))
    (mid : ∀ z, W z → P (0,1,z))
    (off : ∀ u, P u → u.1 ≠ u.2.1 → W u.2.2) (N : ℕ) :
    (∃ k ≤ N, Trip P (base I 0) (base I 1) k) ↔ ∃ z, W z ∧ 2 * mass z + 2 ≤ N := by
  constructor
  · rintro ⟨k,hk,w⟩
    obtain h | ⟨u,i,j,hn,hu,a,b,he⟩ := crossing w
    · exact (zero_ne_one (α := ℤ) h).elim
    refine ⟨u.2.2,off u hu hn,?_⟩
    have f := (trip_bound a).1
    have g := (trip_bound b).2
    have zero (t : ℤ) : potential (base I t) = 0 := by simp [potential,base,mass]
    have val : potential u = mass u.2.2 + 1 := by simp [potential,hn]
    rw [zero,val] at f g
    omega
  · rintro ⟨z,hz,hs⟩
    have l := sheets 0 (.inl rfl)
    have r := sheets 1 (.inr rfl)
    have w := mid z hz
    have i : Trip P (0,0,z) (0,1,z) 1 :=
      .step (l z) w (.inr (.inl ⟨rfl,rfl,rfl⟩))
    have j : Trip P (0,1,z) (1,1,z) 1 :=
      .step w (r z) (.inl ⟨rfl,rfl⟩)
    exact ⟨(mass z + 1 + 1) + mass z,by omega,
      (((writeAll l z).join i).join j).join (writeAll r z).rev⟩

variable {m n p : ℕ} (B : (Fin m → ℤ) →ₗ[ℤ] (Fin n → ℤ) →ₗ[ℤ] (Fin p → ℤ))
    (S : RawSystem)

theorem system_budget (N : ℕ) :
    (∃ k ≤ N, Trip (guardRows (witness B S)) (base _ 0) (base _ 1) k) ↔
      ∃ z, witness B S z ∧ 2 * mass z + 2 ≤ N := by
  apply budget
  · exact fun _ ha z => sheet _ ha z
  · exact fun _ h => ⟨le_rfl,(show (0:ℤ) ≤ 1 by decide),le_rfl,fun _ => h⟩
  · exact fun _ h => h.2.2.2

theorem minimum (hs : rawSat B S) :
    ∃ z, witness B S z ∧
      (∀ y, witness B S y → mass z ≤ mass y) ∧
      (∀ N, (∃ k ≤ N, Trip (guardRows (witness B S)) (base _ 0) (base _ 1) k) ↔
        2 * mass z + 2 ≤ N) := by
  classical
  have ex : ∃ k, ∃ z, witness B S z ∧ mass z = k := by
    obtain ⟨z,hz⟩ := (witness_iff B S).mpr hs
    exact ⟨_,z,hz,rfl⟩
  obtain ⟨z,hz,he⟩ := Nat.find_spec ex
  have least (y) (hy : witness B S y) : mass z ≤ mass y :=
    he.trans_le (Nat.find_min' ex ⟨y,hy,rfl⟩)
  refine ⟨z,hz,least,fun N => ?_⟩
  rw [system_budget]
  constructor
  · rintro ⟨y,hy,h⟩
    have := least y hy
    omega
  · exact fun h => ⟨z,hz,h⟩

end ManinBilinear.EditDistance
