import LeanVerify.Transitions
namespace LeanVerify
def puncher_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= puncher_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
