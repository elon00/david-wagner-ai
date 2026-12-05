import LeanVerify.Correctness
namespace LeanVerify
def david_wagner_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (david_wagner_aiMint david_wagner_aiInit 2 (2 * david_wagner_aiUnitCostWei)).isSome = true := by decide
example : david_wagner_aiMint { david_wagner_aiInit with locked := 2 } 1 david_wagner_aiUnitCostWei = none := by decide
example : david_wagner_aiAcceptOwner david_wagner_aiInit 0 = none := by decide
end LeanVerify
