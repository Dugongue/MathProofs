import TileFast

set_option maxRecDepth 20000
set_option maxHeartbeats 0

namespace CoreTileLean

def decodePath (code : Nat) : Array Vertex :=
  let rec go (fuel n : Nat) : List Vertex :=
    match fuel with
    | 0 => []
    | k + 1 => if n ≤ 1 then [] else BitVec.ofNat 8 n :: go k (n / 256)
  (go 53 code).toArray

def ConflictGroup.packed (c : Context) (ss : List TemplateStep) (p : List Nat) : ConflictGroup :=
  ⟨c, ss, p.map decodePath⟩


end CoreTileLean
