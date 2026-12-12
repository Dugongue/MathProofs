import Mathproof.ManinUniversalComponents
import Mathproof.DegreeSynthesisCubicTest

/-!
# One cubic integer graph for all enumerable equivalence relations

Replace a single witness test by a walk in the zero set of a cubic.
Two switches select an entrance, a middle layer and an exit. Only the
middle layer allows movement of the internal walk. Each outer layer
fixes its own endpoint and releases one address. A unit change of any
locked coordinate incurs an odd penalty, whereas the internal cubic
contributes an even value.
-/

namespace ManinBilinear.CubicComponents
open _root_.ManinBilinear.EquivalenceGraph _root_.ManinBilinear.FixedMachine MvPolynomial
open _root_.ManinBilinear.ProductEdit (Chain Step line)
open SelectorEdit (flip)
open CubicEdits (pack)
open UniversalComponents (edge edge_re invariant member on_row)

variable {I : Type}

def mark (u : I → ℤ) (n : ℕ) : Board I → ℤ := node 0 0 n n 0 0 u
def target (v : I → ℤ) (n : ℕ) : Board I → ℤ := node 1 1 0 0 n n v

def A (x : Board I → ℤ) := x (l false)
def B (x : Board I → ℤ) := x (r false)
def Z (x : Board I → ℤ) (i : I) := x (w i)

def mode (a b : ℤ) := (a = 0 ∧ b = 0) ∨ (a = 1 ∧ b = 0) ∨ (a = 1 ∧ b = 1)

def gate (a b n : ℤ) := a*(a-1) + b*(b-1) + 4*b*(1-a) + 8*n

private theorem next_mode {a b c d n : ℤ} (h : mode a b)
    (step : (c = a ∧ (d = b ∨ d = b+1 ∨ d = b-1)) ∨
      (d = b ∧ (c = a ∨ c = a+1 ∨ c = a-1))) (he : gate c d n = 0) :
    mode c d ∧ n = 0 := by
  unfold mode at *
  unfold gate at he
  rcases h with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;>
    rcases step with ⟨rfl,h|h|h⟩|⟨rfl,h|h|h⟩ <;> rw [h] at he ⊢ <;>
    norm_num at he ⊢ <;> omega

private theorem single {x y : Board I → ℤ} (h : flip x y) :
    ∃ i, (y i = x i+1 ∨ y i = x i-1) ∧ ∀ j, j ≠ i → y j = x j := by
  rcases h with ⟨i,hi,hj⟩ | ⟨i,hi,hj⟩
  · exact ⟨i,.inl hi,hj⟩
  · exact ⟨i,.inr (by omega),fun j h => (hj j h).symm⟩

private theorem same {x y : Board I → ℤ} (h : flip x y) {i j : Board I}
    (hij : i ≠ j) (hi : x i ≠ y i) : y j = x j := by
  obtain ⟨k,_,hk⟩ := single h
  by_cases e : i = k
  · subst k; exact hk _ (Ne.symm hij)
  · exact (hi (hk _ e).symm).elim

private theorem change_one {x y : Board I → ℤ} (h : flip x y) (i : Board I) :
    y i = x i ∨ y i = x i+1 ∨ y i = x i-1 := by
  obtain ⟨k,a,b⟩ := single h
  by_cases e : i = k
  · subst k; exact .inr a
  · exact .inl (b _ e)

private theorem keep_pair {x y : Board I → ℤ} (h : flip x y) {i j : Board I}
    (hij : i ≠ j) (hx : x i = x j) (hy : y i = y j) : y i = x i := by
  by_contra hn
  exact hn (hy.trans ((same h hij (Ne.symm hn)).trans hx.symm))

variable [Fintype I]

def dist (x u : I → ℤ) := ∑ i, (x i-u i)^2

theorem dist_nonneg (x u : I → ℤ) : 0 ≤ dist x u :=
  Finset.sum_nonneg fun _ _ => sq_nonneg _

