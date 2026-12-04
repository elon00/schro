import LeanVerify.Correctness
namespace LeanVerify
def schroInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (schroMint schroInit 2 (2 * schroUnitCostWei)).isSome = true := by decide
example : schroMint { schroInit with locked := 2 } 1 schroUnitCostWei = none := by decide
example : schroAcceptOwner schroInit 0 = none := by decide
end LeanVerify
