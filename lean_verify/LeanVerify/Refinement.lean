import LeanVerify.Correctness
namespace LeanVerify
def automaiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (automaiMint automaiInit 2 (2 * automaiUnitCostWei)).isSome = true := by decide
example : automaiMint { automaiInit with locked := 2 } 1 automaiUnitCostWei = none := by decide
example : automaiAcceptOwner automaiInit 0 = none := by decide
end LeanVerify
