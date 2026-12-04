import LeanVerify.Correctness
namespace LeanVerify
def grindInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (grindMint grindInit 2 (2 * grindUnitCostWei)).isSome = true := by decide
example : grindMint { grindInit with locked := 2 } 1 grindUnitCostWei = none := by decide
example : grindAcceptOwner grindInit 0 = none := by decide
end LeanVerify
