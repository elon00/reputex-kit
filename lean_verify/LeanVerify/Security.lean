import LeanVerify.Invariants
namespace LeanVerify
theorem reputex_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : reputex_kitMint st amt val = none := by
  simp [reputex_kitMint, hLock]

theorem reputex_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * reputex_kitUnitCostWei) : reputex_kitMint st amt val = none := by
  unfold reputex_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem reputex_kit_zero_owner_rejected (st : ContractState) :
    reputex_kitAcceptOwner st 0 = none := by
  simp [reputex_kitAcceptOwner]
end LeanVerify
