import LeanVerify.Transitions
namespace LeanVerify
def reputex_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= reputex_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
