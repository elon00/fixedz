import LeanVerify.Transitions
namespace LeanVerify
def fixedzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fixedzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
