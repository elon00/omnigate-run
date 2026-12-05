import LeanVerify.Correctness
namespace LeanVerify
def omnigate_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (omnigate_runMint omnigate_runInit 2 (2 * omnigate_runUnitCostWei)).isSome = true := by decide
example : omnigate_runMint { omnigate_runInit with locked := 2 } 1 omnigate_runUnitCostWei = none := by decide
example : omnigate_runAcceptOwner omnigate_runInit 0 = none := by decide
end LeanVerify
