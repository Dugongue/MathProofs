import Packed01
import Packed02
import Packed03
import Packed04
import Packed05
import Packed06
import Packed07
import Packed08
import Packed09
import Packed10

set_option maxRecDepth 20000
set_option maxHeartbeats 0

namespace CoreTileLean

private theorem checkedAppend {a b : List ConflictGroup}
    (h : a.all ConflictGroup.fast = true) (k : b.all ConflictGroup.fast = true) :
    (a ++ b).all ConflictGroup.fast = true := by
  simp only [List.all_append,h,k,Bool.and_self]

def allGroups : List ConflictGroup := data1 ++ (data2 ++ (data3 ++ (data4 ++ (data5 ++ (data6 ++ (data7 ++ (data8 ++ (data9 ++ (data10 ++ (data11 ++ (data12 ++ (data13 ++ (data14 ++ (data15 ++ (data16 ++ (data17 ++ (data18 ++ (data19 ++ (data20 ++ (data21 ++ (data22 ++ (data23 ++ (data24 ++ (data25 ++ (data26 ++ (data27 ++ (data28 ++ (data29 ++ (data30 ++ (data31 ++ (data32 ++ (data33 ++ (data34 ++ (data35 ++ (data36 ++ (data37 ++ (data38 ++ (data39 ++ (data40 ++ (data41 ++ (data42 ++ (data43 ++ (data44 ++ (data45 ++ (data46 ++ (data47 ++ (data48 ++ (data49))))))))))))))))))))))))))))))))))))))))))))))))

theorem allGroups_checked : allGroups.all ConflictGroup.fast = true :=
  checkedAppend data1Pass (checkedAppend data2Pass (checkedAppend data3Pass (checkedAppend data4Pass (checkedAppend data5Pass (checkedAppend data6Pass (checkedAppend data7Pass (checkedAppend data8Pass (checkedAppend data9Pass (checkedAppend data10Pass (checkedAppend data11Pass (checkedAppend data12Pass (checkedAppend data13Pass (checkedAppend data14Pass (checkedAppend data15Pass (checkedAppend data16Pass (checkedAppend data17Pass (checkedAppend data18Pass (checkedAppend data19Pass (checkedAppend data20Pass (checkedAppend data21Pass (checkedAppend data22Pass (checkedAppend data23Pass (checkedAppend data24Pass (checkedAppend data25Pass (checkedAppend data26Pass (checkedAppend data27Pass (checkedAppend data28Pass (checkedAppend data29Pass (checkedAppend data30Pass (checkedAppend data31Pass (checkedAppend data32Pass (checkedAppend data33Pass (checkedAppend data34Pass (checkedAppend data35Pass (checkedAppend data36Pass (checkedAppend data37Pass (checkedAppend data38Pass (checkedAppend data39Pass (checkedAppend data40Pass (checkedAppend data41Pass (checkedAppend data42Pass (checkedAppend data43Pass (checkedAppend data44Pass (checkedAppend data45Pass (checkedAppend data46Pass (checkedAppend data47Pass (checkedAppend data48Pass (data49Pass))))))))))))))))))))))))))))))))))))))))))))))))

theorem no_retained_route {C H : Vertex → Bool} {g : ConflictGroup} (hg : g ∈ allGroups)
    {p : Array Vertex} (hp : p ∈ g.routes) (geom : Geometry C H g.ctx)
    (route : RouteHypotheses C p) : False :=
  ConflictGroup.fast_sound (List.all_eq_true.mp allGroups_checked g hg) hp geom route

#print axioms no_retained_route

end CoreTileLean
