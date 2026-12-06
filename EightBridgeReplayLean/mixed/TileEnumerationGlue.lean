import TileEnumCut

namespace CoreTileLean.Enumeration

theorem catAppend {c} {a b : Catalog} (ha : validCatalog c a = true)
    (hb : validCatalog c b = true) : validCatalog c (a ++ b) = true := by
  unfold validCatalog at *
  rw [Array.toList_append,List.all_append,ha,hb]
  rfl

theorem prefixAppend {f : Prefix → Bool} {a b : List Prefix}
    (ha : a.all f = true) (hb : b.all f = true) : (a ++ b).all f = true := by
  rw [List.all_append,ha,hb]
  rfl

end CoreTileLean.Enumeration
