import LeanVerify.Transitions
namespace LeanVerify
def animusSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= animusMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
