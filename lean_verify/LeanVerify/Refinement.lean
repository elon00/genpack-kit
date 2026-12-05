import LeanVerify.Correctness
namespace LeanVerify
def genpack_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (genpack_kitMint genpack_kitInit 2 (2 * genpack_kitUnitCostWei)).isSome = true := by decide
example : genpack_kitMint { genpack_kitInit with locked := 2 } 1 genpack_kitUnitCostWei = none := by decide
example : genpack_kitAcceptOwner genpack_kitInit 0 = none := by decide
end LeanVerify
