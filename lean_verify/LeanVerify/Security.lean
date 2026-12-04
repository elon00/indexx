import LeanVerify.Invariants
namespace LeanVerify
theorem indexx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : indexxMint st amt val = none := by
  simp [indexxMint, hLock]

theorem indexx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * indexxUnitCostWei) : indexxMint st amt val = none := by
  unfold indexxMint
  simp [Nat.not_le_of_lt hUnder]

theorem indexx_zero_owner_rejected (st : ContractState) :
    indexxAcceptOwner st 0 = none := by
  simp [indexxAcceptOwner]
end LeanVerify