theorem dist_zero (x u : I → ℤ) : dist x u = 0 ↔ x = u := by
  constructor
  · intro h
    funext i
    have hz := (Finset.sum_eq_zero_iff_of_nonneg
      (fun j _ => sq_nonneg (x j-u j))).mp h i (Finset.mem_univ _)
    exact sub_eq_zero.mp (sq_eq_zero_iff.mp hz)
  · rintro rfl
    simp [dist]

private theorem dist_step {x y : Board I → ℤ} (h : flip x y) :
    dist (Z y) (Z x) = 0 ∨ dist (Z y) (Z x) = 1 := by
  classical
  obtain ⟨i,hi,hj⟩ := single h
  by_cases e : ∃ j, i = w j
  · obtain ⟨j,rfl⟩ := e
    right
    unfold dist
    rw [Finset.sum_eq_single j]
    · unfold Z
      rcases hi with h|h <;> rw [h] <;> ring
    · intro k _ hk
      simp [Z,hj _ (by simp [w,hk] : w k ≠ w j)]
    · simp
  · left
    apply (dist_zero _ _).mpr
    exact funext fun j => hj _ (fun h => e ⟨j,h.symm⟩)

omit [Fintype I] in
private theorem pair_step {x y : Board I → ℤ} (h : flip x y) {i j : Board I}
    (hij : i ≠ j) (hx : x i = x j) : (y i-y j)^2 = 0 ∨ (y i-y j)^2 = 1 := by
  have a := change_one h i
  have b := change_one h j
  have c : x i = y i ∨ y j = x j := or_iff_not_imp_left.mpr (same h hij)
  have d : y i-y j = 0 ∨ y i-y j = 1 ∨ y i-y j = -1 := by omega
  rcases d with d|d|d <;> rw [d] <;> norm_num

variable (u v : I → ℤ) (H : ℤ → ℤ → (I → ℤ) → ℤ)

def mask (x : Board I → ℤ) :=
  (1-x t)*(x (l false)-x (l true))^2 + x s*(x (r false)-x (r true))^2 +
    (1-x s)*dist (Z x) u + x t*dist (Z x) v

def value (x : Board I → ℤ) := H (A x) (B x) (Z x)

def ok (x : Board I → ℤ) :=
  x (.inl ()) = 2 * gate (x s) (x t) (mask u v x + 4 * value H x)

structure Clean (x : Board I → ℤ) : Prop where
  out : x (.inl ()) = 0
  switches : mode (x s) (x t)
  left : x t = 0 → A x = x (l true)
  right : x s = 1 → B x = x (r true)
  enter : x s = 0 → Z x = u
  leave : x t = 1 → Z x = v
  zero : value H x = 0

theorem Clean.okay {x : Board I → ℤ} (h : Clean u v H x) : ok u v H x := by
  unfold ok gate mask
  rw [h.out,h.zero]
  rcases h.switches with ⟨a,b⟩|⟨a,b⟩|⟨a,b⟩
  · simp [a,b,show x (l false) = _ from h.left b,(dist_zero _ _).mpr (h.enter a)]
  · simp [a,b,show x (l false) = _ from h.left b,show x (r false) = _ from h.right a]
  · simp [a,b,show x (r false) = _ from h.right a,(dist_zero _ _).mpr (h.leave b)]

private theorem decode {x : Board I → ℤ} (c : x (.inl ()) = 0)
    (m : mode (x s) (x t)) (h : mask u v x = 0) (z : value H x = 0) : Clean u v H x := by
  refine ⟨c,m,?_,?_,?_,?_,z⟩ <;> unfold mask at h <;>
    rcases m with ⟨a,b⟩|⟨a,b⟩|⟨a,b⟩ <;>
    simp only [a,b,sub_zero,sub_self,one_mul,zero_mul,add_zero,zero_add] at h ⊢ <;>
    first | exact fun h => (zero_ne_one h).elim | exact fun h => (one_ne_zero h).elim |
      intro _
  all_goals
    rw [add_eq_zero_iff_of_nonneg (sq_nonneg _) (by first | exact sq_nonneg _ | exact dist_nonneg _ _)] at h
    first | exact sub_eq_zero.mp (sq_eq_zero_iff.mp h.1) |
      exact sub_eq_zero.mp (sq_eq_zero_iff.mp h.2) | exact (dist_zero _ _).mp h.2

