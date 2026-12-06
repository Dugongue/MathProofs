import Mathlib.Tactic.NormNum

namespace HighGirthCompilation

structure Transfer (R : Type*) where
  zz : R
  zo : R
  oz : R
  oo : R

def Transfer.comp {R : Type*} [CommRing R] (a b : Transfer R) : Transfer R :=
  ⟨a.zz * b.zz + a.zo * b.oz, a.zz * b.zo + a.zo * b.oo,
    a.oz * b.zz + a.oo * b.oz, a.oz * b.zo + a.oo * b.oo⟩

def hardCore (R : Type*) [CommRing R] : Transfer R := ⟨1, 1, 1, 0⟩
def activity (R : Type*) [CommRing R] (w : R) : Transfer R := ⟨1, 0, 0, w⟩
def identity (R : Type*) [CommRing R] : Transfer R := ⟨1, 0, 0, 1⟩

def pathThree (R : Type*) [CommRing R] : Transfer R :=
  ((((hardCore R).comp (activity R (-1))).comp (hardCore R)).comp
    (activity R (-1))).comp (hardCore R)

theorem pathThree_entries (R : Type*) [CommRing R] :
    pathThree R = ⟨-1, 0, 0, 1⟩ := by
  norm_num [pathThree, hardCore, activity, Transfer.comp]

theorem pathFour_exclusion (R : Type*) [CommRing R] :
    ((pathThree R).comp (activity R (-1))).comp (hardCore R) =
      ⟨-1, -1, -1, 0⟩ := by
  rw [pathThree_entries]
  norm_num [hardCore, activity, Transfer.comp]

theorem pathSix_equality (R : Type*) [CommRing R] :
    (pathThree R).comp (pathThree R) = identity R := by
  rw [pathThree_entries]
  norm_num [identity, Transfer.comp]

theorem identity_comp {R : Type*} [CommRing R] (t : Transfer R) :
    (identity R).comp t = t := by
  cases t
  simp [identity, Transfer.comp]

theorem monitor_cancellation (R : Type*) [CommRing R] :
    (1 : R) + (-1) = 0 := by norm_num

#print axioms pathThree_entries
#print axioms pathFour_exclusion
#print axioms pathSix_equality
#print axioms identity_comp
#print axioms monitor_cancellation

end HighGirthCompilation
