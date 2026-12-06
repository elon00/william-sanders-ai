import LeanVerify.Correctness
namespace LeanVerify
def william_sanders_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (william_sanders_aiMint william_sanders_aiInit 2 (2 * william_sanders_aiUnitCostWei)).isSome = true := by decide
example : william_sanders_aiMint { william_sanders_aiInit with locked := 2 } 1 william_sanders_aiUnitCostWei = none := by decide
example : william_sanders_aiAcceptOwner william_sanders_aiInit 0 = none := by decide
end LeanVerify
