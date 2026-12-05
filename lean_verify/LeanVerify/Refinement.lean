import LeanVerify.Correctness
namespace LeanVerify
def aurum_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (aurum_lensMint aurum_lensInit 2 (2 * aurum_lensUnitCostWei)).isSome = true := by decide
example : aurum_lensMint { aurum_lensInit with locked := 2 } 1 aurum_lensUnitCostWei = none := by decide
example : aurum_lensAcceptOwner aurum_lensInit 0 = none := by decide
end LeanVerify
