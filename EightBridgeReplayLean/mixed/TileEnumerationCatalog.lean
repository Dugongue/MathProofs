import TileEnumerationSound
import TilePackedAssemble

namespace CoreTileLean
namespace Enumeration

def encode : List Vertex → Nat
  | [] => 1
  | x :: p => x.toNat + 256 * encode p

theorem encode_pos (p : List Vertex) : 0 < encode p := by
  induction p with
  | nil => decide
  | cons x p hp =>
    change 0 < x.toNat + 256 * encode p
    omega

theorem encode_injective {p q : List Vertex} (eq : encode p = encode q) : p = q := by
  induction p generalizing q with
  | nil =>
    cases q with
    | nil => rfl
    | cons y q =>
      have h := encode_pos q
      change 1 = y.toNat + 256 * encode q at eq
      omega
  | cons x p ih =>
    cases q with
    | nil =>
      have h := encode_pos p
      change x.toNat + 256 * encode p = 1 at eq
      omega
    | cons y q =>
      have hx := x.isLt
      have hy := y.isLt
      change x.toNat + 256 * encode p = y.toNat + 256 * encode q at eq
      have hxy : x = y := BitVec.toNat_inj.mp (by omega)
      have htail : p = q := ih (by omega)
      simp [hxy,htail]

structure Entry where
  code : Nat
  batch : Nat
  group : Nat
  offset : Nat
  deriving Inhabited

def batches : Array (List ConflictGroup) := #[
  data1,data2,data3,data4,data5,data6,data7,data8,data9,data10,
  data11,data12,data13,data14,data15,data16,data17,data18,data19,data20,
  data21,data22,data23,data24,data25,data26,data27,data28,data29,data30,
  data31,data32,data33,data34,data35,data36,data37,data38,data39,data40,
  data41,data42,data43,data44,data45,data46,data47,data48,data49]

theorem batches_flatten : batches.toList.flatten = allGroups := by rfl

def contextEqual (x y : Context) : Bool :=
  x.type == y.type && x.e == y.e && x.f == y.f

theorem contextEqual_sound {x y : Context} (e : contextEqual x y = true) : x = y := by
  cases x
  cases y
  simp only [contextEqual,Bool.and_eq_true_iff,beq_iff_eq] at e
  obtain ⟨⟨rfl,rfl⟩,rfl⟩ := e
  rfl

def validEntry (c : Context) (e : Entry) : Bool :=
  match batches[e.batch]? with
  | none => false
  | some b => match b[e.group]? with
    | none => false
    | some g => match g.routes[e.offset]? with
      | none => false
      | some p => contextEqual g.ctx c && encode p.toList == e.code

theorem validEntry_sound {c e} (valid : validEntry c e = true) :
    ∃ g, g ∈ allGroups ∧ g.ctx = c ∧ ∃ p ∈ g.routes, encode p.toList = e.code := by
  unfold validEntry at valid
  cases hb : batches[e.batch]? with
  | none => simp [hb] at valid
  | some b =>
    cases hg : b[e.group]? with
    | none => simp [hb,hg] at valid
    | some g =>
      cases hp : g.routes[e.offset]? with
      | none => simp [hb,hg,hp] at valid
      | some p =>
        simp only [hb,hg,hp,Bool.and_eq_true_iff,beq_iff_eq] at valid
        have bm : b ∈ batches.toList := by simpa using Array.mem_of_getElem? hb
        have gm : g ∈ allGroups := by
          rw [← batches_flatten]
          exact List.mem_flatten.mpr ⟨b,bm,List.mem_of_getElem? hg⟩
        exact ⟨g,gm,contextEqual_sound valid.1,p,List.mem_of_getElem? hp,valid.2⟩

abbrev Catalog := Array (List Entry)

def bucket (code : Nat) : Nat := code % 1009

def lookup (t : Catalog) (p : List Vertex) : Bool :=
  let code := encode p
  (t[bucket code]?.getD []).any (fun e => e.code == code)

def validCatalog (c : Context) (t : Catalog) : Bool :=
  t.toList.all (fun es => es.all (validEntry c))

theorem lookup_sound {c t} (valid : validCatalog c t = true) {p}
    (hit : lookup t p = true) :
    ∃ g, g ∈ allGroups ∧ g.ctx = c ∧ p.toArray ∈ g.routes := by
  unfold lookup at hit
  cases bucketHit : t[bucket (encode p)]? with
  | none => simp [bucketHit] at hit
  | some es =>
    simp only [bucketHit,Option.getD_some] at hit
    obtain ⟨e,em,code⟩ := List.any_eq_true.mp hit
    have esm : es ∈ t.toList := by simpa using Array.mem_of_getElem? bucketHit
    have ev := List.all_eq_true.mp (List.all_eq_true.mp valid es esm) e em
    obtain ⟨g,gm,ctx,a,am,eq⟩ := validEntry_sound ev
    have h : a.toList = p := encode_injective (eq.trans (beq_iff_eq.mp code))
    exact ⟨g,gm,ctx,by simpa [← h] using am⟩

theorem no_admissible_route {c t p} {C H : Vertex → Bool}
    (valid : validCatalog c t = true)
    (exhausted : check c (lookup t) 52 (firstState c) = true)
    (laws : PathLaws c p)
    (geometry : Geometry C H c)
    (route : RouteHypotheses C p.toArray) : False := by
  obtain ⟨g,gm,ctx,hp⟩ := lookup_sound valid (search_complete laws exhausted)
  exact no_retained_route gm hp (ctx ▸ geometry) route

end Enumeration
end CoreTileLean
