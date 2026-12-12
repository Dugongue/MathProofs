import Mathproof.ManinCubicEdits
import Mathproof.DegreeSynthesisBinary

/-!
# Equivalence relations as connected components of an integer graph

There are two pairs of address registers and two switches. With both
switches off the first address is locked by duplication. With both on
the second is locked. The only intermediate state requires a witness
for the binary relation and locks both addresses.

The difference of the switches activates the quartic test, so the
degree is at most five. Congruences keep every walk from the marked
ray within the three intended states.
-/

namespace ManinBilinear.EquivalenceGraph

open MvPolynomial SelectorEdit CubicEdits
open ProductEdit (Chain Step line)

abbrev Body (I : Type) := Bool ⊕ Bool ⊕ Bool ⊕ I
abbrev Board (I : Type) := Unit ⊕ Body I

variable {I : Type}

def put (c : ℤ) (x : Body I → ℤ) : Board I → ℤ := point (fun _ => c) x

def node (s t a a' b b' : ℤ) (x : I → ℤ) :=
  put 0 (pack s t (pack a a' (pack b b' x)))

def start (I : Type) (n : ℕ) : Board I → ℤ := node 0 0 n n 0 0 0

def s : Board I := .inr (.inl false)
def t : Board I := .inr (.inl true)
def l (b : Bool) : Board I := .inr (.inr (.inl b))
def r (b : Bool) : Board I := .inr (.inr (.inr (.inl b)))
def w (i : I) : Board I := .inr (.inr (.inr (.inr i)))

def addr : Bool ⊕ I → Board I
  | .inl false => l false
  | .inl true => r false
  | .inr i => w i

def charge (a b x y z : ℤ) :=
  a*(a-1) + b*(b-1) + 4*b*(1-a) +
    8*((1-b)*x^2 + a*y^2 + (a-b)*z)

variable (W : (Bool ⊕ I → ℤ) → ℤ)

def costAt (v : Board I → ℤ) := charge (v s) (v t)
  (v (l false) - v (l true)) (v (r false) - v (r true)) (W (v ∘ addr))

def valid (v : Board I → ℤ) := v (.inl ()) = 2 * costAt W v

def good (v : Board I → ℤ) := v (.inl ()) = 0 ∧
  (v s = 0 ∨ v s = 1) ∧ (v t = 0 ∨ v t = 1)

def label (v : Board I → ℤ) := if v t = 0 then (v (l false)).toNat else (v (r false)).toNat

private theorem shift {u v : Board I → ℤ} (e : flip u v) (i : Board I) :
    v i = u i ∨ v i = u i + 1 ∨ v i = u i - 1 := by
  rcases e with ⟨j,h,k⟩|⟨j,h,k⟩ <;> by_cases hi : i = j
  · subst i; exact .inr (.inl h)
  · exact .inl (k i hi)
  · subst i; omega
  · exact .inl (k i hi).symm

private theorem other {u v : Board I → ℤ} (e : flip u v)
    {i j : Board I} (h : i ≠ j) (hi : u i ≠ v i) : u j = v j := by
  rcases e with ⟨k,_,hk⟩|⟨k,_,hk⟩
  · by_cases he : i = k
    · subst k; exact (hk j (Ne.symm h)).symm
    · exact (hi (hk i he).symm).elim
  · by_cases he : i = k
    · subst k; exact hk j (Ne.symm h)
    · exact (hi (hk i he)).elim

private theorem locked {u v : Board I → ℤ} (e : flip u v)
    {i j : Board I} (h : i ≠ j) (hu : u i = u j) (hv : v i = v j) :
    u i = v i := by
  by_contra hn
  exact hn (hu.trans ((other e h hn).trans hv.symm))

