import LeanVerify.Correctness
namespace LeanVerify
def tipper_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tipper_kitMint tipper_kitInit 2 (2 * tipper_kitUnitCostWei)).isSome = true := by decide
example : tipper_kitMint { tipper_kitInit with locked := 2 } 1 tipper_kitUnitCostWei = none := by decide
example : tipper_kitAcceptOwner tipper_kitInit 0 = none := by decide
end LeanVerify
