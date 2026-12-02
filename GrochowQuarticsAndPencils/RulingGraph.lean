import Init

namespace QuarticRulings

def matching (ab ac ad bc bd cd : Bool) : Bool :=
  (ab && cd && !(ac || ad || bc || bd)) ||
  (ac && bd && !(ab || ad || bc || cd)) ||
  (ad && bc && !(ab || ac || bd || cd))

def covers (ab ac ad bc bd cd : Bool) : Bool :=
  (ab || ac || ad) && (ab || bc || bd) &&
  (ac || bc || cd) && (ad || bd || cd)

def compatible (a b c d ab ac ad bc bd cd : Bool) : Bool :=
  (!ab || a == b) && (!ac || a == c) && (!ad || a == d) &&
  (!bc || b == c) && (!bd || b == d) && (!cd || c == d)

set_option maxRecDepth 16384 in
set_option maxHeartbeats 3000000 in
theorem mixed_rulings_matching :
    ∀ a b c d ab ac ad bc bd cd : Bool,
    covers ab ac ad bc bd cd = true →
    compatible a b c d ab ac ad bc bd cd = true →
    (a == b && a == c && a == d) = false →
    matching ab ac ad bc bd cd = true := by
  decide

end QuarticRulings
