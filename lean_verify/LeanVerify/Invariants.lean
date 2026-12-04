import LeanVerify.Transitions
namespace LeanVerify
def grindSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= grindMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
