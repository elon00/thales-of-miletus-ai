import LeanVerify.Correctness
namespace LeanVerify
def thales_of_miletus_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (thales_of_miletus_aiDisburse thales_of_miletus_aiInitReserve 7 200).isSome = true := by decide
example : thales_of_miletus_aiDisburse thales_of_miletus_aiInitReserve 9 200 = none := by decide
example : thales_of_miletus_aiDisburse thales_of_miletus_aiInitReserve 7 600 = none := by decide
end LeanVerify
