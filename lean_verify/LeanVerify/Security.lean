import LeanVerify.Invariants
namespace LeanVerify
theorem drivez_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : drivezMint st amt val = none := by
  simp [drivezMint, hLock]

theorem drivez_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * drivezUnitCostWei) : drivezMint st amt val = none := by
  unfold drivezMint
  simp [Nat.not_le_of_lt hUnder]

theorem drivez_zero_owner_rejected (st : ContractState) :
    drivezAcceptOwner st 0 = none := by
  simp [drivezAcceptOwner]
end LeanVerify
