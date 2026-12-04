import LeanVerify.Correctness
namespace LeanVerify
def drivezInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (drivezMint drivezInit 2 (2 * drivezUnitCostWei)).isSome = true := by decide
example : drivezMint { drivezInit with locked := 2 } 1 drivezUnitCostWei = none := by decide
example : drivezAcceptOwner drivezInit 0 = none := by decide
end LeanVerify