private theorem bit_of_step {a b x y z : ℤ} (h : charge a b x y z = 0)
    (ha : -1 ≤ a ∧ a ≤ 2) (hb : -1 ≤ b ∧ b ≤ 2)
    (one : (a = 0 ∨ a = 1) ∨ (b = 0 ∨ b = 1)) :
    (a = 0 ∨ a = 1) ∧ (b = 0 ∨ b = 1) := by
  let q := b*(1-a) + 2*((1-b)*x^2 + a*y^2 + (a-b)*z)
  have he : a*(a-1) + b*(b-1) + 4*q = 0 := by
    unfold q
    unfold charge at h
    linarith
  clear h
  generalize q = k at he
  have da : a = -1 ∨ a = 0 ∨ a = 1 ∨ a = 2 := by omega
  have db : b = -1 ∨ b = 0 ∨ b = 1 ∨ b = 2 := by omega
  rcases da with h|h|h|h <;> rcases db with g|g|g|g <;>
    rw [h,g] at he <;> norm_num at he <;> omega

theorem preserve {u v : Board I → ℤ} (e : flip u v)
    (hu : good u) (hv : valid W v) : good v := by
  obtain ⟨c,h,g⟩ := hu
  have h₁ := shift e (.inl ())
  have h₂ := shift e s
  have h₃ := shift e t
  unfold valid at hv
  have hz : v (.inl ()) = 0 := by omega
  refine ⟨hz,bit_of_step (show costAt W v = 0 by omega) (by omega) (by omega) ?_⟩
  by_cases eq : u s = v s
  · exact .inl (eq ▸ h)
  · have et : u t = v t := other e (by simp [s,t]) eq
    exact .inr (et ▸ g)

variable {R : ℕ → ℕ → Prop}
variable (pos : ∀ v, 0 ≤ W v)
variable (sound : ∀ v, W v = 0 → R (v (.inl false)).toNat (v (.inl true)).toNat)

include pos sound in
private theorem locks {v : Board I → ℤ} (hv : valid W v) (g : good v) :
    (v t = 0 → v (l false) = v (l true)) ∧
    (v t = 1 → v (r false) = v (r true) ∧ v s = 1) ∧
    (v s = 1 → v t = 0 → R (v (l false)).toNat (v (r false)).toNat) := by
  obtain ⟨c,hs,ht⟩ := g
  unfold valid at hv
  have h : costAt W v = 0 := by omega
  have hp := pos (v ∘ addr)
  unfold costAt charge at h
  rcases hs with hs|hs <;> rcases ht with ht|ht <;> rw [hs,ht] at h ⊢ <;> norm_num at h ⊢
  · exact sub_eq_zero.mp h
  · omega
  · have eq : v (l false) = v (l true) := by nlinarith [sq_nonneg (v (r false) - v (r true))]
    exact ⟨eq,sound (v ∘ addr) (by nlinarith [sq_nonneg (v (l false) - v (l true)), sq_nonneg (v (r false) - v (r true))])⟩
  · exact sub_eq_zero.mp h

include pos sound in
private theorem across {u v : Board I → ℤ} (e : flip u v)
    (hu : valid W u) (hv : valid W v) (gu : good u) (gv : good v)
    (a : u t = 0) (b : v t = 1) : R (label u) (label v) := by
  have ne : u t ≠ v t := by omega
  have hs : u s = v s := other e (by simp [t,s]) ne
  have hr : u (r false) = v (r false) := other e (by simp [t,r]) ne
  have hm := (locks W pos sound hu gu).2.2 (hs.trans ((locks W pos sound hv gv).2.1 b).2) a
  simpa [label,a,b,hr] using hm

include pos sound in
theorem relate (he : Equivalence R) {u v : Board I → ℤ} (e : flip u v)
    (hu : valid W u) (hv : valid W v) (gu : good u) (gv : good v) :
    R (label u) (label v) := by
  have A := locks W pos sound hu gu
  have B := locks W pos sound hv gv
  rcases gu.2.2 with a|a <;> rcases gv.2.2 with b|b
  · have h := locked e (by simp [l]) (A.1 a) (B.1 b)
    simp only [label,a,b,h,if_true]
    exact he.refl _
  · exact across W pos sound e hu hv gu gv a b
  · exact he.symm (across W pos sound (Or.symm e) hv hu gv gu b a)
  · have h := locked e (by simp [r]) (A.2.1 a).1 (B.2.1 b).1
    simpa [label,a,b,h] using he.refl (v (r false)).toNat

