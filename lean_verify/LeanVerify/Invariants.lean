import LeanVerify.Transitions
namespace LeanVerify
def tipper_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tipper_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
