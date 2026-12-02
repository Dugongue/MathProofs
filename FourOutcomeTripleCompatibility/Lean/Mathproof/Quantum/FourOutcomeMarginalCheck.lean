import Mathproof.Quantum.FourOutcomeIdentities
namespace FourOutcomeTriple
set_option maxRecDepth 200000
set_option maxHeartbeats 0
theorem marginalChecks_true : marginalChecks = true := by native_decide
#print axioms marginalChecks_true
end FourOutcomeTriple
