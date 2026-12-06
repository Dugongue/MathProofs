import TileEnumerationGlue

namespace CoreTileLean.Enumeration

abbrev Frontier := Array (List Prefix)

def prefixBucket (s : Prefix) : Nat :=
  (encode s.left % 1009 + 3*(encode s.right % 1009) + s.used.toNat) % 1009

def indexedKnown (f : Frontier) (s : Prefix) : Bool :=
  known (f[prefixBucket s]?.getD []) s

def checkFrontier (c : Context) (t : Catalog) (f : Frontier) : Bool :=
  f.toList.all (fun nodes => nodes.all (check c (lookup t) 46))

theorem frontierAppend {c t} {a b : Frontier}
    (ha : checkFrontier c t a = true) (hb : checkFrontier c t b = true) :
    checkFrontier c t (a ++ b) = true := by
  unfold checkFrontier at *
  rw [Array.toList_append,List.all_append,ha,hb]
  rfl

theorem verify_indexed_cut {c t f}
    (upper : top c (lookup t) (indexedKnown f) 6 (firstState c) = true)
    (lower : checkFrontier c t f = true) :
    check c (lookup t) 52 (firstState c) = true := by
  apply glue _ upper
  intro s hs
  unfold indexedKnown at hs
  cases entry : f[prefixBucket s]? with
  | none => simp [entry,known] at hs
  | some xs =>
    have has : xs ∈ f.toList := by simpa using Array.mem_of_getElem? entry
    have member : s ∈ xs := by
      apply known_sound
      simpa [entry] using hs
    exact List.all_eq_true.mp (List.all_eq_true.mp lower xs has) s member

end CoreTileLean.Enumeration
