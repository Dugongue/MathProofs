import TileConstraints

namespace CoreTileLean
local infixl:65 " +^ " => xor

def OnFour (x a b e f z : Vertex) : Prop :=
  ∃ i j k l : Bool,
    z = x +^ (if i then a else 0) +^ (if j then b else 0) +^
      (if k then e else 0) +^ (if l then f else 0)

/-- A connected diagonal in a proper four-face has a direct midpoint or a
common helper in that face. -/
def ProperFour (C : Vertex → Bool) : Prop :=
  ∀ x a b e f, goodAxes a b e f = true →
    let y := x +^ a +^ b
    C x = true → C y = true →
    ∀ m, chain x m y = true → m.all C = true →
      (∀ t ∈ m, OnFour x a b e f t) →
      C (x +^ a) = true ∨ C (x +^ b) = true ∨
      (C (x +^ e) = true ∧ C (y +^ e) = true) ∨
      (C (x +^ f) = true ∧ C (y +^ f) = true)

private theorem adj_of_xor {x y d : Vertex} (eq : x +^ y = d)
    (axis : axes.contains d = true) : adj x y = true := by
  simpa [adj,eq] using axis

private theorem two_xors (a b : Bool) : (a ^^ (a ^^ b)) = b := by
  cases a <;> cases b <;> rfl

