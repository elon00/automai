import LeanVerify.Transitions
namespace LeanVerify
def automaiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= automaiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
