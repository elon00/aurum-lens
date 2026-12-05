import LeanVerify.Invariants
namespace LeanVerify
theorem aurum_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : aurum_lensMint st amt val = none := by
  simp [aurum_lensMint, hLock]

theorem aurum_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * aurum_lensUnitCostWei) : aurum_lensMint st amt val = none := by
  unfold aurum_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem aurum_lens_zero_owner_rejected (st : ContractState) :
    aurum_lensAcceptOwner st 0 = none := by
  simp [aurum_lensAcceptOwner]
end LeanVerify
