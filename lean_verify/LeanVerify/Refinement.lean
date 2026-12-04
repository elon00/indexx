import LeanVerify.Correctness
namespace LeanVerify
def indexxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (indexxMint indexxInit 2 (2 * indexxUnitCostWei)).isSome = true := by decide
example : indexxMint { indexxInit with locked := 2 } 1 indexxUnitCostWei = none := by decide
example : indexxAcceptOwner indexxInit 0 = none := by decide
end LeanVerify
