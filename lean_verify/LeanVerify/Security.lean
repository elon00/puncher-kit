import LeanVerify.Invariants
namespace LeanVerify
theorem puncher_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : puncher_kitMint st amt val = none := by
  simp [puncher_kitMint, hLock]

theorem puncher_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * puncher_kitUnitCostWei) : puncher_kitMint st amt val = none := by
  unfold puncher_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem puncher_kit_zero_owner_rejected (st : ContractState) :
    puncher_kitAcceptOwner st 0 = none := by
  simp [puncher_kitAcceptOwner]
end LeanVerify
