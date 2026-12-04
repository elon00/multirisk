import LeanVerify.Transitions
namespace LeanVerify
def multiriskSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= multiriskMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
