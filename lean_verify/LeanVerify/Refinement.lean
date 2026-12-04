import LeanVerify.Correctness
namespace LeanVerify
def fixedzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fixedzMint fixedzInit 2 (2 * fixedzUnitCostWei)).isSome = true := by decide
example : fixedzMint { fixedzInit with locked := 2 } 1 fixedzUnitCostWei = none := by decide
example : fixedzAcceptOwner fixedzInit 0 = none := by decide
end LeanVerify
