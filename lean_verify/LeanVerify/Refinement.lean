import LeanVerify.Correctness
namespace LeanVerify
def mark_zuckerberg_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mark_zuckerberg_aiMint mark_zuckerberg_aiInit 2 (2 * mark_zuckerberg_aiUnitCostWei)).isSome = true := by decide
example : mark_zuckerberg_aiMint { mark_zuckerberg_aiInit with locked := 2 } 1 mark_zuckerberg_aiUnitCostWei = none := by decide
example : mark_zuckerberg_aiAcceptOwner mark_zuckerberg_aiInit 0 = none := by decide
end LeanVerify
