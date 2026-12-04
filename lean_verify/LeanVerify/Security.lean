import LeanVerify.Invariants
namespace LeanVerify
theorem automai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : automaiMint st amt val = none := by
  simp [automaiMint, hLock]

theorem automai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * automaiUnitCostWei) : automaiMint st amt val = none := by
  unfold automaiMint
  simp [Nat.not_le_of_lt hUnder]

theorem automai_zero_owner_rejected (st : ContractState) :
    automaiAcceptOwner st 0 = none := by
  simp [automaiAcceptOwner]
end LeanVerify
