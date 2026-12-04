import LeanVerify.Invariants
namespace LeanVerify
theorem grind_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : grindMint st amt val = none := by
  simp [grindMint, hLock]

theorem grind_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * grindUnitCostWei) : grindMint st amt val = none := by
  unfold grindMint
  simp [Nat.not_le_of_lt hUnder]

theorem grind_zero_owner_rejected (st : ContractState) :
    grindAcceptOwner st 0 = none := by
  simp [grindAcceptOwner]
end LeanVerify
