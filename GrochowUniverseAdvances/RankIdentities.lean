import Mathlib.Tactic.Ring

namespace FourBlockGap

def pfaff {R : Type*} [CommRing R]
    (a12 a13 a14 a23 a24 a34 : R) : R :=
  a12 * a34 - a13 * a24 + a14 * a23

theorem plucker {R : Type*} [CommRing R]
    (x1 x2 x3 x4 y1 y2 y3 y4 : R) :
    pfaff (x1*y2-x2*y1) (x1*y3-x3*y1) (x1*y4-x4*y1)
      (x2*y3-x3*y2) (x2*y4-x4*y2) (x3*y4-x4*y3) = 0 := by
  unfold pfaff
  ring

theorem deformation {R : Type*} [CommRing R]
    (x1 x2 x3 x4 y1 y2 y3 y4 p12 p13 p14 p23 p24 p34 t : R) :
    pfaff (x1*y2-x2*y1+t*p12) (x1*y3-x3*y1+t*p13)
      (x1*y4-x4*y1+t*p14) (x2*y3-x3*y2+t*p23)
      (x2*y4-x4*y2+t*p24) (x3*y4-x4*y3+t*p34) =
    t * ((x1*y2-x2*y1)*p34 + p12*(x3*y4-x4*y3)
      - (x1*y3-x3*y1)*p24 - p13*(x2*y4-x4*y2)
      + (x1*y4-x4*y1)*p23 + p14*(x2*y3-x3*y2))
      + t^2 * pfaff p12 p13 p14 p23 p24 p34 := by
  unfold pfaff
  ring

theorem coefficientCount (m s q kernel : Nat)
    (hkernel : 2*kernel ≤ 3*s) (hspan : 6*m ≤ kernel + q) :
    4*m ≤ s + q := by
  omega

#print axioms plucker
#print axioms deformation
#print axioms coefficientCount

end FourBlockGap