include pos sound in
theorem transport (he : Equivalence R) {u v : Board I → ℤ} (h : Chain (valid W) u v) :
    (good u → good v ∧ R (label u) (label v)) ∧
    (good v → good u ∧ R (label v) (label u)) := by
  induction h with
  | stay _ => exact ⟨fun g => ⟨g,he.refl _⟩,fun g => ⟨g,he.refl _⟩⟩
  | step hu hv e =>
    constructor
    · intro gu
      have gv := preserve W (.inl e) gu hv
      exact ⟨gv,relate W pos sound he (.inl e) hu hv gu gv⟩
    · intro gv
      have gu := preserve W (.inr e) gv hu
      exact ⟨gu,relate W pos sound he (.inr e) hv hu gv gu⟩
  | rev _ ih => exact ih.symm
  | join _ _ ih jk =>
    constructor
    · intro g
      obtain ⟨g',h⟩ := ih.1 g
      obtain ⟨g'',k⟩ := jk.1 g'
      exact ⟨g'',he.trans h k⟩
    · intro g
      obtain ⟨g',h⟩ := jk.2 g
      obtain ⟨g'',k⟩ := ih.2 g'
      exact ⟨g'',he.trans h k⟩

private theorem free {J : Type} [Fintype J] {P : (J → ℤ) → Prop} {x y : J → ℤ}
    (h : ∀ z, (∀ i, x i = y i → z i = x i) → P z) : Chain P x y := by
  classical
  let f (T : Finset J) (i : J) := if i ∈ T then y i else x i
  have go (T : Finset J) : Chain P x (f T) := by
    induction T using Finset.induction_on with
    | empty =>
      have he : f ∅ = x := by funext i; simp [f]
      rw [he]
      exact .stay (h _ fun _ _ => rfl)
    | @insert i T hi ih =>
      by_cases e : x i = y i
      · have he : f (insert i T) = f T := by
          funext j
          by_cases hj : j = i
          · subst j; simp [f,e]
          · simp [f,hj]
        rw [he]
        exact ih
      let g (a : ℤ) := Function.update (f T) i a
      have ok (a) : P (g a) := by
        apply h
        intro j hj
        have ne : j ≠ i := by rintro rfl; contradiction
        simp [g,Function.update_of_ne ne,f,hj]
      have edge (a) : Step (g a) (g (a+1)) := by
        refine ⟨i,by simp [g],fun j hj => ?_⟩
        simp [g,Function.update_of_ne hj]
      have p := line P g ok edge (x i) (y i)
      have l₀ : g (x i) = f T := by
        unfold g
        rw [Function.update_eq_self_iff]
        simp [f,hi]
      have l₁ : g (y i) = f (insert i T) := by
        funext j
        by_cases hj : j = i
        · subst j; simp [g,f]
        · simp [g,f,hj]
      rw [l₀,l₁] at p
      exact ih.join p
  simpa [f] using go Finset.univ

theorem left_ok {v : Board I → ℤ} (c : v (.inl ()) = 0) (a : v s = 0) (b : v t = 0)
    (e : v (l false) = v (l true)) : valid W v := by
  simp [valid,c,costAt,charge,a,b,e]

theorem right_ok {v : Board I → ℤ} (c : v (.inl ()) = 0) (a : v s = 1) (b : v t = 1)
    (e : v (r false) = v (r true)) : valid W v := by
  simp [valid,c,costAt,charge,a,b,e]

def finish (I : Type) (n : ℕ) : Board I → ℤ := node 1 1 0 0 n n 0

