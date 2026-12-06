import LeanVerify.Transitions
namespace LeanVerify
def thales_of_miletus_aiCurvePrice (supply : Nat) : Nat :=
  thales_of_miletus_aiInitialPrice + thales_of_miletus_aiSlope * supply
end LeanVerify
