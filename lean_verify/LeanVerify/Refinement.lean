import LeanVerify.Correctness
namespace LeanVerify
def daogate_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (daogate_kitMint daogate_kitInit 2 (2 * daogate_kitUnitCostWei)).isSome = true := by decide
example : daogate_kitMint { daogate_kitInit with locked := 2 } 1 daogate_kitUnitCostWei = none := by decide
example : daogate_kitAcceptOwner daogate_kitInit 0 = none := by decide
end LeanVerify
