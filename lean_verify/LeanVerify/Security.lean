import LeanVerify.Invariants
namespace LeanVerify
theorem animus_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : animusMint st amt val = none := by
  simp [animusMint, hLock]

theorem animus_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * animusUnitCostWei) : animusMint st amt val = none := by
  unfold animusMint
  simp [Nat.not_le_of_lt hUnder]

theorem animus_zero_owner_rejected (st : ContractState) :
    animusAcceptOwner st 0 = none := by
  simp [animusAcceptOwner]
end LeanVerify
