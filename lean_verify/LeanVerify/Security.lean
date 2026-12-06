import LeanVerify.Invariants
namespace LeanVerify
theorem synckit_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : synckit_runMint st amt val = none := by
  simp [synckit_runMint, hLock]

theorem synckit_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * synckit_runUnitCostWei) : synckit_runMint st amt val = none := by
  unfold synckit_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem synckit_run_zero_owner_rejected (st : ContractState) :
    synckit_runAcceptOwner st 0 = none := by
  simp [synckit_runAcceptOwner]
end LeanVerify
