import LeanVerify.Correctness
namespace LeanVerify
def stakegate_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (stakegate_kitMint stakegate_kitInit 2 (2 * stakegate_kitUnitCostWei)).isSome = true := by decide
example : stakegate_kitMint { stakegate_kitInit with locked := 2 } 1 stakegate_kitUnitCostWei = none := by decide
example : stakegate_kitAcceptOwner stakegate_kitInit 0 = none := by decide
end LeanVerify
