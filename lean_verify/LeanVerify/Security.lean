import LeanVerify.Invariants
namespace LeanVerify
theorem socgate_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : socgate_lensMint st amt val = none := by
  simp [socgate_lensMint, hLock]

theorem socgate_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * socgate_lensUnitCostWei) : socgate_lensMint st amt val = none := by
  unfold socgate_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem socgate_lens_zero_owner_rejected (st : ContractState) :
    socgate_lensAcceptOwner st 0 = none := by
  simp [socgate_lensAcceptOwner]
end LeanVerify