macro "xor_simp" : tactic =>
  `(tactic| (unfold xor; ext i; simp only [BitVec.getElem_xor, Bool.xor_assoc,
    Bool.xor_left_comm, Bool.xor_comm, Bool.xor_self, Bool.xor_false, Bool.false_xor, two_xors]))

private theorem chosen_of_hole {C H : Vertex → Bool}
    (outer : ∀ x y, adj x y = true → C x = false → C y = true → H x = true)
    (independent : ∀ x y, adj x y = true → H x = true → H y = false)
    {x y z : Vertex} (xy : adj x y = true) (xz : adj x z = true)
    (cy : C y = true) (hz : H z = true) : C x = true := by
  cases hx : C x with
  | true => rfl
  | false =>
    have hfalse := independent x z xz (outer x y xy hx cy)
    simp_all

private theorem clause_of_neg_false {C H : Vertex → Bool} {x : Vertex} {l : List Lit}
    (bad : ¬ TrueClause (labeling C H) l) (m : cn x ∈ l) : C x = true := by
  cases hx : C x with
  | true => rfl
  | false => exact (bad ⟨cn x,m,true_cn.mpr hx⟩).elim

private theorem clause_of_pos_false {C H : Vertex → Bool} {x : Vertex} {l : List Lit}
    (bad : ¬ TrueClause (labeling C H) l) (m : cp x ∈ l) : C x = false := by
  cases hx : C x with
  | false => rfl
  | true => exact (bad ⟨cp x,m,true_cp.mpr hx⟩).elim

/-- The certificate's nine-literal rule follows from the proper-face bridge
condition and independence of the outer boundary. -/
theorem four_sound {C H : Vertex → Bool}
    (outer : ∀ x y, adj x y = true → C x = false → C y = true → H x = true)
    (independent : ∀ x y, adj x y = true → H x = true → H y = false)
    (proper : ProperFour C)
    (x a b e f : Vertex) (side : Bool) (axesGood : goodAxes a b e f = true) :
    TrueClause (labeling C H) (fourClause x a b e f side) := by
  let y := x +^ a +^ b
  let s := if side then a else b
  let r := if side then b else a
  let z := x +^ s +^ e +^ f
  have yf : y +^ f = x +^ s +^ r +^ f := by
    cases side <;> simp only [s,r,y,Bool.false_eq_true,if_false,if_true] <;> xor_simp
  have ye : y +^ e = x +^ s +^ r +^ e := by
    cases side <;> simp only [s,r,y,Bool.false_eq_true,if_false,if_true] <;> xor_simp
  have hm : ∀ k ∈ [a,b,e,f], axes.contains k = true :=
    List.all_eq_true.mp (Bool.and_eq_true_iff.mp axesGood).1
  have ha := hm a (by simp)
  have hb := hm b (by simp)
  have he := hm e (by simp)
  have hf := hm f (by simp)
  have hs : axes.contains s = true := by
    cases side
    · simpa [s] using hb
    · simpa [s] using ha
  have hr : axes.contains r = true := by
    cases side
    · simpa [r] using ha
    · simpa [r] using hb
  by_contra bad
  have cx : C x = true := clause_of_neg_false bad (by simp [fourClause])
  have cy : C y = true := clause_of_neg_false bad (by simp [fourClause,y])
  have cxe : C (x +^ e) = true := clause_of_neg_false bad (by simp [fourClause])
  have cyf : C (y +^ f) = true := clause_of_neg_false bad (by simp [fourClause,y])
  have cz : C z = true := clause_of_neg_false bad (by simp [fourClause,z,s])
  have cxa : C (x +^ a) = false := clause_of_pos_false bad (by simp [fourClause])
  have cxb : C (x +^ b) = false := clause_of_pos_false bad (by simp [fourClause])
  have cye : C (y +^ e) = false := clause_of_pos_false bad (by simp [fourClause,y])
  have cxf : C (x +^ f) = false := clause_of_pos_false bad (by simp [fourClause])
  have hye : H (y +^ e) = true :=
    outer _ _ (adj_of_xor (by xor_simp) he) cye cy
  have hxf : H (x +^ f) = true :=
    outer _ _ (adj_of_xor (by xor_simp) hf) cxf cx
  have cxse : C (x +^ s +^ e) = true :=
    chosen_of_hole outer independent
      (adj_of_xor (by xor_simp) hs)
      (adj_of_xor (by rw [ye]; xor_simp) hr) cxe hye
  have cxsf : C (x +^ s +^ f) = true :=
    chosen_of_hole outer independent (adj_of_xor (by rw [yf]; xor_simp) hr)
      (adj_of_xor (by xor_simp) hs) cyf hxf
  let m := [x +^ e,x +^ s +^ e,z,x +^ s +^ f,y +^ f]
  have walk : chain x m y = true := by
    have h1 : adj x (x +^ e) = true := adj_of_xor (by xor_simp) he
    have h2 : adj (x +^ e) (x +^ s +^ e) = true := adj_of_xor (by xor_simp) hs
    have h3 : adj (x +^ s +^ e) z = true := adj_of_xor (by dsimp [z]; xor_simp) hf
    have h4 : adj z (x +^ s +^ f) = true := adj_of_xor (by dsimp [z]; xor_simp) he
    have h5 : adj (x +^ s +^ f) (y +^ f) = true := adj_of_xor (by rw [yf]; xor_simp) hr
    have h6 : adj (y +^ f) y = true := adj_of_xor (by xor_simp) hf
    simp [m,chain,h1,h2,h3,h4,h5,h6]
  have walkChosen : m.all C = true := by simp [m,cxe,cxse,cz,cxsf,cyf]
  have inFace : ∀ t ∈ m, OnFour x a b e f t := by
    intro t mt
    simp only [m,List.mem_cons,List.mem_nil_iff,or_false] at mt
    rcases mt with h|h|h|h|h
    · subst t
      exact ⟨false,false,true,false,by simp [xor]⟩
    · subst t
      cases side
      · exact ⟨false,true,true,false,by simp [s,xor]⟩
      · exact ⟨true,false,true,false,by simp [s,xor]⟩
    · subst t
      cases side
      · exact ⟨false,true,true,true,by simp [z,s,xor]⟩
      · exact ⟨true,false,true,true,by simp [z,s,xor]⟩
    · subst t
      cases side
      · exact ⟨false,true,false,true,by simp [s,xor]⟩
      · exact ⟨true,false,false,true,by simp [s,xor]⟩
    · subst t
      exact ⟨true,true,false,true,by simp [y,xor]⟩
  have h := proper x a b e f axesGood cx cy m walk walkChosen inFace
  simp [y,cxa,cxb,cye,cxf] at h

#print axioms four_sound

end CoreTileLean
