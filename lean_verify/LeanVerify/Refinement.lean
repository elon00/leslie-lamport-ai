import LeanVerify.Correctness
namespace LeanVerify
def leslie_lamport_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (leslie_lamport_aiDisburse leslie_lamport_aiInitReserve 7 200).isSome = true := by decide
example : leslie_lamport_aiDisburse leslie_lamport_aiInitReserve 9 200 = none := by decide
example : leslie_lamport_aiDisburse leslie_lamport_aiInitReserve 7 600 = none := by decide
end LeanVerify
