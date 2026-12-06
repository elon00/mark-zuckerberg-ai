import LeanVerify.Invariants
namespace LeanVerify
theorem mark_zuckerberg_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mark_zuckerberg_aiMint st amt val = none := by
  simp [mark_zuckerberg_aiMint, hLock]

theorem mark_zuckerberg_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mark_zuckerberg_aiUnitCostWei) : mark_zuckerberg_aiMint st amt val = none := by
  unfold mark_zuckerberg_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem mark_zuckerberg_ai_zero_owner_rejected (st : ContractState) :
    mark_zuckerberg_aiAcceptOwner st 0 = none := by
  simp [mark_zuckerberg_aiAcceptOwner]
end LeanVerify
