import LeanVerify.Correctness
namespace LeanVerify
def puncher_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (puncher_kitMint puncher_kitInit 2 (2 * puncher_kitUnitCostWei)).isSome = true := by decide
example : puncher_kitMint { puncher_kitInit with locked := 2 } 1 puncher_kitUnitCostWei = none := by decide
example : puncher_kitAcceptOwner puncher_kitInit 0 = none := by decide
end LeanVerify
