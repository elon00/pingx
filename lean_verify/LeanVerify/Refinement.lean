import LeanVerify.Correctness
namespace LeanVerify
def pingxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pingxMint pingxInit 2 (2 * pingxUnitCostWei)).isSome = true := by decide
example : pingxMint { pingxInit with locked := 2 } 1 pingxUnitCostWei = none := by decide
example : pingxAcceptOwner pingxInit 0 = none := by decide
end LeanVerify
