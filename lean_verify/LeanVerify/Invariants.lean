import LeanVerify.Transitions
namespace LeanVerify
def stakegate_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stakegate_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
