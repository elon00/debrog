import LeanVerify.Invariants
namespace LeanVerify
theorem debrog_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : debrogMint st amt val = none := by
  simp [debrogMint, hLock]

theorem debrog_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * debrogUnitCostWei) : debrogMint st amt val = none := by
  unfold debrogMint
  simp [Nat.not_le_of_lt hUnder]

theorem debrog_zero_owner_rejected (st : ContractState) :
    debrogAcceptOwner st 0 = none := by
  simp [debrogAcceptOwner]
end LeanVerify
