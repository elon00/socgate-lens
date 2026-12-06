import LeanVerify.Correctness
namespace LeanVerify
def socgate_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (socgate_lensMint socgate_lensInit 2 (2 * socgate_lensUnitCostWei)).isSome = true := by decide
example : socgate_lensMint { socgate_lensInit with locked := 2 } 1 socgate_lensUnitCostWei = none := by decide
example : socgate_lensAcceptOwner socgate_lensInit 0 = none := by decide
end LeanVerify
