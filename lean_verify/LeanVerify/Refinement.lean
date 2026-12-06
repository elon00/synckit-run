import LeanVerify.Correctness
namespace LeanVerify
def synckit_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (synckit_runMint synckit_runInit 2 (2 * synckit_runUnitCostWei)).isSome = true := by decide
example : synckit_runMint { synckit_runInit with locked := 2 } 1 synckit_runUnitCostWei = none := by decide
example : synckit_runAcceptOwner synckit_runInit 0 = none := by decide
end LeanVerify
