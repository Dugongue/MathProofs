import Witsenhausen.BitBudget
import Witsenhausen.FirstControl

/-! Executable smoke checks. The deliberately small grid is for arithmetic
and selection tests only. It does not meet the global approximation bounds. -/
namespace Witsenhausen.Numeric.Examples
open RationalTables

def tiny : Params := ⟨2, 2, 1, 1, 2, 8, 1, 1, 2, 2, 6⟩
def smallStage (_ : ℕ) : Stage := ⟨_, _, _, _, adaptiveData tiny 1 1⟩

#eval let a := solveTables smallStage 2 2 1 1 1
      (a.cost, a.rows, a.firstControl 1 (1/4), a.secondControl 0 6)
#eval ((massEntry 1 (0 : Fin 2) 6), (massEntry 1 (1 : Fin 2) 6))
#eval (Bits.school 8 13 9, Bits.divide 8 117 9, Bits.root 8 144)
end Witsenhausen.Numeric.Examples
