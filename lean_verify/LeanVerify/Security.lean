import LeanVerify.Invariants
namespace LeanVerify
theorem william_sanders_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : william_sanders_aiMint st amt val = none := by
  simp [william_sanders_aiMint, hLock]

theorem william_sanders_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * william_sanders_aiUnitCostWei) : william_sanders_aiMint st amt val = none := by
  unfold william_sanders_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem william_sanders_ai_zero_owner_rejected (st : ContractState) :
    william_sanders_aiAcceptOwner st 0 = none := by
  simp [william_sanders_aiAcceptOwner]
end LeanVerify
