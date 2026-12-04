import LeanVerify.Correctness
namespace LeanVerify
def animusInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (animusMint animusInit 2 (2 * animusUnitCostWei)).isSome = true := by decide
example : animusMint { animusInit with locked := 2 } 1 animusUnitCostWei = none := by decide
example : animusAcceptOwner animusInit 0 = none := by decide
end LeanVerify
