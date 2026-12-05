import LeanVerify.Invariants
namespace LeanVerify
theorem genpack_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : genpack_kitMint st amt val = none := by
  simp [genpack_kitMint, hLock]

theorem genpack_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * genpack_kitUnitCostWei) : genpack_kitMint st amt val = none := by
  unfold genpack_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem genpack_kit_zero_owner_rejected (st : ContractState) :
    genpack_kitAcceptOwner st 0 = none := by
  simp [genpack_kitAcceptOwner]
end LeanVerify
