import LeanVerify.Invariants
namespace LeanVerify
theorem multirisk_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : multiriskMint st amt val = none := by
  simp [multiriskMint, hLock]

theorem multirisk_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * multiriskUnitCostWei) : multiriskMint st amt val = none := by
  unfold multiriskMint
  simp [Nat.not_le_of_lt hUnder]

theorem multirisk_zero_owner_rejected (st : ContractState) :
    multiriskAcceptOwner st 0 = none := by
  simp [multiriskAcceptOwner]
end LeanVerify
