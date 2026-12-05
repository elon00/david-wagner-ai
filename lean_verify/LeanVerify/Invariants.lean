import LeanVerify.Transitions
namespace LeanVerify
def david_wagner_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= david_wagner_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
