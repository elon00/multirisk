import LeanVerify.Correctness
namespace LeanVerify
def multiriskInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (multiriskMint multiriskInit 2 (2 * multiriskUnitCostWei)).isSome = true := by decide
example : multiriskMint { multiriskInit with locked := 2 } 1 multiriskUnitCostWei = none := by decide
example : multiriskAcceptOwner multiriskInit 0 = none := by decide
end LeanVerify
