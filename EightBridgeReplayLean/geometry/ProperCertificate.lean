import WitnessBase

open scoped symmDiff
open Relation

namespace ObstructionNine
namespace ProperCertificate

def support : List Nat :=
  [4, 11, 59, 91, 107, 115, 121, 122, 127, 155, 171, 179, 185, 186, 191, 203,
   211, 217, 218, 223, 227, 233, 234, 239, 241, 242, 244, 247, 248, 251, 253, 254,
   276, 292, 324, 372, 388, 436, 468, 484, 496, 499, 501, 502, 505, 506, 508, 511]

def bits (m : Nat) : Nat :=
  Bool.toNat (m.testBit 0) + Bool.toNat (m.testBit 1) + Bool.toNat (m.testBit 2) +
  Bool.toNat (m.testBit 3) + Bool.toNat (m.testBit 4) + Bool.toNat (m.testBit 5) +
  Bool.toNat (m.testBit 6) + Bool.toNat (m.testBit 7) + Bool.toNat (m.testBit 8)

def flip (p : Nat) (i : Axis) : Nat := p ^^^ (2 ^ i.val)
def diagonal (p q : Nat) : Nat := p ^^^ q
def coords : List Axis := List.finRange 9

structure Cut where
  source : Nat
  target : Nat
  fixed : Axis
  part : Nat

def onSide (c : Cut) (p : Nat) : Bool := c.part.testBit p
def onFacet (c : Cut) (p : Nat) : Bool := p.testBit c.fixed.val == c.source.testBit c.fixed.val

def valid (c : Cut) : Bool :=
  onSide c c.source && !onSide c c.target &&
    support.all (fun x => support.all (fun y =>
      !(onSide c x && onFacet c x && onFacet c y && (bits (diagonal x y) == 2)) ||
        onSide c y))

def containsCut (cuts : List Cut) (p q : Nat) (k : Axis) : Bool :=
  cuts.any (fun c => c.source == p && c.target == q && c.fixed == k)

def helper (supportMask p q : Nat) (i j k : Axis) : Bool :=
  supportMask.testBit (flip (flip p i) k) && supportMask.testBit (flip (flip q j) k)

def classifies (cuts : List Cut) (supportMask p q : Nat) (i j : Axis) : Bool :=
  (coords.any (fun k => (diagonal p q).testBit k.val && helper supportMask p q i j k)) ||
  (coords.any (fun k => helper supportMask p q i j k && containsCut cuts p q k)) ||
  (coords.all (fun k => (diagonal p q).testBit k.val || containsCut cuts p q k))

def pairCheck (cuts : List Cut) (supportMask p q : Nat) : Bool :=
  if bits (diagonal p q) == 4 then
    let dirs := coords.filter (fun k => (diagonal p q).testBit k.val)
    dirs.all (fun i => dirs.all (fun j => i == j || classifies cuts supportMask p q i j))
  else true

theorem row_mem (m : Nat) (i : Axis) : i ∈ row m ↔ m.testBit i.val = true := by
  simp [row]

theorem row_xor (m n : Nat) : row (m ^^^ n) = row m ∆ row n := by
  ext i
  simp only [row_mem, Nat.testBit_xor, Finset.mem_symmDiff]
  cases m.testBit i.val <;> cases n.testBit i.val <;> decide

theorem row_power (i : Axis) : row (2 ^ i.val) = {i} := by
  ext j
  rw [row_mem, Nat.testBit_two_pow, decide_eq_true_eq, Finset.mem_singleton]
  exact ⟨fun h => Fin.ext h.symm, fun h => congrArg Fin.val h.symm⟩

theorem row_flip (p : Nat) (i : Axis) : row (flip p i) = row p ∆ {i} := by
  rw [flip, row_xor, row_power]

theorem support_bound : support.all (fun m => decide (m < 512)) = true := by decide

theorem lt_of_support {m : Nat} (hm : m ∈ support) : m < 512 :=
  of_decide_eq_true (List.all_eq_true.mp support_bound m hm)

theorem flip_bound {m : Nat} (hm : m < 512) (i : Axis) : flip m i < 512 := by
  exact Nat.xor_lt_two_pow (n := 9) hm (Nat.pow_lt_pow_right (by decide) i.isLt)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem bits_card_finite : ∀ m : Fin 512, bits m.val = (row m.val).card := by decide

theorem bits_dist {m n : Nat} (hm : m < 512) (hn : n < 512) :
    bits (diagonal m n) = (row m ∆ row n).card := by
  have h : m ^^^ n < 512 := Nat.xor_lt_two_pow (n := 9) hm hn
  rw [← row_xor]
  exact bits_card_finite ⟨m ^^^ n, h⟩

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem support_exact : ∀ x : Row, red x ↔ x ∈ support.map row := by decide

theorem support_row {x : Row} (hx : red x) : ∃ m ∈ support, row m = x :=
  List.mem_map.mp ((support_exact x).mp hx)

theorem row_support {m : Nat} (hm : m ∈ support) : red (row m) :=
  (support_exact _).mpr (List.mem_map.mpr ⟨m,hm,rfl⟩)

theorem bit_eq_of_onFace {a s x y : Row} (hx : CoverFaces.OnFace a s x)
    (hy : CoverFaces.OnFace a s y) {m n : Nat} (hx' : x = row m) (hy' : y = row n)
    {k : Axis} (hk : k ∉ s) : m.testBit k.val = n.testBit k.val := by
  have hz : k ∉ x ∆ y := fun h => hk (CoverFaces.face_pair hx hy h)
  rw [hx',hy',← row_xor,row_mem,Nat.testBit_xor] at hz
  cases hm : m.testBit k.val <;> cases hn : n.testBit k.val <;> simp_all

end ProperCertificate
end ObstructionNine
