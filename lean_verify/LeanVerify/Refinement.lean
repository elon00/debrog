import LeanVerify.Correctness
namespace LeanVerify
def debrogInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (debrogMint debrogInit 2 (2 * debrogUnitCostWei)).isSome = true := by decide
example : debrogMint { debrogInit with locked := 2 } 1 debrogUnitCostWei = none := by decide
example : debrogAcceptOwner debrogInit 0 = none := by decide
end LeanVerify
