import LeanVerify.Transitions
namespace LeanVerify
def stanley_cohen_aiCurvePrice (supply : Nat) : Nat :=
  stanley_cohen_aiInitialPrice + stanley_cohen_aiSlope * supply
end LeanVerify