theorem cross [Fintype I] (a b : ℕ) (x : I → ℤ)
    (h : W (pack a b x) = 0) :
    Chain (valid W) (start I a) (finish I b) := by
  let A := node 0 0 a a b b x
  let B := node 1 0 a a b b x
  let C := node 1 1 a a b b x
  have hA : valid W A := left_ok W rfl rfl rfl rfl
  have hC : valid W C := right_ok W rfl rfl rfl rfl
  have hB : valid W B := by
    have e : B ∘ addr = pack a b x := by
      funext i
      rcases i with (_|_)|i <;> rfl
    change (0 : ℤ) = 2 * charge 1 0 ((a:ℤ)-a) ((b:ℤ)-b) (W (B ∘ addr))
    rw [e,h]
    norm_num [charge]
  have ab : Step A B := by
    refine ⟨s,rfl,?_⟩
    rintro (u|((_ | _)|j)) hj <;> first | rfl | exact (hj rfl).elim
  have bc : Step B C := by
    refine ⟨t,rfl,?_⟩
    rintro (u|((_ | _)|j)) hj <;> first | rfl | exact (hj rfl).elim
  have enter : Chain (valid W) (start I a) A := by
    apply free
    intro v hv
    exact left_ok W (hv _ rfl) (hv _ rfl) (hv _ rfl)
      ((hv (l false) rfl).trans (hv (l true) rfl).symm)
  have leave : Chain (valid W) C (finish I b) := by
    apply free
    intro v hv
    exact right_ok W (hv _ rfl) (hv _ rfl) (hv _ rfl)
      ((hv (r false) rfl).trans (hv (r true) rfl).symm)
  exact ((enter.join (.step hA hB ab)).join (.step hB hC bc)).join leave

noncomputable section

def equation (P : MvPolynomial (Bool ⊕ I) ℤ) : MvPolynomial (Board I) ℤ :=
  X (.inl ()) - C 2 * (X s * (X s - 1) + X t * (X t - 1) +
    C 4 * X t * (1 - X s) +
    C 8 * ((1 - X t) * (X (l false) - X (l true))^2 +
      X s * (X (r false) - X (r true))^2 + (X s - X t) * rename addr P))

theorem equation_iff (P : MvPolynomial (Bool ⊕ I) ℤ) :
    (fun v => eval v (equation P) = 0) = valid (fun x => eval x P) := by
  funext v
  apply propext
  simp only [equation,map_sub,map_mul,map_add,map_pow,map_one,eval_X,eval_C,
    eval_rename,sub_eq_zero]
  rfl

theorem degree (P : MvPolynomial (Bool ⊕ I) ℤ) (hp : P.totalDegree ≤ 4) :
    (equation P).totalDegree ≤ 5 := by
  have scalar (n : ℤ) (Q : MvPolynomial (Board I) ℤ) {d : ℕ}
      (h : Q.totalDegree ≤ d) : (C n * Q).totalDegree ≤ d := by
    refine (totalDegree_mul _ _).trans ?_
    rw [totalDegree_C,zero_add]
    exact h
  have lin (i : Board I) : (X i : MvPolynomial (Board I) ℤ).totalDegree ≤ 1 := by simp
  have diff (i j : Board I) : (X i - X j : MvPolynomial (Board I) ℤ).totalDegree ≤ 1 :=
    (totalDegree_sub _ _).trans (max_le (lin _) (lin _))
  have sq (i j : Board I) : ((X i - X j : MvPolynomial (Board I) ℤ)^2).totalDegree ≤ 2 := by
    rw [pow_two]
    exact (totalDegree_mul _ _).trans (Nat.add_le_add (diff _ _) (diff _ _))
  have one (i : Board I) : (1 - X i : MvPolynomial (Board I) ℤ).totalDegree ≤ 1 :=
    (totalDegree_sub _ _).trans (max_le (by simp) (lin _))
  have bitdeg (i : Board I) :
      (X i * (X i - 1) : MvPolynomial (Board I) ℤ).totalDegree ≤ 5 :=
    (totalDegree_mul _ _).trans ((Nat.add_le_add (lin i)
      ((totalDegree_sub _ _).trans (max_le (lin i) (by simp)))).trans (by decide : 1 + 1 ≤ 5))
  unfold equation
  refine (totalDegree_sub _ _).trans (max_le (by simp) (scalar _ _ ?_))
  refine (totalDegree_add _ _).trans (max_le ?_ (scalar _ _ ?_))
  · refine (totalDegree_add _ _).trans (max_le
      ((totalDegree_add _ _).trans (max_le (bitdeg _) (bitdeg _))) ?_)
    exact (totalDegree_mul _ _).trans ((Nat.add_le_add (scalar _ _ (lin _)) (one _)).trans
      (by decide : 1 + 1 ≤ 5))
  · refine (totalDegree_add _ _).trans (max_le ?_
      ((totalDegree_mul _ _).trans (Nat.add_le_add (diff _ _)
        ((totalDegree_rename_le _ _).trans hp))))
    exact (totalDegree_add _ _).trans (max_le
      ((totalDegree_mul _ _).trans ((Nat.add_le_add (one _) (sq _ _)).trans (by decide : 1 + 2 ≤ 5)))
      ((totalDegree_mul _ _).trans ((Nat.add_le_add (lin _) (sq _ _)).trans (by decide : 1 + 2 ≤ 5))))

