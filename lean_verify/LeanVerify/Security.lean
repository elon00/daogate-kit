import LeanVerify.Invariants
namespace LeanVerify
theorem daogate_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : daogate_kitMint st amt val = none := by
  simp [daogate_kitMint, hLock]

theorem daogate_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * daogate_kitUnitCostWei) : daogate_kitMint st amt val = none := by
  unfold daogate_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem daogate_kit_zero_owner_rejected (st : ContractState) :
    daogate_kitAcceptOwner st 0 = none := by
  simp [daogate_kitAcceptOwner]
end LeanVerify
