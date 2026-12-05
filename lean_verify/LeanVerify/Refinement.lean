import LeanVerify.Correctness
namespace LeanVerify
def gerty_cori_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (gerty_cori_aiDisburse gerty_cori_aiInitReserve 7 200).isSome = true := by decide
example : gerty_cori_aiDisburse gerty_cori_aiInitReserve 9 200 = none := by decide
example : gerty_cori_aiDisburse gerty_cori_aiInitReserve 7 600 = none := by decide
end LeanVerify
