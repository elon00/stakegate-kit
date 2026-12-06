import LeanVerify.Invariants
namespace LeanVerify
theorem stakegate_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stakegate_kitMint st amt val = none := by
  simp [stakegate_kitMint, hLock]

theorem stakegate_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stakegate_kitUnitCostWei) : stakegate_kitMint st amt val = none := by
  unfold stakegate_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem stakegate_kit_zero_owner_rejected (st : ContractState) :
    stakegate_kitAcceptOwner st 0 = none := by
  simp [stakegate_kitAcceptOwner]
end LeanVerify
