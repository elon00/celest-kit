import LeanVerify.Correctness
namespace LeanVerify
def celest_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (celest_kitMint celest_kitInit 2 (2 * celest_kitUnitCostWei)).isSome = true := by decide
example : celest_kitMint { celest_kitInit with locked := 2 } 1 celest_kitUnitCostWei = none := by decide
example : celest_kitAcceptOwner celest_kitInit 0 = none := by decide
end LeanVerify
