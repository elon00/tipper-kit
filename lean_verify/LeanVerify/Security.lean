import LeanVerify.Invariants
namespace LeanVerify
theorem tipper_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tipper_kitMint st amt val = none := by
  simp [tipper_kitMint, hLock]

theorem tipper_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tipper_kitUnitCostWei) : tipper_kitMint st amt val = none := by
  unfold tipper_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem tipper_kit_zero_owner_rejected (st : ContractState) :
    tipper_kitAcceptOwner st 0 = none := by
  simp [tipper_kitAcceptOwner]
end LeanVerify
