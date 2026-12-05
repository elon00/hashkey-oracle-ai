import LeanVerify.Invariants
namespace LeanVerify
theorem hashkey_oracle_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hashkey_oracle_aiMint st amt val = none := by
  simp [hashkey_oracle_aiMint, hLock]

theorem hashkey_oracle_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hashkey_oracle_aiUnitCostWei) : hashkey_oracle_aiMint st amt val = none := by
  unfold hashkey_oracle_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem hashkey_oracle_ai_zero_owner_rejected (st : ContractState) :
    hashkey_oracle_aiAcceptOwner st 0 = none := by
  simp [hashkey_oracle_aiAcceptOwner]
end LeanVerify
