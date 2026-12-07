import LeanVerify.Correctness
namespace LeanVerify
def peru_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (peru_sovereign_aiExecute peru_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : peru_sovereign_aiExecute peru_sovereign_aiInitNode 101 5 false = none := by decide
example : peru_sovereign_aiExecute { peru_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
