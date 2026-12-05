import LeanVerify.Transitions
namespace LeanVerify
def gerty_cori_aiCurvePrice (supply : Nat) : Nat :=
  gerty_cori_aiInitialPrice + gerty_cori_aiSlope * supply
end LeanVerify