private theorem stable {x y : Board I → ℤ} (h : Clean u v H x) (e : flip x y)
    (hs : x s = y s) (ht : x t = y t) :
    0 ≤ mask u v y ∧ mask u v y ≤ 2 := by
  unfold mask
  rw [← hs,← ht]
  rcases h.switches with ⟨a,b⟩|⟨a,b⟩|⟨a,b⟩
  · have L := pair_step e (by simp [l]) (h.left b)
    have D := dist_step e
    rw [h.enter a] at D
    simp only [a,b,sub_zero,one_mul,zero_mul,add_zero]
    omega
  · have L := pair_step e (by simp [l]) (h.left b)
    have M := pair_step e (by simp [r]) (h.right a)
    simp only [a,b,sub_zero,sub_self,one_mul,zero_mul,add_zero]
    omega
  · have M := pair_step e (by simp [r]) (h.right a)
    have D := dist_step e
    rw [h.leave b] at D
    simp only [a,b,sub_self,one_mul,zero_mul,add_zero,zero_add]
    omega

private theorem preserve {x y : Board I → ℤ} (h : Clean u v H x)
    (e : flip x y) (hy : ok u v H y) : Clean u v H y := by
  have c := change_one e (.inl ())
  have co := h.out
  unfold ok at hy
  have cy : y (.inl ()) = 0 := by omega
  rw [cy] at hy
  have g := next_mode (c := y s) (d := y t) h.switches (by
    by_cases p : x s = y s
    · exact .inl ⟨p.symm,change_one e t⟩
    · exact .inr ⟨same e (by simp [s,t]) p,change_one e s⟩)
    (show gate (y s) (y t) (mask u v y + 4 * value H y) = 0 by omega)
  have m := g.2
  have z : value H y = 0 := by
    by_cases p : x s = y s
    · by_cases q : x t = y t
      · have := stable u v H h e p q
        omega
      · have az : Z y = Z x := funext fun i => same e (by simp [t,w]) q
        unfold value A B
        rw [az,same e (by simp [t,l]) q,same e (by simp [t,r]) q]
        exact h.zero
    · have az : Z y = Z x := funext fun i => same e (by simp [s,w]) p
      unfold value A B
      rw [az,same e (by simp [s,l]) p,same e (by simp [s,r]) p]
      exact h.zero
  exact decode u v H cy g.1 (by omega) z

