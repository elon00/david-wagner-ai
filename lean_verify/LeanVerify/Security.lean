import LeanVerify.Invariants
namespace LeanVerify
theorem david_wagner_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : david_wagner_aiMint st amt val = none := by
  simp [david_wagner_aiMint, hLock]

theorem david_wagner_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * david_wagner_aiUnitCostWei) : david_wagner_aiMint st amt val = none := by
  unfold david_wagner_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem david_wagner_ai_zero_owner_rejected (st : ContractState) :
    david_wagner_aiAcceptOwner st 0 = none := by
  simp [david_wagner_aiAcceptOwner]
end LeanVerify
