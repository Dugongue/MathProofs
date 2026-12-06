import ShortTrace
import RouteTransfer

open scoped symmDiff

namespace EightGeometry

private theorem high_mask_index {a : Vertex} (ha : CoreTileLean.high.contains a = true) :
    ∃ d : Axis, 4 ≤ d.val ∧ a = BitVec.ofNat 8 (2 ^ d.val) := by
  have hm : a ∈ ([16, 32, 64, 128] : List Vertex) := List.contains_iff_mem.mp ha
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hm
  rcases hm with h | h | h | h <;> subst a
  · exact ⟨4, by decide, by decide⟩
  · exact ⟨5, by decide, by decide⟩
  · exact ⟨6, by decide, by decide⟩
  · exact ⟨7, by decide, by decide⟩

private theorem low_pair (i j : Fin 4) (ne : i ≠ j) :
    ∃ c d : Fin 4, c ≠ d ∧ rightPort j =
      flip (flip (leftPort i) (lowAxis c)) (lowAxis d) := by
  have check : ∀ i j : Fin 4, i ≠ j → ∃ c d : Fin 4, c ≠ d ∧ rightPort j =
      flip (flip (leftPort i) (lowAxis c)) (lowAxis d) := by decide
  exact check i j ne

theorem offmatching_no_helper {G : Vertex → Prop} (square : SquareRule G)
    (active : AllActive G 0) (core : CoreLabel G) {i j : Fin 4} (ne : i ≠ j)
    (bad : Bad G (CubeModel.Short G) (leftPort i) (rightPort j))
    {e : Axis} (high : 4 ≤ e.val) (pu : G (flip (leftPort i) e))
    (pv : G (flip (rightPort j) e)) : False := by
  obtain ⟨a, b, ab, two⟩ := low_pair i j ne
  have ab' : (lowAxis a) ≠ (lowAxis b) := by
    intro h
    have val := congrArg (fun i : Axis => i.val) h
    change a.val = b.val at val
    exact ab (Fin.ext val)
  have diff : CubeModel.row (leftPort i) ∆ CubeModel.row (rightPort j) =
      {lowAxis a, lowAxis b} := by
    rw [two]
    change CubeModel.row (leftPort i) ∆
      CubeModel.row (CubeModel.flip (CubeModel.flip (leftPort i) (lowAxis a)) (lowAxis b)) = _
    rw [CubeModel.row_flip, CubeModel.row_flip]
    exact EightBridge.flip_flip_diff _ ab'
  have dist : CubeModel.dist (leftPort i) (rightPort j) = 2 := by
    unfold CubeModel.dist
    rw [diff, Finset.card_pair ab']
  have hn : ¬ G (flip (leftPort i) (lowAxis a)) := by
    intro hx
    apply bad.2.2
    exact short_of_tooShort dist (tooShort_of_shape ab' diff (core.left i).1
      (core.right j).1 (.inl hx))
  have hole : Hole G 0 (flip (leftPort i) (lowAxis a)) :=
    ⟨fun h => hn h.1, leftPort i, core.left i, ⟨lowAxis a, rfl⟩⟩
  have middle : G (flip (flip (leftPort i) e) (lowAxis a)) := by
    rw [flip_comm]
    exact hole_is_isolated square active hole e
  have ha : e ≠ lowAxis a := by
    intro h
    have val := congrArg Fin.val h
    change e.val = a.val at val
    have bound := a.isLt
    omega
  have hb : e ≠ lowAxis b := by
    intro h
    have val := congrArg Fin.val h
    change e.val = b.val at val
    have bound := b.isLt
    omega
  exact bad.2.2 (short_of_tooShort dist (tooShort_of_shape ab' diff
    (core.left i).1 (core.right j).1 (.inr (.inr ⟨e, ha, hb, pu, pv, .inl middle⟩))))

/-- Supplies the tile checker's no-common-shift condition from the core. -/
theorem noShift_of_core {G : Vertex → Prop} {C : Vertex → Bool} (square : SquareRule G)
    (active : AllActive G 0) (core : CoreLabel G) (chosen : ∀ x, C x = true → G x)
    (bad : ∀ i j, i ≠ j → Bad G (CubeModel.Short G) (leftPort i) (rightPort j)) :
    ∀ a b k, CoreTileLean.low.contains a = true → CoreTileLean.low.contains b = true →
      a ≠ b → CoreTileLean.high.contains k = true →
      C (CoreTileLean.xor (CoreTileLean.U a) k) = true →
      C (CoreTileLean.xor (CoreTileLean.V b) k) = false := by
  intro a b k ha hb ne hk pos
  obtain ⟨i, ai⟩ := low_mask_index ha
  obtain ⟨j, bj⟩ := low_mask_index hb
  obtain ⟨e, large, ke⟩ := high_mask_index hk
  have diff : i ≠ j := by
    intro h
    subst j
    apply ne
    exact ai.trans bj.symm
  have pl : C (flip (leftPort i) e) = true := by
    unfold CoreTileLean.xor CoreTileLean.U CoreTileLean.P at pos
    rw [ai, ke] at pos
    exact pos
  have out : C (flip (rightPort j) e) = false := by
    cases h : C (flip (rightPort j) e)
    · rfl
    · exact (offmatching_no_helper square active core diff (bad i j diff) large
        (chosen _ pl) (chosen _ h)).elim
  rw [bj, ke]
  unfold CoreTileLean.xor CoreTileLean.V CoreTileLean.Q
  exact out

end EightGeometry
