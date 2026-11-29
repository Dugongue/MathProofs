import Mathlib.Computability.PartrecCode

namespace UniformTarget

abbrev Complex := List (List Nat)
abbrev VertexMap := List (Nat × Nat)
abbrev Instance := Complex × Complex × VertexMap

def decodeInstance (n : Nat) : Option Instance :=
  Encodable.decode n

def vertices (X : Complex) : List Nat :=
  X.flatten.eraseDups

def subsetB (x y : List Nat) : Bool :=
  x.all y.contains

def increasing : List Nat → Bool
  | x :: y :: tail => decide (x < y) && increasing (y :: tail)
  | _ => true

/-- An ordered facet list has distinct nonempty increasing facets, with no
    facet properly contained in another. The empty complex has no facets. -/
def validComplexB (X : Complex) : Bool :=
  (X.eraseDups.length == X.length) &&
    X.all (fun face =>
      !face.isEmpty && increasing face &&
        X.all (fun other => (face == other) || !subsetB face other))

def ValidComplex (X : Complex) : Prop :=
  validComplexB X = true

/-- Membership as a simplex ignores the order of the listed vertices. -/
def simplexB (X : Complex) (face : List Nat) : Bool :=
  face.isEmpty || X.any (subsetB face)

def subcomplexB (A X : Complex) : Bool :=
  A.all (simplexB X)

def lookup (f : VertexMap) (x : Nat) : Option Nat :=
  (f.find? (fun xy => xy.1 == x)).map Prod.snd

def image (f : VertexMap) (face : List Nat) : List Nat :=
  face.filterMap (lookup f)

def validMapB (X Y : Complex) (f : VertexMap) : Bool :=
  let domain := f.map Prod.fst
  let source := vertices X
  let target := vertices Y
  (domain.eraseDups.length == domain.length) &&
    subsetB domain source && subsetB source domain &&
    f.all (fun xy => target.contains xy.2) &&
    X.all (fun face => simplexB Y (image f face))

def ValidMap (X Y : Complex) (f : VertexMap) : Prop :=
  validMapB X Y f = true

def validInstanceB (Y : Complex) (i : Instance) : Bool :=
  let (X, A, f) := i
  validComplexB Y && validComplexB X && validComplexB A &&
    subcomplexB A X && validMapB A Y f

def ValidInstance (Y : Complex) (i : Instance) : Prop :=
  validInstanceB Y i = true

/-- Adjacency in the contiguity graph of simplicial maps. -/
def adjacentB (X Y : Complex) (f g : VertexMap) : Bool :=
  validMapB X Y f && validMapB X Y g &&
    X.all (fun face => simplexB Y (image f face ++ image g face))

def Adjacent (X Y : Complex) (f g : VertexMap) : Prop :=
  adjacentB X Y f g = true

inductive Contiguous (X Y : Complex) : VertexMap → VertexMap → Prop where
  | refl {f} : ValidMap X Y f → Contiguous X Y f f
  | step {f g h} :
      Adjacent X Y f g → Contiguous X Y g h → Contiguous X Y f h

/-- Descending full flags, with each face named by its canonical list encoding. -/
def flags : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | fuel + 1, face =>
      face.flatMap (fun x =>
        (flags fuel (face.erase x)).map (fun flag => Encodable.encode face :: flag))

/-- The barycentric subdivision uses global face codes, so subdivisions of
    subcomplexes inherit the same vertex names as the ambient subdivision. -/
def sd (X : Complex) : Complex :=
  let chains := X.flatMap (fun face =>
    (flags face.length face).map (fun flag => flag.mergeSort (fun x y => decide (x ≤ y))))
  chains.eraseDups

def sdIter (X : Complex) : Nat → Complex
  | 0 => X
  | n + 1 => sd (sdIter X n)

def identityMap (X : Complex) : VertexMap :=
  (vertices X).map (fun x => (x, x))

def lastVertex (x : Nat) : Option Nat :=
  (Encodable.decode (α := List Nat) x).bind List.getLast?

def lastVertexMap (X : Complex) : VertexMap :=
  (vertices (sd X)).filterMap (fun x => (lastVertex x).map (fun y => (x, y)))

/-- Compose by applying f first, then g. -/
def composeMap (f g : VertexMap) : VertexMap :=
  f.filterMap (fun xy => (lookup g xy.2).map (fun z => (xy.1, z)))

def lastVertexIter (X : Complex) : Nat → VertexMap
  | 0 => identityMap X
  | n + 1 => composeMap (lastVertexMap (sdIter X n)) (lastVertexIter X n)

def restrictMap (A : Complex) (f : VertexMap) : VertexMap :=
  f.filter (fun xy => (vertices A).contains xy.1)

def BoundaryContiguous (A Y : Complex) (f g : VertexMap) (k : Nat) : Prop :=
  Contiguous (sdIter A k) Y (restrictMap (sdIter A k) g)
    (composeMap (lastVertexIter A k) f)

/-- An extension witness is a simplicial map on a subdivision with boundary
    restriction in the contiguity component of the prescribed boundary map. -/
def Ext (Y : Complex) (i : Instance) : Prop :=
  let (X, A, f) := i
  ValidInstance Y i ∧
    ∃ (k : Nat) (g : VertexMap),
      ValidMap (sdIter X k) Y g ∧ BoundaryContiguous A Y f g k

def DiagonalHalts (n : Nat) : Prop :=
  ∃ fuel out, Nat.Partrec.Code.evaln fuel (Nat.Partrec.Code.ofNatCode n) n = some out

/-- Code e halts on every valid input, with 1 exactly for extension and 0
    exactly for failure of extension. -/
def GoodSolver (Y : Complex) (e : Nat) : Prop :=
  ValidComplex Y ∧
    ∀ (n : Nat) (i : Instance), decodeInstance n = some i → ValidInstance Y i →
      ∃ fuel out,
        Nat.Partrec.Code.evaln fuel (Nat.Partrec.Code.ofNatCode e) n = some out ∧
          ((out = 1 ∧ Ext Y i) ∨ (out = 0 ∧ ¬Ext Y i))

/-- Code e is a total reduction from diagonal halting to valid extension
    instances over Y. -/
def GoodReduction (Y : Complex) (e : Nat) : Prop :=
  ValidComplex Y ∧
    ∀ n, ∃ (fuel out : Nat) (i : Instance),
      Nat.Partrec.Code.evaln fuel (Nat.Partrec.Code.ofNatCode e) n = some out ∧
        decodeInstance out = some i ∧ ValidInstance Y i ∧ (DiagonalHalts n ↔ Ext Y i)

end UniformTarget