theorem single_output (P : MvPolynomial (Bool ⊕ I) ℤ) (x : Body I → ℤ) :
    ∃! c : ℤ, eval (put c x) (equation P) = 0 := by
  have h (c : ℤ) : eval (put c x) (equation P) = 0 ↔
      c = 2 * costAt (fun v => eval v P) (put 0 x) := by
    rw [Iff.of_eq (congrFun (equation_iff P) (put c x))]
    have e : put c x ∘ addr = put 0 x ∘ addr := by
      funext i
      rcases i with (_|_)|i <;> rfl
    unfold valid costAt
    rw [e]
    rfl
  exact ⟨_,(h _).mpr rfl,fun c h' => (h c).mp h'⟩

theorem realize_equivalence {R : ℕ → ℕ → Prop} (he : Equivalence R)
    (hr : REPred (Function.uncurry R)) :
    ∃ (I : Type) (_ : Fintype I) (F : MvPolynomial (Board I) ℤ),
      F.totalDegree ≤ 5 ∧ (∀ x, ∃! c : ℤ, eval (put c x) F = 0) ∧
      (∀ n : ℕ, eval (start I n) F = 0) ∧
      ∀ m n : ℕ, Chain (fun v => eval v F = 0) (start I m) (start I n) ↔ R m n := by
  obtain ⟨I,fin,P,hp,hpos,h⟩ := BinaryWitness.quartic hr
  let Q := fun x => eval x P
  have hs (v : Bool ⊕ I → ℤ) (hv : Q v = 0) :
      R (v (.inl false)).toNat (v (.inl true)).toNat := by
    have eq : pack (v (.inl false)) (v (.inl true)) (data v) = v := by
      funext j
      rcases j with (_|_)|j <;> rfl
    apply ((h _ _).mp ⟨data v,?_⟩).2.2
    change Q (pack _ _ _) = 0
    rw [eq]
    exact hv
  have link (m n : ℕ) (hmn : R m n) :
      Chain (valid Q) (start I m) (finish I n) := by
    obtain ⟨x,hx⟩ := (h m n).mpr ⟨by omega,by omega,by simpa using hmn⟩
    exact cross Q m n x hx
  refine ⟨I,fin,equation P,degree P hp,single_output P,?_,?_⟩
  · intro n
    apply (Iff.of_eq (congrFun (equation_iff P) _)).mpr
    exact left_ok Q rfl rfl rfl rfl
  · intro m n
    rw [equation_iff]
    constructor
    · intro path
      have h₀ : good (start I m) := ⟨rfl,.inl rfl,.inl rfl⟩
      have h₁ := ((transport Q hpos hs he path).1 h₀).2
      change R (m : ℤ).toNat (n : ℤ).toNat at h₁
      simpa using h₁
    · exact fun hmn => (link m n hmn).join (link n n (he.refl n)).rev

end

end ManinBilinear.EquivalenceGraph