def walk (x : Board I → ℤ) (z z' : I → ℤ) :=
  Chain (fun p => H (A x) (B x) p = 0) z z'

theorem advance {x y : Board I → ℤ} (hx : Clean u v H x) (hy : Clean u v H y)
    (h : flip x y) (a : A y = A x) (b : B y = B x) :
    walk H y (Z x) (Z y) := by
  have h₁ : H (A y) (B y) (Z x) = 0 := by rw [a,b]; exact hx.zero
  have h₂ : H (A y) (B y) (Z y) = 0 := hy.zero
  by_cases e : Z x = Z y
  · rw [e]; exact .stay h₂
  obtain ⟨i,hi⟩ := Function.ne_iff.mp e
  have h' (j) (hj : j ≠ i) : Z y j = Z x j := same h (by simp [w,Ne.symm hj]) hi
  rcases change_one h (w i) with g|g|g
  · exact (hi g.symm).elim
  · exact .step h₁ h₂ ⟨i,g,h'⟩
  · exact (Chain.step h₂ h₁ ⟨i,by unfold Z; omega,fun j hj => (h' j hj).symm⟩).rev

variable (D : ℤ → Prop)

def Seen (x : Board I → ℤ) :=
  Clean u v H x ∧
    ((x t = 0 ∧ D (A x) ∧ walk H x u (Z x)) ∨
     (x s = 1 ∧ D (B x) ∧ walk H x v (Z x)))

variable (bridge : ∀ a b, Chain (fun p => H a b p = 0) u v → (D a ↔ D b))

include bridge in
theorem follow {x y : Board I → ℤ} (hx : Seen u v H D x) (e : flip x y)
    (q : ok u v H y) : Seen u v H D y := by
  obtain ⟨hx,tag⟩ := hx
  have hy := preserve u v H hx e q
  refine ⟨hy,?_⟩
  have mx := hx.switches
  have my := hy.switches
  unfold mode at mx my
  have stay (z : I → ℤ) (a : A y = A x) (b : B y = B x)
      (p : walk H x z (Z x)) : walk H y z (Z y) := by
    have p' : walk H y z (Z x) := by unfold walk; rw [a,b]; exact p
    exact Chain.join p' (advance u v H hx hy e a b)
  rcases tag with ⟨xt,d,p⟩|⟨xs,d,p⟩
  · by_cases yt : y t = 0
    · have a : A y = A x := keep_pair e (by simp [l]) (hx.left xt) (hy.left yt)
      refine .inl ⟨yt,a.symm ▸ d,?_⟩
      by_cases b : B y = B x
      · exact stay _ a b p
      have g : y s = 0 := by
        have eq : y s = x s := same e (by simp [r,s]) (Ne.symm b)
        by_contra hn
        exact b (keep_pair e (by simp [r]) (hx.right (by omega)) (hy.right (by omega)))
      rw [← hy.enter g]
      exact .stay hy.zero
    · have ne : x t ≠ y t := by omega
      have a : A y = A x := same e (by simp [t,l]) ne
      have b : B y = B x := same e (by simp [t,r]) ne
      have h := stay _ a b p
      rw [hy.leave (by omega)] at h
      refine .inr ⟨by omega,(bridge _ _ h).mp (a.symm ▸ d),?_⟩
      rw [← hy.leave (by omega)]
      exact .stay hy.zero
  · by_cases ys : y s = 1
    · have b : B y = B x := keep_pair e (by simp [r]) (hx.right xs) (hy.right ys)
      refine .inr ⟨ys,b.symm ▸ d,?_⟩
      by_cases a : A y = A x
      · exact stay _ a b p
      have g : y t = 1 := by
        have eq : y t = x t := same e (by simp [l,t]) (Ne.symm a)
        by_contra hn
        exact a (keep_pair e (by simp [l]) (hx.left (by omega)) (hy.left (by omega)))
      rw [← hy.leave g]
      exact .stay hy.zero
    · have ne : x s ≠ y s := by omega
      have a : A y = A x := same e (by simp [s,l]) ne
      have b : B y = B x := same e (by simp [s,r]) ne
      have h := stay _ a b p
      rw [hy.enter (by omega)] at h
      refine .inl ⟨by omega,(bridge _ _ (Chain.rev h)).mpr (b.symm ▸ d),?_⟩
      rw [← hy.enter (by omega)]
      exact .stay hy.zero

include bridge in
theorem follow_path {x y : Board I → ℤ} (p : Chain (ok u v H) x y) :
    Seen u v H D x ↔ Seen u v H D y := by
  induction p with
  | stay _ => rfl
  | step hx hy e =>
    exact ⟨fun h => follow u v H D bridge h (.inl e) hy,
      fun h => follow u v H D bridge h (.inr e) hx⟩
  | rev _ ih => exact ih.symm
  | join _ _ ih jk => exact ih.trans jk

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


variable (ends : ∀ a b, H a b u = 0 ∧ H a b v = 0)

include ends in
theorem entrance {x : Board I → ℤ} (c : x (.inl ()) = 0) (a : x s = 0) (b : x t = 0)
    (l₀ : A x = x (l true)) (z : Z x = u) : Clean u v H x :=
  ⟨c,.inl ⟨a,b⟩,fun _ => l₀,fun h => by omega,fun _ => z,fun h => by omega,by
    unfold value; rw [z]; exact (ends _ _).1⟩

include ends in
theorem outside {x : Board I → ℤ} (c : x (.inl ()) = 0) (a : x s = 1) (b : x t = 1)
    (r₀ : B x = x (r true)) (z : Z x = v) : Clean u v H x :=
  ⟨c,.inr (.inr ⟨a,b⟩),fun h => by omega,fun _ => r₀,fun h => by omega,fun _ => z,by
    unfold value; rw [z]; exact (ends _ _).2⟩

theorem lift (a b : ℤ) {x y : I → ℤ}
    (p : Chain (fun z => H a b z = 0) x y) :
    Chain (ok u v H) (node 1 0 a a b b x) (node 1 0 a a b b y) := by
  have pass (z) (h : H a b z = 0) : ok u v H (node 1 0 a a b b z) :=
    Clean.okay _ _ _ ⟨rfl,.inr (.inl ⟨rfl,rfl⟩),fun _ => rfl,fun _ => rfl,
      fun g => by change (1:ℤ) = 0 at g; omega,fun g => by change (0:ℤ) = 1 at g; omega,h⟩
  induction p with
  | stay h => exact .stay (pass _ h)
  | step hx hy e =>
    obtain ⟨i,hi,hj⟩ := e
    refine .step (pass _ hx) (pass _ hy) ⟨w i,hi,?_⟩
    rintro (j|j|j|j|j) h <;> first | rfl | exact hj j (by simpa [w] using h)
  | rev _ ih => exact ih.rev
  | join _ _ ih jk => exact ih.join jk

include ends in
theorem crossing (a b : ℕ) (p : Chain (fun z => H a b z = 0) u v) :
    Chain (ok u v H) (mark u a) (target v b) := by
  have in₀ : Chain (ok u v H) (mark u a) (node 0 0 a a b b u) := by
    apply free
    intro z h
    exact Clean.okay _ _ _ (entrance u v H ends (h _ rfl) (h _ rfl) (h _ rfl)
      ((h (l false) rfl).trans (h (l true) rfl).symm) (funext fun i => h (w i) rfl))
  have out₀ : Chain (ok u v H) (node 1 1 a a b b v) (target v b) := by
    apply free
    intro z h
    exact Clean.okay _ _ _ (outside u v H ends (h _ rfl) (h _ rfl) (h _ rfl)
      ((h (r false) rfl).trans (h (r true) rfl).symm) (funext fun i => h (w i) rfl))
  have good_mid (z : I → ℤ) (hz : H a b z = 0) : ok u v H (node 1 0 a a b b z) :=
    Clean.okay _ _ _ ⟨rfl,.inr (.inl ⟨rfl,rfl⟩),fun _ => rfl,fun _ => rfl,
      fun g => by change (1:ℤ) = 0 at g; omega,fun g => by change (0:ℤ) = 1 at g; omega,hz⟩
  have enter : Chain (ok u v H) (node 0 0 a a b b u) (node 1 0 a a b b u) := by
    refine .step (Clean.okay _ _ _ (entrance u v H ends rfl rfl rfl rfl rfl))
      (good_mid _ (ends _ _).1) ⟨s,rfl,?_⟩
    rintro (j|((_ | _)|j)) hj <;> first | rfl | exact (hj rfl).elim
  have leave : Chain (ok u v H) (node 1 0 a a b b v) (node 1 1 a a b b v) := by
    refine .step (good_mid _ (ends _ _).2)
      (Clean.okay _ _ _ (outside u v H ends rfl rfl rfl rfl rfl)) ⟨t,rfl,?_⟩
    rintro (j|((_ | _)|j)) hj <;> first | rfl | exact (hj rfl).elim
  exact (((in₀.join enter).join (lift u v H a b p)).join leave).join out₀

noncomputable section

def penalty (z : I → ℤ) : MvPolynomial (Board I) ℤ :=
  ∑ i, (X (w i) - C (z i))^2

def poly (P : MvPolynomial (Bool ⊕ I) ℤ) : MvPolynomial (Board I) ℤ :=
  X (.inl ()) - C 2 * (X s*(X s-1) + X t*(X t-1) + C 4*X t*(1-X s) +
    C 8 * ((1-X t)*(X (l false)-X (l true))^2 + X s*(X (r false)-X (r true))^2 +
      (1-X s)*penalty u + X t*penalty v + C 4*rename addr P))

def test (P : MvPolynomial (Bool ⊕ I) ℤ) (a b : ℤ) (z : I → ℤ) :=
  eval (pack a b z) P

theorem zeros (P : MvPolynomial (Bool ⊕ I) ℤ) :
    (fun x => eval x (poly u v P) = 0) = ok u v (test P) := by
  funext x
  apply propext
  have e : x ∘ addr = pack (A x) (B x) (Z x) := by
    funext i
    rcases i with (_|_)|i <;> rfl
  simp only [poly,penalty,map_sub,map_mul,map_add,map_pow,map_one,map_sum,eval_X,eval_C,
    eval_rename,e,sub_eq_zero]
  rfl

theorem degree_three (P : MvPolynomial (Bool ⊕ I) ℤ) (hp : P.totalDegree ≤ 3) :
    (poly u v P).totalDegree ≤ 3 := by
  have scalar (n : ℤ) (Q : MvPolynomial (Board I) ℤ) {d : ℕ}
      (h : Q.totalDegree ≤ d) : (C n * Q).totalDegree ≤ d := by
    refine (totalDegree_mul _ _).trans ?_
    rw [totalDegree_C,zero_add]
    exact h
  have lin (i : Board I) : (X i : MvPolynomial (Board I) ℤ).totalDegree ≤ 1 := by simp
  have sq (i j : Board I) : ((X i - X j : MvPolynomial (Board I) ℤ)^2).totalDegree ≤ 2 :=
    (totalDegree_pow _ _).trans (Nat.mul_le_mul_left 2
      ((totalDegree_sub _ _).trans (max_le (lin i) (lin j))))
  have aux (z : I → ℤ) : (penalty z).totalDegree ≤ 2 := by
    apply totalDegree_finsetSum_le
    intro i _
    exact (totalDegree_pow _ _).trans (Nat.mul_le_mul_left 2
      ((totalDegree_sub_C_le _ _).trans (lin _)))
  have one (i : Board I) : (1 - X i : MvPolynomial (Board I) ℤ).totalDegree ≤ 1 :=
    (totalDegree_sub _ _).trans (max_le (by simp) (lin _))
  have bitdeg (i : Board I) :
      (X i * (X i - 1) : MvPolynomial (Board I) ℤ).totalDegree ≤ 3 :=
    (totalDegree_mul _ _).trans ((Nat.add_le_add (lin i)
      ((totalDegree_sub _ _).trans (max_le (lin i) (by simp)))).trans (by decide : 1 + 1 ≤ 3))
  have mul {Q T : MvPolynomial (Board I) ℤ} (a : Q.totalDegree ≤ 1) (b : T.totalDegree ≤ 2) :
      (Q*T).totalDegree ≤ 3 := (totalDegree_mul _ _).trans (Nat.add_le_add a b)
  have add {Q T : MvPolynomial (Board I) ℤ} (a : Q.totalDegree ≤ 3) (b : T.totalDegree ≤ 3) :
      (Q+T).totalDegree ≤ 3 := (totalDegree_add _ _).trans (max_le a b)
  unfold poly
  refine (totalDegree_sub _ _).trans (max_le (by simp) (scalar _ _ (add ?_ (scalar _ _ ?_))))
  · exact add (add (bitdeg _) (bitdeg _)) (mul (scalar _ _ (lin _)) ((one _).trans (by decide)))
  · exact add (add (add (add (mul (one _) (sq _ _)) (mul (lin _) (sq _ _)))
      (mul (one _) (aux u))) (mul (lin _) (aux v))) (scalar _ _ ((totalDegree_rename_le _ _).trans hp))

theorem output (P : MvPolynomial (Bool ⊕ I) ℤ) (x : Body I → ℤ) :
    ∃! c : ℤ, eval (put c x) (poly u v P) = 0 := by
  let y := put 0 x
  have h (c : ℤ) : eval (put c x) (poly u v P) = 0 ↔
      c = 2 * gate (y s) (y t) (mask u v y + 4 * value (test P) y) :=
    Iff.of_eq (congrFun (zeros u v P) (put c x))
  exact ⟨_,(h _).mpr rfl,fun c h' => (h c).mp h'⟩

theorem universal_cubic :
    ∃ (I : Type) (_ : Fintype I) (u : I → ℤ) (F : MvPolynomial (Board I) ℤ),
      F.totalDegree ≤ 3 ∧ (∀ x, ∃! c : ℤ, eval (put c x) F = 0) ∧
      (∀ n : ℕ, eval (mark u n) F = 0) ∧
      ∀ R : ℕ → ℕ → Prop, Equivalence R → REPred (Function.uncurry R) →
        ∃ e : ℕ, ∀ f m n : ℕ, Chain (fun v => eval v F = 0)
          (mark u (slot e m)) (mark u (slot f n)) ↔ e = f ∧ R m n := by
  obtain ⟨I,fin,P,u,v,hp,hu,h⟩ := BinaryCubic.cubic edge_re
  have ends : ∀ a b, test P a b u = 0 ∧ test P a b v = 0 := hu
  have good (n : ℕ) : Clean u v (test P) (mark u n) :=
    entrance u v _ ends rfl rfl rfl rfl rfl
  have link (m n : ℕ) (hmn : edge m n) : Chain (ok u v (test P)) (mark u m) (target v n) :=
    crossing u v _ ends m n ((h m n).mpr ⟨by omega,by omega,by simpa using hmn⟩)
  refine ⟨I,fin,u,poly u v P,degree_three u v P hp,output u v P,?_,?_⟩
  · intro n
    exact (Iff.of_eq (congrFun (zeros u v P) _)).mpr ((good n).okay _ _ _)
  intro R he hr
  have hc : REPred (fun n => Function.uncurry R (Nat.unpair n)) :=
    Partrec.comp hr Computable.unpair
  obtain ⟨e,heq⟩ := universal hc
  have row (m n : ℕ) : edge (slot e m) (slot e n) ↔ R m n := by
    rw [on_row, ← heq, Nat.unpair_pair]
    rfl
  refine ⟨e,fun f m n => ?_⟩
  rw [zeros]
  constructor
  · intro path
    let D := fun a : ℤ => member R e m a.toNat
    have base (a : ℕ) : Seen u v (test P) D (mark u a) ↔ member R e m a := by
      have eq : D (A (mark u a)) = member R e m a := by
        change member R e m (a:ℤ).toNat = _
        rw [Int.toNat_natCast]
      constructor
      · rintro ⟨_,⟨_,d,_⟩|⟨s₁,_,_⟩⟩
        · exact eq.mp d
        · change (0 : ℤ) = 1 at s₁
          omega
      · intro d
        exact ⟨good a,.inl ⟨rfl,eq.mpr d,.stay (ends a 0).1⟩⟩
    have cert (a b : ℤ) (p : Chain (fun z => test P a b z = 0) u v) : D a ↔ D b :=
      invariant he row m ((h a b).mp p).2.2
    have hu := (base _).mpr (show member R e m (slot e m) from ⟨m,rfl,he.refl _⟩)
    have hv := (follow_path u v _ D cert path).mp hu
    obtain ⟨j,hj,hrj⟩ := (base _).mp hv
    obtain ⟨hf,hn⟩ := slot_eq hj
    exact ⟨hf.symm,hn.symm ▸ hrj⟩
  · rintro ⟨rfl,hR⟩
    exact (link _ _ ((row m n).mpr hR)).join (link _ _ ((row n n).mpr (he.refl n))).rev

end

end ManinBilinear.CubicComponents
