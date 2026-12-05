import LeanVerify.Transitions
namespace LeanVerify
def leslie_lamport_aiCurvePrice (supply : Nat) : Nat :=
  leslie_lamport_aiInitialPrice + leslie_lamport_aiSlope * supply
end LeanVerify
