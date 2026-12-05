import LeanVerify.Invariants
namespace LeanVerify
theorem omnigate_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : omnigate_runMint st amt val = none := by
  simp [omnigate_runMint, hLock]

theorem omnigate_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * omnigate_runUnitCostWei) : omnigate_runMint st amt val = none := by
  unfold omnigate_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem omnigate_run_zero_owner_rejected (st : ContractState) :
    omnigate_runAcceptOwner st 0 = none := by
  simp [omnigate_runAcceptOwner]
end LeanVerify
