import LeanVerify.Invariants
namespace LeanVerify
theorem compute_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : compute_runMint st amt val = none := by
  simp [compute_runMint, hLock]

theorem compute_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * compute_runUnitCostWei) : compute_runMint st amt val = none := by
  unfold compute_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem compute_run_zero_owner_rejected (st : ContractState) :
    compute_runAcceptOwner st 0 = none := by
  simp [compute_runAcceptOwner]
end LeanVerify
