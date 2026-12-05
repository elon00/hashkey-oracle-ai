import LeanVerify.Correctness
namespace LeanVerify
def hashkey_oracle_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hashkey_oracle_aiMint hashkey_oracle_aiInit 2 (2 * hashkey_oracle_aiUnitCostWei)).isSome = true := by decide
example : hashkey_oracle_aiMint { hashkey_oracle_aiInit with locked := 2 } 1 hashkey_oracle_aiUnitCostWei = none := by decide
example : hashkey_oracle_aiAcceptOwner hashkey_oracle_aiInit 0 = none := by decide
end LeanVerify
