import LeanVerify.Transitions
namespace LeanVerify
def hashkey_oracle_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hashkey_oracle_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
